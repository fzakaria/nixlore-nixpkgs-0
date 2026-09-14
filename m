From: "Curious" <Curious@curious.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/dms-shell: remove optional dependency options
Date: Mon, 14 Sep 2026 20:28:09 +0000
Message-ID: <563323.patch.76bfc3030a4d@nixpkgs.nixlore.dev>
In-Reply-To: <563323@nixpkgs.nixlore.dev>
References: <563323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563323/commits/76bfc3030a4dd83f7f2a7128d26976060fc9d5fb
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/programs/wayland/dms-shell.nix  | 69 ++++---------------
 2 files changed, 15 insertions(+), 56 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index c03297bd62bd..7c73dc519eb4 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -285,6 +285,8 @@
 
 - The COSMIC desktop module now enables by default `system76-power` and `system76-scheduler` following upstream recommended packages. The previous power managment service can be enabled back by setting `services.power-profiles-daemon.enable = true`.
 
+- The `programs.dms-shell.enableVPN`, `enableDynamicTheming`, `enableAudioWavelength`, and `enableCalendarEvents` options have been removed. These options only installed optional dependencies; install the required dependencies separately and configure their use in DankMaterialShell.
+
 ## Other Notable Changes {#sec-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/programs/wayland/dms-shell.nix b/nixos/modules/programs/wayland/dms-shell.nix
index 6cf4c40a53b0..fbb770e56890 100644
--- a/nixos/modules/programs/wayland/dms-shell.nix
+++ b/nixos/modules/programs/wayland/dms-shell.nix
@@ -12,8 +12,6 @@ let
     mkIf
     mkPackageOption
     types
-    optional
-    optionals
     mapAttrs
     mapAttrs'
     filterAttrs
@@ -28,14 +26,6 @@ let
 
   builtInRemovedMsg = "This is now built-in in DMS and doesn't need additional dependencies.";
 
-  optionalPackages =
-    optionals cfg.enableVPN [
-      pkgs.glib
-      pkgs.networkmanager
-    ]
-    ++ optional cfg.enableDynamicTheming pkgs.matugen
-    ++ optional cfg.enableAudioWavelength pkgs.cava
-    ++ optional cfg.enableCalendarEvents pkgs.khal;
 in
 {
   imports = [
@@ -47,6 +37,18 @@ in
     (lib.mkRemovedOptionModule (path ++ [ "enableClipboard" ]) builtInRemovedMsg)
     (lib.mkRemovedOptionModule (path ++ [ "enableSystemMonitoring" ]) builtInRemovedMsg)
     (lib.mkRemovedOptionModule (path ++ [ "enableClipboardPaste" ]) builtInRemovedMsg)
+    (lib.mkRemovedOptionModule (path ++ [ "enableVPN" ])
+      "Networking backends are detected by DMS at runtime. Configure the desired networking service separately."
+    )
+    (lib.mkRemovedOptionModule (
+      path ++ [ "enableDynamicTheming" ]
+    ) "Install matugen separately to use DMS dynamic theming.")
+    (lib.mkRemovedOptionModule (
+      path ++ [ "enableAudioWavelength" ]
+    ) "Install cava separately to use the DMS audio visualizer.")
+    (lib.mkRemovedOptionModule (
+      path ++ [ "enableCalendarEvents" ]
+    ) "Install a supported calendar backend separately and select it in DMS settings.")
   ];
 
   options.programs.dms-shell = {
@@ -86,50 +88,6 @@ in
       };
     };
 
-    enableVPN = mkOption {
-      type = types.bool;
-      default = true;
-      description = ''
-        Whether to install dependencies required for VPN widgets.
-        This enables VPN status monitoring and management through NetworkManager.
-
-        Requires: glib, networkmanager
-      '';
-    };
-
-    enableDynamicTheming = mkOption {
-      type = types.bool;
-      default = true;
-      description = ''
-        Whether to install dependencies required for dynamic theming support.
-        This enables automatic theme generation based on wallpapers and other sources.
-
-        Requires: matugen
-      '';
-    };
-
-    enableAudioWavelength = mkOption {
-      type = types.bool;
-      default = true;
-      description = ''
-        Whether to install dependencies required for audio wavelength visualization.
-        This enables audio spectrum and waveform visualizer widgets.
-
-        Requires: cava
-      '';
-    };
-
-    enableCalendarEvents = mkOption {
-      type = types.bool;
-      default = true;
-      description = ''
-        Whether to install dependencies required for calendar events support.
-        This enables calendar widgets that display events and reminders via khal.
-
-        Requires: khal
-      '';
-    };
-
     quickshell = {
       package = mkPackageOption pkgs "quickshell" { };
     };
@@ -183,8 +141,7 @@ in
     environment.systemPackages = [
       cfg.package
       cfg.quickshell.package
-    ]
-    ++ optionalPackages;
+    ];
 
     environment.etc =
       mapAttrs'
