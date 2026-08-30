From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] swipeaerospace: drop settings window patch
Date: Sun, 30 Aug 2026 03:43:49 +0000
Message-ID: <557896.patch.61ef2bbc09c8@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/61ef2bbc09c862d2dd77b9376726ab95933e9ad1
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swift 6.2 uses the 26.x SDK, which has the required APIs, making the
patch no longer necessary.
---
 pkgs/by-name/sw/swipeaerospace/package.nix    |  4 ---
 .../sw/swipeaerospace/settings-window.patch   | 36 -------------------
 2 files changed, 40 deletions(-)
 delete mode 100644 pkgs/by-name/sw/swipeaerospace/settings-window.patch

diff --git a/pkgs/by-name/sw/swipeaerospace/package.nix b/pkgs/by-name/sw/swipeaerospace/package.nix
index f6237185809f..d4266145e591 100644
--- a/pkgs/by-name/sw/swipeaerospace/package.nix
+++ b/pkgs/by-name/sw/swipeaerospace/package.nix
@@ -97,10 +97,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-468QGWjbRtA9Fml6jjeJZBTCUEp227cQPckqwyLK0dM=";
   };
 
-  # Keep SettingsView unchanged, but open it through a regular WindowGroup.
-  # @Environment(\.openSettings) does not compile with nixpkgs' SwiftUI SDK.
-  patches = [ ./settings-window.patch ];
-
   nativeBuildInputs = [
     swift
     actool
diff --git a/pkgs/by-name/sw/swipeaerospace/settings-window.patch b/pkgs/by-name/sw/swipeaerospace/settings-window.patch
deleted file mode 100644
index a70bb1b31375..000000000000
--- a/pkgs/by-name/sw/swipeaerospace/settings-window.patch
+++ /dev/null
@@ -1,36 +0,0 @@
---- a/SwipeAeroSpace/SwipeAeroSpaceApp.swift
-+++ b/SwipeAeroSpace/SwipeAeroSpaceApp.swift
-@@ -10,10 +10,0 @@ import SwiftUI
--@available(macOS 14.0, *)
--struct SettingsButton: View {
--    @Environment(\.openSettings) private var openSettings
--
--    var body: some View {
--        Button("Settings") {
--            openSettings()
--        }
--    }
--}
-@@ -64,16 +54,4 @@ struct SwipeAeroSpaceApp: App {
--            if #available(macOS 14.0, *) {
--                SettingsButton()
--            } else {
--                Button(
--                    action: {
--                        NSApp.sendAction(
--                            Selector(("showSettingsWindow:")),
--                            to: nil,
--                            from: nil
--                        )
--                    },
--                    label: {
--                        Text("Settings")
--                    }
--                )
-+            Button("Settings") {
-+                NSApp.activate(ignoringOtherApps: true)
-+                openWindow(id: "settings")
-             }
-@@ -92 +70 @@ struct SwipeAeroSpaceApp: App {
--        Settings {
-+        WindowGroup(id: "settings") {
