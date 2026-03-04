From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/environment.pointerCursor: init module
Date: Wed, 04 Mar 2026 20:06:57 +0000
Message-ID: <496672.patch.33f293be3a29@nixpkgs.nixlore.dev>
In-Reply-To: <496672@nixpkgs.nixlore.dev>
References: <496672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496672/commits/33f293be3a295b4ccf45c5d332e716bf51f97da5
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/config/system-cursor.nix        | 151 ++++++++++++++++++
 nixos/modules/module-list.nix                 |   1 +
 3 files changed, 154 insertions(+)
 create mode 100644 nixos/modules/config/system-cursor.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index d1c68cc8f7aa..7751b25a7725 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -124,6 +124,8 @@
 
 - [whois](https://packages.qa.debian.org/w/whois.html), an intelligent WHOIS client. Available as `programs.whois`.
 
+- `environment.pointerCursor`, a module for configuring system-wide pointer settings with various backends.
+
 ## Backward Incompatibilities {#sec-release-26.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/config/system-cursor.nix b/nixos/modules/config/system-cursor.nix
new file mode 100644
index 000000000000..786498493bf7
--- /dev/null
+++ b/nixos/modules/config/system-cursor.nix
@@ -0,0 +1,151 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.environment.pointerCursor;
+
+  inherit (lib)
+    mkEnableOption
+    mkOption
+    mkPackageOption
+    mkDefault
+    mkIf
+    types
+    literalExpression
+    ;
+in
+{
+  options.environment.pointerCursor = {
+    enable = mkEnableOption ''
+      cursor config generation.
+
+      Top-level options declared under this this module are backend independent
+      options. Options declared under namespaces such as ‘gdm’ are backend
+      specific options. You can disable configurations for specific backends via
+      their ‘enable’ option. For example, set
+      [](#opt-environment.pointerCursor.gdm.enable) to ‘false’ to disable GDM
+      cursor configurations.
+
+      To apply the configurations, the relevant subsytems must also be
+      configured. For example, [](#opt-services.displayManager.gdm.enable) needs
+      to be set in order for [](#opt-environment.pointerCursor.gdm.enable) to
+      apply GDM cursor configuration'';
+
+    package = mkPackageOption pkgs "cursor theme" {
+      default = null;
+      nullable = true;
+      example = "vanilla-dmz";
+    };
+
+    name = mkOption {
+      type = types.str;
+      example = "Vanilla-DMZ";
+      description = "The cursor name within the package.";
+    };
+
+    size = mkOption {
+      type = types.ints.positive;
+      default = 32;
+      example = 64;
+      description = "The cursor size.";
+    };
+
+    gdm.enable = mkEnableOption "GDM config generation for {option}`environment.pointerCursor`" // {
+      default = true;
+    };
+
+    sddm.enable = mkEnableOption "SDDM config generation for {option}`environment.pointerCursor`" // {
+      default = true;
+    };
+
+    lightdm.greeters = {
+      gtk.enable =
+        mkEnableOption "LightDM GTK Greeter config generation for {option}`environment.pointerCursor`"
+        // {
+          default = true;
+        };
+
+      slick.enable =
+        mkEnableOption "Slick-Greeter config generation for {option}`environment.pointerCursor`"
+        // {
+          default = true;
+        };
+    };
+
+    dms-greeter.enable =
+      mkEnableOption "DankMaterialShell greeter config generation for {option}`environment.pointerCursor`"
+      // {
+        default = true;
+      };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    environment.sessionVariables = {
+      XCURSOR_THEME = mkDefault cfg.name;
+      XCURSOR_SIZE = mkDefault cfg.size;
+      # Set directory to look for cursors in, needed for some applications
+      # that are unable to find cursors otherwise. See:
+      # https://github.com/nix-community/home-manager/issues/2812
+      # https://wiki.archlinux.org/title/Cursor_themes#Environment_variable
+      XCURSOR_PATH = [ "/run/current-system/sw/share/icons" ];
+    };
+
+    programs.dconf.profiles.gdm.databases =
+      mkIf (config.services.displayManager.gdm.enable && cfg.gdm.enable)
+        [
+          {
+            settings."org/gnome/desktop/interface" = {
+              cursor-theme = cfg.name;
+              cursor-size = lib.gvariant.mkInt32 cfg.size;
+            };
+          }
+        ];
+
+    services.displayManager.sddm.settings =
+      mkIf (config.services.displayManager.sddm.enable && cfg.sddm.enable)
+        {
+          Theme = {
+            CursorTheme = cfg.name;
+            CursorSize = cfg.size;
+          };
+        };
+
+    services.xserver.displayManager.lightdm.greeters.gtk.cursorTheme =
+      mkIf
+        (
+          config.services.xserver.displayManager.lightdm.enable
+          && config.services.xserver.displayManager.lightdm.greeters.gtk.enable
+          && cfg.lightdm.greeters.gtk.enable
+        )
+        {
+          inherit (cfg) package name size;
+        };
+
+    services.xserver.displayManager.lightdm.greeters.slick.cursorTheme =
+      mkIf
+        (
+          config.services.xserver.displayManager.lightdm.enable
+          && config.services.xserver.displayManager.lightdm.greeters.slick.enable
+          && cfg.lightdm.greeters.gtk.enable
+        )
+        {
+          inherit (cfg) package name size;
+        };
+
+    services.displayManager.dms-greeter.compositor.customConfig =
+      mkIf (config.services.displayManager.dms-greeter.enable && cfg.dms-greeter.enable)
+        ''
+          include "${pkgs.writeText "dms-greeter-cursor-config.kdl" ''
+            cursor {
+                xcursor-theme "${cfg.name}"
+                xcursor-size ${toString cfg.size}
+            }
+          ''}"
+        '';
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fb773e97f7ef..fb17e46adc9b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -32,6 +32,7 @@
   ./config/swap.nix
   ./config/sysctl.nix
   ./config/sysfs.nix
+  ./config/system-cursor.nix
   ./config/system-environment.nix
   ./config/system-path.nix
   ./config/terminfo.nix
