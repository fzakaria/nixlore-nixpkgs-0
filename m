From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] alt-tab-macos: drop Swift 5.10.1 compatibility workarounds
Date: Sun, 30 Aug 2026 03:43:31 +0000
Message-ID: <557896.patch.4026f234bf1d@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/4026f234bf1da59ecc9c0de43dd644e011bec444
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ere-with-filter-.count-for-Swift-5.1.patch |  39 ----
 ...raLarge-with-.large-for-macOS-14-SDK.patch |  39 ----
 ...ispatch-for-Liquid-Glass-with-SDK-14.patch | 193 ------------------
 pkgs/by-name/al/alt-tab-macos/package.nix     |  20 --
 4 files changed, 291 deletions(-)
 delete mode 100644 pkgs/by-name/al/alt-tab-macos/0001-replace-count-where-with-filter-.count-for-Swift-5.1.patch
 delete mode 100644 pkgs/by-name/al/alt-tab-macos/0002-replace-.extraLarge-with-.large-for-macOS-14-SDK.patch
 delete mode 100644 pkgs/by-name/al/alt-tab-macos/0003-use-runtime-dispatch-for-Liquid-Glass-with-SDK-14.patch

diff --git a/pkgs/by-name/al/alt-tab-macos/0001-replace-count-where-with-filter-.count-for-Swift-5.1.patch b/pkgs/by-name/al/alt-tab-macos/0001-replace-count-where-with-filter-.count-for-Swift-5.1.patch
deleted file mode 100644
index 3d26fdb7a744..000000000000
--- a/pkgs/by-name/al/alt-tab-macos/0001-replace-count-where-with-filter-.count-for-Swift-5.1.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-From 85a2e0440f8af42ae02cf7fee1119255b2459016 Mon Sep 17 00:00:00 2001
-From: nixpkgs <nix@nixpkgs>
-Date: Fri, 10 Jul 2026 12:21:11 +0300
-Subject: [PATCH 1/4] replace count(where:) with filter{}.count for Swift 5.10
-
----
- src/events/TrackpadEvents.swift                | 2 +-
- src/switcher/main-window/StatusIconsView.swift | 2 +-
- 2 files changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/src/events/TrackpadEvents.swift b/src/events/TrackpadEvents.swift
-index 2f1909df..5e187064 100644
---- a/src/events/TrackpadEvents.swift
-+++ b/src/events/TrackpadEvents.swift
-@@ -76,7 +76,7 @@ class TrackpadEvents {
-         // on macOS, the finger contact surface is not exposed in NSTouch, so we can't detect big contact == palm, for example
-         // the closest thing we can do to detect resting inputs is remove touches which have .phase == .stationary
-         let activeTouches = touches.filter { !$0.isResting && ($0.phase == .began || $0.phase == .moved) }
--        let fingersDown = touches.count { $0.phase == .began || $0.phase == .moved || $0.phase == .stationary }
-+        let fingersDown = touches.filter { $0.phase == .began || $0.phase == .moved || $0.phase == .stationary }.count
-         let requiredFingers = Preferences.nextWindowGesture.isThreeFinger() ? 3 : 4
-         if SwitcherSession.isActive {
-             handleEventIfAppIsBeingUsed(fingersDown, activeTouches, requiredFingers)
-diff --git a/src/switcher/main-window/StatusIconsView.swift b/src/switcher/main-window/StatusIconsView.swift
-index beeb2a54..2f35bddc 100644
---- a/src/switcher/main-window/StatusIconsView.swift
-+++ b/src/switcher/main-window/StatusIconsView.swift
-@@ -76,7 +76,7 @@ class StatusIconsView: FlippedView {
-         icons[Self.fullscreenIdx].visible = isFullscreen
-         icons[Self.minimizedIdx].visible = isMinimized
-         icons[Self.spaceIdx].visible = showSpace
--        visibleCount = icons.count(where: { $0.visible })
-+        visibleCount = icons.filter { $0.visible }.count
-     }
- 
-     func setSpaceStar() {
--- 
-2.55.0
-
diff --git a/pkgs/by-name/al/alt-tab-macos/0002-replace-.extraLarge-with-.large-for-macOS-14-SDK.patch b/pkgs/by-name/al/alt-tab-macos/0002-replace-.extraLarge-with-.large-for-macOS-14-SDK.patch
deleted file mode 100644
index 15e284d6611f..000000000000
--- a/pkgs/by-name/al/alt-tab-macos/0002-replace-.extraLarge-with-.large-for-macOS-14-SDK.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-From 7313d220616e756c4bb4f2c8cc5cf6b6b2e4789c Mon Sep 17 00:00:00 2001
-From: nixpkgs <nix@nixpkgs>
-Date: Fri, 10 Jul 2026 12:21:11 +0300
-Subject: [PATCH 2/4] replace .extraLarge with .large for macOS 14 SDK
-
----
- src/preferences/settings-window/SettingsWindow.swift | 2 +-
- src/switcher/main-window/TilesView.swift             | 2 +-
- 2 files changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/src/preferences/settings-window/SettingsWindow.swift b/src/preferences/settings-window/SettingsWindow.swift
-index 866329ea..44f1da76 100644
---- a/src/preferences/settings-window/SettingsWindow.swift
-+++ b/src/preferences/settings-window/SettingsWindow.swift
-@@ -462,7 +462,7 @@ class SettingsWindow: NSWindow {
-         searchField.sendsWholeSearchString = true
-         searchField.bezelStyle = .roundedBezel
-         if #available(macOS 26.0, *) {
--            searchField.controlSize = .extraLarge
-+            searchField.controlSize = .large
-         } else if #available(macOS 13.0, *) {
-             searchField.controlSize = .large
-         }
-diff --git a/src/switcher/main-window/TilesView.swift b/src/switcher/main-window/TilesView.swift
-index d6c7fb69..b6f374c9 100644
---- a/src/switcher/main-window/TilesView.swift
-+++ b/src/switcher/main-window/TilesView.swift
-@@ -142,7 +142,7 @@ class TilesView {
-         searchField.sendsWholeSearchString = true
-         searchField.bezelStyle = .roundedBezel
-         if #available(macOS 26.0, *) {
--            searchField.controlSize = .extraLarge
-+            searchField.controlSize = .large
-         } else if #available(macOS 13.0, *) {
-             searchField.controlSize = .large
-         } else {
--- 
-2.55.0
-
diff --git a/pkgs/by-name/al/alt-tab-macos/0003-use-runtime-dispatch-for-Liquid-Glass-with-SDK-14.patch b/pkgs/by-name/al/alt-tab-macos/0003-use-runtime-dispatch-for-Liquid-Glass-with-SDK-14.patch
deleted file mode 100644
index ebd914a0bd0e..000000000000
--- a/pkgs/by-name/al/alt-tab-macos/0003-use-runtime-dispatch-for-Liquid-Glass-with-SDK-14.patch
+++ /dev/null
@@ -1,193 +0,0 @@
-From 727f4c5aed5960bb429c7df0bbc3a547e05db7dd Mon Sep 17 00:00:00 2001
-From: nixpkgs <nix@nixpkgs>
-Date: Fri, 10 Jul 2026 12:21:12 +0300
-Subject: [PATCH 3/4] use runtime dispatch for Liquid Glass with SDK 14
-
----
- src/switcher/Appearance.swift                 |   2 +-
- .../TilesPanelBackgroundView.swift            | 122 +++++++++++-------
- 2 files changed, 77 insertions(+), 47 deletions(-)
-
-diff --git a/src/switcher/Appearance.swift b/src/switcher/Appearance.swift
-index dd033fa4..efb70c77 100644
---- a/src/switcher/Appearance.swift
-+++ b/src/switcher/Appearance.swift
-@@ -83,7 +83,7 @@ class Appearance {
-             lightTheme()
-         }
-         // for Liquid Glass, we don't want a shadow around the panel
--        if #available(macOS 26.0, *), currentStyle == .appIcons && LiquidGlass.canUsePrivateLook {
-+        if #available(macOS 26.0, *), currentStyle == .appIcons && LiquidGlassEffectView.canUsePrivateLook {
-             enablePanelShadow = false
-         } else {
-             enablePanelShadow = true
-diff --git a/src/switcher/main-window/TilesPanelBackgroundView.swift b/src/switcher/main-window/TilesPanelBackgroundView.swift
-index cea0819c..99d12b06 100644
---- a/src/switcher/main-window/TilesPanelBackgroundView.swift
-+++ b/src/switcher/main-window/TilesPanelBackgroundView.swift
-@@ -7,12 +7,81 @@ protocol EffectView: NSView {
- }
- 
- @available(macOS 26.0, *)
--extension NSGlassEffectView: EffectView {
--    func updateAppearance() {
--        cornerRadius = Appearance.windowCornerRadius
-+class LiquidGlassEffectView: NSView, EffectView {
-+    private typealias SetIntType = @convention(c) (AnyObject, Selector, Int) -> Void
-+    private typealias SetCGFloatType = @convention(c) (AnyObject, Selector, CGFloat) -> Void
-+    private typealias SetObjectType = @convention(c) (AnyObject, Selector, AnyObject) -> Void
-+    private static let setVariantSelector = NSSelectorFromString("set_variant:")
-+    private static let setStyleSelector = NSSelectorFromString("setStyle:")
-+    private static let setCornerRadiusSelector = NSSelectorFromString("setCornerRadius:")
-+    private static let setContentViewSelector = NSSelectorFromString("setContentView:")
-+    private static let glassClass: AnyClass? = NSClassFromString("NSGlassEffectView")
-+
-+    static let canUsePrivateLook: Bool = {
-+        guard let cls = glassClass else { return false }
-+        return class_getInstanceMethod(cls, setVariantSelector) != nil
-+    }()
-+
-+    private var glassView: NSView?
-+    private var contentHost: NSView!
-+
-+    var hostView: NSView { contentHost }
-+
-+    convenience init(clear: Bool) {
-+        self.init(frame: .zero)
-+        wantsLayer = true
-+        layer!.masksToBounds = true
-+
-+        let glass: NSView
-+        if let cls = Self.glassClass as? NSView.Type {
-+            glass = cls.init(frame: .zero)
-+        } else {
-+            glass = NSView(frame: .zero)
-+        }
-+        glass.translatesAutoresizingMaskIntoConstraints = false
-+        addSubview(glass)
-+        NSLayoutConstraint.activate([
-+            glass.leadingAnchor.constraint(equalTo: leadingAnchor),
-+            glass.trailingAnchor.constraint(equalTo: trailingAnchor),
-+            glass.topAnchor.constraint(equalTo: topAnchor),
-+            glass.bottomAnchor.constraint(equalTo: bottomAnchor),
-+        ])
-+        glassView = glass
-+
-+        // NSGlassEffectView.Style: regular = 0, clear = 1
-+        Self.invokeIntSetter(glass, Self.setStyleSelector, clear ? 1 : 0)
-+        if clear {
-+            Self.invokeIntSetter(glass, Self.setVariantSelector, 3)
-+        }
-+        contentHost = NSView(frame: .zero)
-+        Self.invokeObjectSetter(glass, Self.setContentViewSelector, contentHost)
-+        updateAppearance()
-+    }
-+
-+    private static func invokeIntSetter(_ target: AnyObject, _ selector: Selector, _ value: Int) {
-+        guard let method = class_getInstanceMethod(object_getClass(target), selector) else { return }
-+        let function = unsafeBitCast(method_getImplementation(method), to: SetIntType.self)
-+        function(target, selector, value)
-     }
- 
--    var hostView: NSView { contentView! }
-+    private static func invokeCGFloatSetter(_ target: AnyObject, _ selector: Selector, _ value: CGFloat) {
-+        guard let method = class_getInstanceMethod(object_getClass(target), selector) else { return }
-+        let function = unsafeBitCast(method_getImplementation(method), to: SetCGFloatType.self)
-+        function(target, selector, value)
-+    }
-+
-+    private static func invokeObjectSetter(_ target: AnyObject, _ selector: Selector, _ value: AnyObject) {
-+        guard let method = class_getInstanceMethod(object_getClass(target), selector) else { return }
-+        let function = unsafeBitCast(method_getImplementation(method), to: SetObjectType.self)
-+        function(target, selector, value)
-+    }
-+
-+    func updateAppearance() {
-+        let radius = Appearance.windowCornerRadius
-+        layer?.cornerRadius = radius
-+        guard let glass = glassView else { return }
-+        Self.invokeCGFloatSetter(glass, Self.setCornerRadiusSelector, radius)
-+    }
- }
- 
- class FrostedGlassEffectView: NSVisualEffectView, EffectView {
-@@ -51,28 +120,6 @@ class FrostedGlassEffectView: NSVisualEffectView, EffectView {
-     }
- }
- 
--/// The App Icons style uses the private `set_variant:` on `NSGlassEffectView` to get the macOS
--/// Cmd-Tab-like clear glass look. `style = .clear` alone renders nearly fully transparent, so the
--/// variant is what makes the panel visible. Lives here as a free helper (no NSGlassEffectView subclass).
--enum LiquidGlass {
--    private static let setVariantSelector = NSSelectorFromString("set_variant:")
--    private typealias SetVariantFn = @convention(c) (AnyObject, Selector, Int) -> Void
--
--    static let canUsePrivateLook: Bool = {
--        if #available(macOS 26.0, *) {
--            return class_getInstanceMethod(object_getClass(NSGlassEffectView()), setVariantSelector) != nil
--        }
--        return false
--    }()
--
--    @available(macOS 26.0, *)
--    static func applyClearVariant(_ view: NSGlassEffectView) {
--        guard let method = class_getInstanceMethod(object_getClass(view), setVariantSelector) else { return }
--        let f = unsafeBitCast(method_getImplementation(method), to: SetVariantFn.self)
--        f(view, setVariantSelector, 3)
--    }
--}
--
- enum EffectViewKind {
-     case frosted
-     case liquidGlassRegular
-@@ -82,7 +129,7 @@ enum EffectViewKind {
- func requiredEffectViewKind() -> EffectViewKind {
-     if #available(macOS 26.0, *) {
-         if Preferences.effectiveAppearanceStyle(SwitcherSession.activeShortcutIndex) == .appIcons,
--           LiquidGlass.canUsePrivateLook {
-+           LiquidGlassEffectView.canUsePrivateLook {
-             return .liquidGlassClear
-         }
-         return .liquidGlassRegular
-@@ -90,28 +137,11 @@ func requiredEffectViewKind() -> EffectViewKind {
-     return .frosted
- }
- 
--@available(macOS 26.0, *)
--private func makeGlassEffectView(clear: Bool) -> NSGlassEffectView {
--    let glass = NSGlassEffectView()
--    glass.style = clear ? .clear : .regular
--    if clear {
--        LiquidGlass.applyClearVariant(glass)
--    }
--    // NSGlassEffectView only renders views embedded in `contentView`; this single host holds the
--    // scroll view, search field and empty-state label so they all sit inside the glass.
--    glass.contentView = NSView()
--    glass.updateAppearance()
--    // without this, there are weird shadows around the corners (most visible with .regular glass)
--    glass.wantsLayer = true
--    glass.layer!.masksToBounds = true
--    return glass
--}
--
- func makeEffectView(for kind: EffectViewKind) -> EffectView {
-     if #available(macOS 26.0, *) {
-         switch kind {
-             case .liquidGlassClear:
--                return makeGlassEffectView(clear: true)
-+                return LiquidGlassEffectView(clear: true)
-             case .liquidGlassRegular:
-                 if Preferences.effectiveAppearanceStyle(SwitcherSession.activeShortcutIndex) == .appIcons {
-                     Logger.error {
-@@ -119,7 +149,7 @@ func makeEffectView(for kind: EffectViewKind) -> EffectView {
-                         return "Private API set_variant is no longer available. macOS version: \(os.majorVersion).\(os.minorVersion).\(os.patchVersion)"
-                     }
-                 }
--                return makeGlassEffectView(clear: false)
-+                return LiquidGlassEffectView(clear: false)
-             case .frosted:
-                 break
-         }
--- 
-2.55.0
-
diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
index 6309dc6675d0..00fa011ba859 100644
--- a/pkgs/by-name/al/alt-tab-macos/package.nix
+++ b/pkgs/by-name/al/alt-tab-macos/package.nix
@@ -83,9 +83,6 @@ let
   allFrameworks = lib.catAttrs "name" frameworks;
   objcFrameworks = lib.filter (fw: fw ? objc) frameworks;
 
-  # apple-sdk_26 cannot be used here because swiftPackages compiles its own modules
-  # against apple-sdk_14; adding it to buildInputs redirects SDKROOT and breaks Swift's
-  # foundational modules
   commonSwiftFlags = [
     "-O"
     "-swift-version"
@@ -282,32 +279,15 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
-    # Swift 5.10 compatibility: count(where:), .extraLarge, Liquid Glass
-    ./0001-replace-count-where-with-filter-.count-for-Swift-5.1.patch
-    ./0002-replace-.extraLarge-with-.large-for-macOS-14-SDK.patch
-    ./0003-use-runtime-dispatch-for-Liquid-Glass-with-SDK-14.patch
     # Don't offer preferences for services disabled by the source-only stubs.
     ./0004-hide-settings-for-disabled-services.patch
     # Avoids error about `CGDisplayStream` initializer being unavailable on macOS when using the 26.x SDK.
     ./0005-avoid-using-obsolete-api.patch
   ];
 
-  # Remove trailing comma incompatible with Swift 5.10
   postPatch = ''
     substituteInPlace Info.plist \
       ${substitutePlistVariables (infoPlistSubstitutions finalAttrs.version)}
-
-    substituteInPlace src/secondary-windows/permission-window/PermissionsWindow.swift \
-      --replace-fail \
-        '"x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility",' \
-        '"x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility"'
-
-    # Swift 5.10 compat: additional call site using trailing-closure
-    # sugar for count(where:). See 0001-replace-count-where-...patch.
-    substituteInPlace src/util/UsageStats.swift \
-      --replace-fail \
-        'getTimestamps(key).count { $0 >= threshold }' \
-        'getTimestamps(key).filter { $0 >= threshold }.count'
   '';
 
   dontConfigure = true;
