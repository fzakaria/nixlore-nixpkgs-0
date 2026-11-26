From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/43] alt-tab-macos: 11.7.1 -> 11.10.2
Date: Thu, 26 Nov 2026 08:14:52 +0000
Message-ID: <593487.patch.8dc8842cebc9@nixpkgs.nixlore.dev>
In-Reply-To: <593487@nixpkgs.nixlore.dev>
References: <593487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593487/commits/8dc8842cebc91cf9c5f9131dbeb8c510c0d26dad
X-GitHub-Login: MashyBasker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-hide-settings-for-disabled-services.patch | 29 ++++++++++
 .../0002-avoid-using-obsolete-api.patch       | 55 +++++++++++++++++++
 ...-hide-settings-for-disabled-services.patch | 43 ---------------
 .../0005-avoid-using-obsolete-api.patch       | 53 ------------------
 pkgs/by-name/al/alt-tab-macos/package.nix     | 20 ++++---
 5 files changed, 97 insertions(+), 103 deletions(-)
 create mode 100644 pkgs/by-name/al/alt-tab-macos/0001-hide-settings-for-disabled-services.patch
 create mode 100644 pkgs/by-name/al/alt-tab-macos/0002-avoid-using-obsolete-api.patch
 delete mode 100644 pkgs/by-name/al/alt-tab-macos/0004-hide-settings-for-disabled-services.patch
 delete mode 100644 pkgs/by-name/al/alt-tab-macos/0005-avoid-using-obsolete-api.patch

diff --git a/pkgs/by-name/al/alt-tab-macos/0001-hide-settings-for-disabled-services.patch b/pkgs/by-name/al/alt-tab-macos/0001-hide-settings-for-disabled-services.patch
new file mode 100644
index 000000000000..1aad6fb3318a
--- /dev/null
+++ b/pkgs/by-name/al/alt-tab-macos/0001-hide-settings-for-disabled-services.patch
@@ -0,0 +1,29 @@
+--- a/src/preferences/settings-window/tabs/GeneralTab.swift
++++ b/src/preferences/settings-window/tabs/GeneralTab.swift
+@@ -21,12 +21,6 @@ class GeneralTab {
+             ])
+         let language = TableGroupView.Row(leftTitle: NSLocalizedString("Language", comment: ""),
+             rightViews: [LabelAndControl.makeDropdown("language", LanguagePreference.allCases, extraAction: setLanguageCallback)])
+-        updatesPolicyDropdown = LabelAndControl.makeDropdown("updatePolicy", UpdatePolicyPreference.allCases)
+-        let checkForUpdates = NSButton(title: NSLocalizedString("Check for updates now…", comment: ""), target: nil, action: nil)
+-        checkForUpdates.onAction = { control in checkForUpdatesNow(control) }
+-        crashPolicyDropdown = LabelAndControl.makeDropdown("crashPolicy", CrashPolicyPreference.allCases)
+-        let crashPolicy = TableGroupView.Row(leftTitle: NSLocalizedString("Crash reports policy", comment: ""),
+-            rightViews: [crashPolicyDropdown!])
+         for i in 0..<MenubarIconPreference.allCases.count {
+             let image = NSImage.initCopy("menubar-\(i)")
+             image.isTemplate = MenubarIconPreference.allCases[i].isTemplate
+@@ -46,13 +40,6 @@ class GeneralTab {
+         table.addRow(captureWindowsInBackground)
+         table.addNewTable()
+         table.addRow(language)
+-        table.addNewTable()
+-        table.addRow(leftViews: [TableGroupView.makeText(NSLocalizedString("Updates policy", comment: ""))],
+-            rightViews: [updatesPolicyDropdown!],
+-            secondaryViews: [checkForUpdates],
+-            secondaryViewsAlignment: .right,
+-            secondaryViewsTopGap: 8)
+-        table.addRow(crashPolicy)
+         let exportButton = NSButton(title: NSLocalizedString("Export settings…", comment: ""), target: nil, action: nil)
+         exportButton.onAction = { _ in exportSettings() }
+         let importButton = NSButton(title: NSLocalizedString("Import settings…", comment: ""), target: nil, action: nil)
diff --git a/pkgs/by-name/al/alt-tab-macos/0002-avoid-using-obsolete-api.patch b/pkgs/by-name/al/alt-tab-macos/0002-avoid-using-obsolete-api.patch
new file mode 100644
index 000000000000..ba9ea871e83a
--- /dev/null
+++ b/pkgs/by-name/al/alt-tab-macos/0002-avoid-using-obsolete-api.patch
@@ -0,0 +1,55 @@
+--- a/src/macos/SystemPermissions.swift
++++ b/src/macos/SystemPermissions.swift
+@@ -263,28 +263,7 @@ class ScreenRecordingPermission {
+ 
+     // note: shows the system prompt if there's no permission
+     private static func isGrantedOnSomeDisplay() -> Bool? {
+-        if #available(macOS 12.3, *) {
+-            return checkWithSCShareableContent()
+-        } else {
+-            let mainDisplayID = CGMainDisplayID()
+-            let mainResult = checkWithCGDisplayStream(mainDisplayID)
+-            var unknown = mainResult == nil
+-            if mainResult == true {
+-                return true
+-            }
+-            // maybe the main screen can't produce a CGDisplayStream, but another screen can
+-            // a positive on any screen must mean that the permission is granted; we try on the other screens
+-            for screen in NSScreen.screens {
+-                if let id = screen.number(), id != mainDisplayID {
+-                    let result = checkWithCGDisplayStream(id)
+-                    unknown = unknown || result == nil
+-                    if result == true {
+-                        return true
+-                    }
+-                }
+-            }
+-            return unknown ? nil : false
+-        }
++        return checkWithSCShareableContent()
+     }
+ 
+     @available(macOS 12.3, *)
+@@ -302,22 +281,6 @@ class ScreenRecordingPermission {
+         }
+     }
+ 
+-    private static func checkWithCGDisplayStream(_ id: CGDirectDisplayID) -> Bool? {
+-        return runWithTimeout { completion in
+-            // this initializer can actually block for a while
+-            // it's undocumented but has been proven by spindumps shared by AltTab users
+-            let displayStream = CGDisplayStream(
+-                dispatchQueueDisplay: id,
+-                outputWidth: 1,
+-                outputHeight: 1,
+-                pixelFormat: Int32(kCVPixelFormatType_32BGRA),
+-                properties: nil,
+-                queue: .global()
+-            ) { _, _, _, _ in }
+-            completion(displayStream != nil)
+-        }
+-    }
+-
+     private static func runWithTimeout(_ block: @escaping (@escaping (Bool) -> Void) -> Void) -> Bool? {
+         let semaphore = DispatchSemaphore(value: 0)
+         var result = false
diff --git a/pkgs/by-name/al/alt-tab-macos/0004-hide-settings-for-disabled-services.patch b/pkgs/by-name/al/alt-tab-macos/0004-hide-settings-for-disabled-services.patch
deleted file mode 100644
index 8496500c9c9f..000000000000
--- a/pkgs/by-name/al/alt-tab-macos/0004-hide-settings-for-disabled-services.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-From cb68a038f6a0fc79cb60570bbec7bf3c45a5d8d2 Mon Sep 17 00:00:00 2001
-From: nixpkgs <nix@nixpkgs>
-Date: Fri, 10 Jul 2026 13:52:57 +0300
-Subject: [PATCH 4/4] hide settings for disabled services
-
----
- .../settings-window/tabs/GeneralTab.swift           | 13 -------------
- 1 file changed, 13 deletions(-)
-
-diff --git a/src/preferences/settings-window/tabs/GeneralTab.swift b/src/preferences/settings-window/tabs/GeneralTab.swift
-index ab64ea9c..19dbef5e 100644
---- a/src/preferences/settings-window/tabs/GeneralTab.swift
-+++ b/src/preferences/settings-window/tabs/GeneralTab.swift
-@@ -21,12 +21,6 @@ class GeneralTab {
-             ])
-         let language = TableGroupView.Row(leftTitle: NSLocalizedString("Language", comment: ""),
-             rightViews: [LabelAndControl.makeDropdown("language", LanguagePreference.allCases, extraAction: setLanguageCallback)])
--        updatesPolicyDropdown = LabelAndControl.makeDropdown("updatePolicy", UpdatePolicyPreference.allCases)
--        let checkForUpdates = NSButton(title: NSLocalizedString("Check for updates now…", comment: ""), target: nil, action: nil)
--        checkForUpdates.onAction = { control in checkForUpdatesNow(control) }
--        crashPolicyDropdown = LabelAndControl.makeDropdown("crashPolicy", CrashPolicyPreference.allCases)
--        let crashPolicy = TableGroupView.Row(leftTitle: NSLocalizedString("Crash reports policy", comment: ""),
--            rightViews: [crashPolicyDropdown!])
-         for i in 0..<MenubarIconPreference.allCases.count {
-             let image = NSImage.initCopy("menubar-\(i)")
-             image.isTemplate = i < 2
-@@ -46,13 +40,6 @@ class GeneralTab {
-         table.addRow(captureWindowsInBackground)
-         table.addNewTable()
-         table.addRow(language)
--        table.addNewTable()
--        table.addRow(leftViews: [TableGroupView.makeText(NSLocalizedString("Updates policy", comment: ""))],
--            rightViews: [updatesPolicyDropdown!],
--            secondaryViews: [checkForUpdates],
--            secondaryViewsAlignment: .right,
--            secondaryViewsTopGap: 8)
--        table.addRow(crashPolicy)
-         let exportButton = NSButton(title: NSLocalizedString("Export settings…", comment: ""), target: nil, action: nil)
-         exportButton.onAction = { _ in exportSettings() }
-         let importButton = NSButton(title: NSLocalizedString("Import settings…", comment: ""), target: nil, action: nil)
--- 
-2.55.0
-
diff --git a/pkgs/by-name/al/alt-tab-macos/0005-avoid-using-obsolete-api.patch b/pkgs/by-name/al/alt-tab-macos/0005-avoid-using-obsolete-api.patch
deleted file mode 100644
index e4658dd7bf27..000000000000
--- a/pkgs/by-name/al/alt-tab-macos/0005-avoid-using-obsolete-api.patch
+++ /dev/null
@@ -1,53 +0,0 @@
-diff --git a/src/macos/SystemPermissions.swift b/src/macos/SystemPermissions.swift
-index 4a98ef9461..ae983eb73a 100644
---- a/src/macos/SystemPermissions.swift
-+++ b/src/macos/SystemPermissions.swift
-@@ -158,24 +158,7 @@
-     // their return value is not updated during the app lifetime
-     // note: shows the system prompt if there's no permission
-     private static func isGrantedOnSomeDisplay() -> Bool {
--        if #available(macOS 12.3, *) {
--            return checkWithSCShareableContent()
--        } else {
--            let mainDisplayID = CGMainDisplayID()
--            if checkWithCGDisplayStream(mainDisplayID) {
--                return true
--            }
--            // maybe the main screen can't produce a CGDisplayStream, but another screen can
--            // a positive on any screen must mean that the permission is granted; we try on the other screens
--            for screen in NSScreen.screens {
--                if let id = screen.number(), id != mainDisplayID {
--                    if checkWithCGDisplayStream(id) {
--                        return true
--                    }
--                }
--            }
--            return false
--        }
-+        return checkWithSCShareableContent()
-     }
- 
-     @available(macOS 12.3, *)
-@@ -193,22 +176,6 @@
-         }
-     }
- 
--    private static func checkWithCGDisplayStream(_ id: CGDirectDisplayID) -> Bool {
--        return runWithTimeout { completion in
--            // this initializer can actually block for a while
--            // it's undocumented but has been proven by spindumps shared by AltTab users
--            let displayStream = CGDisplayStream(
--                dispatchQueueDisplay: id,
--                outputWidth: 1,
--                outputHeight: 1,
--                pixelFormat: Int32(kCVPixelFormatType_32BGRA),
--                properties: nil,
--                queue: .global()
--            ) { _, _, _, _ in }
--            completion(displayStream != nil)
--        }
--    }
--
-     private static func runWithTimeout(_ block: @escaping (@escaping (Bool) -> Void) -> Void) -> Bool {
-         let semaphore = DispatchSemaphore(value: 0)
-         var result = false
diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
index 75d741e46825..6bafe4056ecc 100644
--- a/pkgs/by-name/al/alt-tab-macos/package.nix
+++ b/pkgs/by-name/al/alt-tab-macos/package.nix
@@ -8,6 +8,7 @@
   makeWrapper,
   nix-update-script,
   rcodesign,
+  python3,
 }:
 
 let
@@ -99,9 +100,11 @@ let
 
   # These are the non-localized files in upstream's PBXResourcesBuildPhase.
   appResources = [
-    "resources/icons/app/app.icns"
+    "resources/icons/app/app.png"
     "resources/icons/menubar/*.pdf"
     "resources/illustrations/*.heic"
+    "resources/l10n/*.lproj"
+    "resources/native-illustrations/"
     "resources/*.otf"
     "docs/contributors.md"
     "docs/acknowledgments.md"
@@ -260,13 +263,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "alt-tab-macos";
-  version = "11.7.1";
+  version = "11.10.2";
 
   src = fetchFromGitHub {
     owner = "lwouis";
     repo = "alt-tab-macos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bSkuu07gPSH2Abr4E+ZhM2AKHQuOe3A4jUhr4uZaBh8=";
+    hash = "sha256-Yf9+137rsvfuVwZicTR+tpuaMrOQ5E3x2BC7J1rocwM=";
   };
 
   nativeBuildInputs = [
@@ -275,13 +278,14 @@ stdenv.mkDerivation (finalAttrs: {
     lld
     makeWrapper
     rcodesign
+    python3
   ];
 
   patches = [
     # Don't offer preferences for services disabled by the source-only stubs.
-    ./0004-hide-settings-for-disabled-services.patch
+    ./0001-hide-settings-for-disabled-services.patch
     # Avoids error about `CGDisplayStream` initializer being unavailable on macOS when using the 26.x SDK.
-    ./0005-avoid-using-obsolete-api.patch
+    ./0002-avoid-using-obsolete-api.patch
   ];
 
   postPatch = ''
@@ -301,6 +305,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     ${lib.concatMapStringsSep "\n" buildFramework frameworks}
 
+    nixLog "Building native illustrations"
+    python3 scripts/assets/compile_illustrations.py
+
     nixLog "Compiling AppCenterApplication"
     clang -fobjc-arc -fmodules -fmodules-cache-path="$buildDir/module-cache" -O2 \
       -c ${./stubs/AppCenterApplication.m} -o "$buildDir/AppCenterApplication.o"
@@ -351,8 +358,7 @@ stdenv.mkDerivation (finalAttrs: {
     printf 'APPL????' > "$app/Contents/PkgInfo"
 
     # Xcode flattens these PBXGroup resources into Contents/Resources.
-    cp ${lib.concatStringsSep " " appResources} "$app/Contents/Resources/"
-    cp -R resources/l10n/*.lproj "$app/Contents/Resources/"
+    cp -R ${lib.concatStringsSep " " appResources} "$app/Contents/Resources/"
 
     makeWrapper "$app/Contents/MacOS/AltTab" "$out/bin/alt-tab"
 
