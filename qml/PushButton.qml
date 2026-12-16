import QtQuick
import QtQuick.Controls.Basic
import OyNIx

// Material 3 Expressive button: filled (primary), tonal (default),
// outlined or text; destructive uses the error role. Pill shaped, morphing
// to a rounded square while pressed.
AbstractButton {
    id: b
    property bool primary: false
    property bool destructive: false
    property bool outlined: false
    property bool textOnly: false
    implicitHeight: 40
    implicitWidth: Math.max(64, lbl.implicitWidth + 2 * Theme.sx("button", "padding", 16))
    hoverEnabled: true
    // A power theme's animate.zxx: hover and press scale (1 = none).
    scale: !enabled ? 1 : pressed ? Theme.pressScale : hovered ? Theme.hoverScale : 1
    Behavior on scale { enabled: Theme.hoverScale !== 1 || Theme.pressScale !== 1; NumberAnimation { duration: Theme.animFast; easing.type: Theme.easing } }
    focusPolicy: Qt.NoFocus
    readonly property color fg: !enabled ? Theme.alpha(Theme.surfaceFg, 0.38)
                               : primary ? (destructive ? Theme.errorFg : Theme.primaryFg)
                               : destructive ? Theme.error
                               : (outlined || textOnly) ? Theme.primary : Theme.panel("button", "text", Theme.secondaryContainerFg)
    background: Rectangle {
        // styles.tsx: `export const button = { radius, weight, padding }`.
        radius: b.pressed ? Theme.shapeM : Theme.sx("button", "radius", Theme.pill(height))
        color: !b.enabled ? Theme.alpha(Theme.surfaceFg, b.textOnly || b.outlined ? 0 : 0.12)
               : b.primary ? (b.destructive ? Theme.error : Theme.primary)
               : (b.outlined || b.textOnly) ? "transparent"
               : (b.destructive ? Theme.errorContainer : Theme.panel("button", "fill", Theme.secondaryContainer))
        border.width: Theme.edgeW(b.outlined || (Theme.edge > 0 && !b.textOnly) ? 1 : 0)
        border.color: Theme.edge > 0 ? Theme.edgeColor : Theme.outlineVariant
        Behavior on radius { SpringAnimation { spring: Theme.springFast; damping: Theme.damping } }
        // Hypertheme: a hard shadow that the button presses down onto.
        HardShadow { radius: parent.radius; visible: Theme.hard && b.enabled && !b.textOnly && !b.pressed }
        Rectangle {
            anchors.fill: parent; radius: parent.radius
            color: b.fg
            opacity: !b.enabled ? 0 : b.pressed ? 0.12 : b.hovered ? 0.08 : 0
        }
    }
    contentItem: Txt {
        id: lbl
        text: b.text
        horizontalAlignment: Text.AlignHCenter
        color: b.fg
        font.weight: Theme.sx("button", "weight", Theme.heavy === Font.Bold ? Font.Bold : Font.Medium)
        font.pixelSize: 14
    }
}
