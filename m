From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/dms-shell: update to dms-shell 1.2.0
Date: Tue, 13 Jan 2026 18:15:54 +0000
Message-ID: <479768.patch.91ec024b2bc7@nixpkgs.nixlore.dev>
In-Reply-To: <479768@nixpkgs.nixlore.dev>
References: <479768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479768/commits/91ec024b2bc7f02623e4b58a2996429f5696dbe8
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/dms-shell.nix | 30 +++++++++-----------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/programs/wayland/dms-shell.nix b/nixos/modules/programs/wayland/dms-shell.nix
index 48d180dc50a0..233590bcf3ec 100644
--- a/nixos/modules/programs/wayland/dms-shell.nix
+++ b/nixos/modules/programs/wayland/dms-shell.nix
@@ -30,17 +30,14 @@ let
 
   optionalPackages =
     optionals cfg.enableSystemMonitoring [ pkgs.dgop ]
-    ++ optionals cfg.enableClipboard [
-      pkgs.cliphist
-      pkgs.wl-clipboard
-    ]
     ++ optionals cfg.enableVPN [
       pkgs.glib
       pkgs.networkmanager
     ]
     ++ optional cfg.enableDynamicTheming pkgs.matugen
     ++ optional cfg.enableAudioWavelength pkgs.cava
-    ++ optional cfg.enableCalendarEvents pkgs.khal;
+    ++ optional cfg.enableCalendarEvents pkgs.khal
+    ++ optional cfg.enableClipboardPaste pkgs.wtype;
 in
 {
   imports = [
@@ -49,6 +46,7 @@ in
     (lib.mkRemovedOptionModule (
       path ++ [ "enableSystemSound" ]
     ) "qtmultimedia is now included on dms-shell package.")
+    (lib.mkRemovedOptionModule (path ++ [ "enableClipboard" ]) builtInRemovedMsg)
   ];
 
   options.programs.dms-shell = {
@@ -99,17 +97,6 @@ in
       '';
     };
 
-    enableClipboard = mkOption {
-      type = types.bool;
-      default = true;
-      description = ''
-        Whether to install dependencies required for clipboard management widgets.
-        This enables clipboard history and clipboard manager functionality.
-
-        Requires: cliphist, wl-clipboard
-      '';
-    };
-
     enableVPN = mkOption {
       type = types.bool;
       default = true;
@@ -154,6 +141,17 @@ in
       '';
     };
 
+    enableClipboardPaste = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to install dependencies required for pasting directly from the clipboard history support.
+        This enables pressing Shift+Return for pasting entries from the clipboard history.
+
+        Requires: wtype
+      '';
+    };
+
     quickshell = {
       package = mkPackageOption pkgs "quickshell" { };
     };
