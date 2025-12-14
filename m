From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/dms-shell: update to dms-shell 1.0.2
Date: Sun, 14 Dec 2025 01:12:12 +0000
Message-ID: <470576.patch.e9b36b8ab908@nixpkgs.nixlore.dev>
In-Reply-To: <470576@nixpkgs.nixlore.dev>
References: <470576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470576/commits/e9b36b8ab908f1431012c93756d206262112987a
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/dms-shell.nix | 132 ++++++++++++-------
 1 file changed, 81 insertions(+), 51 deletions(-)

diff --git a/nixos/modules/programs/wayland/dms-shell.nix b/nixos/modules/programs/wayland/dms-shell.nix
index 15a8c01d03e7..48d180dc50a0 100644
--- a/nixos/modules/programs/wayland/dms-shell.nix
+++ b/nixos/modules/programs/wayland/dms-shell.nix
@@ -14,10 +14,20 @@ let
     types
     optional
     optionals
+    mapAttrs
+    mapAttrs'
+    filterAttrs
     ;
 
   cfg = config.programs.dms-shell;
 
+  path = [
+    "programs"
+    "dms-shell"
+  ];
+
+  builtInRemovedMsg = "This is now built-in in DMS and doesn't need additional dependencies.";
+
   optionalPackages =
     optionals cfg.enableSystemMonitoring [ pkgs.dgop ]
     ++ optionals cfg.enableClipboard [
@@ -28,20 +38,33 @@ let
       pkgs.glib
       pkgs.networkmanager
     ]
-    ++ optional cfg.enableBrightnessControl pkgs.brightnessctl
-    ++ optional cfg.enableColorPicker pkgs.hyprpicker
     ++ optional cfg.enableDynamicTheming pkgs.matugen
     ++ optional cfg.enableAudioWavelength pkgs.cava
-    ++ optional cfg.enableCalendarEvents pkgs.khal
-    ++ optional cfg.enableSystemSound pkgs.kdePackages.qtmultimedia;
+    ++ optional cfg.enableCalendarEvents pkgs.khal;
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule (path ++ [ "enableBrightnessControl" ]) builtInRemovedMsg)
+    (lib.mkRemovedOptionModule (path ++ [ "enableColorPicker" ]) builtInRemovedMsg)
+    (lib.mkRemovedOptionModule (
+      path ++ [ "enableSystemSound" ]
+    ) "qtmultimedia is now included on dms-shell package.")
+  ];
+
   options.programs.dms-shell = {
     enable = mkEnableOption "DankMaterialShell, a complete desktop shell for Wayland compositors";
 
     package = mkPackageOption pkgs "dms-shell" { };
 
     systemd = {
+      enable = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to enable DankMaterialShell systemd startup service.
+        '';
+      };
+
       target = mkOption {
         type = types.str;
         default = "graphical-session.target";
@@ -98,28 +121,6 @@ in
       '';
     };
 
-    enableBrightnessControl = mkOption {
-      type = types.bool;
-      default = true;
-      description = ''
-        Whether to install dependencies required for brightness and backlight control.
-        This enables screen brightness adjustment widgets.
-
-        Requires: brightnessctl
-      '';
-    };
-
-    enableColorPicker = mkOption {
-      type = types.bool;
-      default = true;
-      description = ''
-        Whether to install dependencies required for color picking functionality.
-        This enables on-screen color picker tools.
-
-        Requires: hyprpicker
-      '';
-    };
-
     enableDynamicTheming = mkOption {
       type = types.bool;
       default = true;
@@ -153,48 +154,77 @@ in
       '';
     };
 
-    enableSystemSound = mkOption {
-      type = types.bool;
-      default = true;
-      description = ''
-        Whether to install dependencies required for system sound support.
-        This enables audio playback for system notifications and events.
-
-        Requires: qtmultimedia
-      '';
-    };
-
     quickshell = {
       package = mkPackageOption pkgs "quickshell" { };
     };
+
+    plugins = mkOption {
+      type = types.attrsOf (
+        types.submodule {
+          options = {
+            enable = mkOption {
+              type = types.bool;
+              default = true;
+              description = "Whether to enable this plugin";
+            };
+            src = mkOption {
+              type = types.either types.package types.path;
+              description = "Source of the plugin package or path";
+            };
+          };
+        }
+      );
+      default = { };
+      description = "DMS Plugins to install and enable";
+      example = lib.literalExpression ''
+        {
+          DockerManager = {
+            src = pkgs.fetchFromGitHub {
+              owner = "LuckShiba";
+              repo = "DmsDockerManager";
+              rev = "v1.2.0";
+              sha256 = "sha256-VoJCaygWnKpv0s0pqTOmzZnPM922qPDMHk4EPcgVnaU=";
+            };
+          };
+          AnotherPlugin = {
+            enable = true;
+            src = pkgs.another-plugin;
+          };
+        }
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
-    environment.etc."xdg/quickshell/dms".source = "${cfg.package}/share/quickshell/dms";
+    systemd.packages = lib.mkIf cfg.systemd.enable [ cfg.package ];
 
-    systemd.packages = [ cfg.package ];
-
-    systemd.user.services.dms = {
+    systemd.user.services.dms = lib.mkIf cfg.systemd.enable {
       wantedBy = [ cfg.systemd.target ];
-      restartTriggers = optional cfg.systemd.restartIfChanged "${cfg.package}/share/quickshell/dms";
+      restartIfChanged = cfg.systemd.restartIfChanged;
       path = lib.mkForce [ ];
     };
 
     environment.systemPackages = [
       cfg.package
       cfg.quickshell.package
-      pkgs.ddcutil
-      pkgs.libsForQt5.qt5ct
-      pkgs.kdePackages.qt6ct
     ]
     ++ optionalPackages;
 
-    fonts.packages = with pkgs; [
-      fira-code
-      inter
-      material-symbols
-    ];
-
+    environment.etc =
+      mapAttrs'
+        (name: value: {
+          name = "xdg/quickshell/dms-plugins/${name}";
+          inherit value;
+        })
+        (
+          mapAttrs (name: plugin: {
+            source = plugin.src;
+          }) (filterAttrs (n: v: v.enable) cfg.plugins)
+        );
+
+    services.power-profiles-daemon.enable = lib.mkDefault true;
+    services.accounts-daemon.enable = lib.mkDefault true;
+    hardware.i2c.enable = lib.mkDefault true;
     hardware.graphics.enable = lib.mkDefault true;
   };
 
