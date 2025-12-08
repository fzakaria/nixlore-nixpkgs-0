From: "Manse" <122305437+PedroManse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ly: freeform settings + explicit options
Date: Mon, 08 Dec 2025 15:45:00 +0000
Message-ID: <469020.patch.dea39fe3dce6@nixpkgs.nixlore.dev>
In-Reply-To: <469020@nixpkgs.nixlore.dev>
References: <469020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469020/commits/dea39fe3dce627eba47380d9f3b99d911a45697a
X-GitHub-Login: PedroManse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And apply suggestions from code review

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 .../modules/services/display-managers/ly.nix  | 128 ++++++++++++++----
 1 file changed, 102 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index 7bc23926db36..cf4bde213fe1 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -13,10 +13,6 @@ let
   cfg = config.services.displayManager.ly;
   xEnv = config.systemd.services.display-manager.environment;
 
-  ly = cfg.package.override { x11Support = cfg.x11Support; };
-
-  iniFmt = pkgs.formats.iniWithGlobalSection { };
-
   inherit (lib)
     attrNames
     concatMapStrings
@@ -28,6 +24,10 @@ let
     optionalAttrs
     ;
 
+  ly = cfg.package.override { x11Support = cfg.x11Support; };
+
+  iniFmt = pkgs.formats.iniWithGlobalSection { };
+
   xserverWrapper = pkgs.writeShellScript "xserver-wrapper" ''
     ${concatMapStrings (n: ''
       export ${n}="${getAttr n xEnv}"
@@ -35,33 +35,42 @@ let
     exec systemd-cat -t xserver-wrapper ${xdmcfg.xserverBin} ${toString xdmcfg.xserverArgs} "$@"
   '';
 
+  # Internal config values
   defaultConfig = {
+    path = "/run/current-system/sw/bin";
+    service_name = "ly";
+
     shutdown_cmd = "/run/current-system/systemd/bin/systemctl poweroff";
     restart_cmd = "/run/current-system/systemd/bin/systemctl reboot";
-    service_name = "ly";
-    path = "/run/current-system/sw/bin";
     term_reset_cmd = "${pkgs.ncurses}/bin/tput reset";
     term_restore_cursor_cmd = "${pkgs.ncurses}/bin/tput cnorm";
-    waylandsessions = "${dmcfg.sessionData.desktops}/share/wayland-sessions";
-    xsessions = "${dmcfg.sessionData.desktops}/share/xsessions";
-    xauth_cmd = lib.optionalString xcfg.enable "${pkgs.xauth}/bin/xauth";
-    x_cmd = lib.optionalString xcfg.enable xserverWrapper;
     setup_cmd = dmcfg.sessionData.wrapper;
     brightness_up_cmd = "${lib.getExe pkgs.brightnessctl} -q -n s +10%";
     brightness_down_cmd = "${lib.getExe pkgs.brightnessctl} -q -n s 10%-";
+    waylandsessions = "${dmcfg.sessionData.desktops}/share/wayland-sessions";
+  }
+  # Default config values only for x.org
+  // optionalAttrs xcfg.enable {
+    xsessions = "${dmcfg.sessionData.desktops}/share/xsessions";
+    xauth_cmd = "${pkgs.xauth}/bin/xauth";
+    x_cmd = xserverWrapper;
   }
+  # Default config values only for auto-login
   // optionalAttrs dmcfg.autoLogin.enable {
     auto_login_service = "ly-autologin";
     auto_login_session = dmcfg.sessionData.autologinSession;
     auto_login_user = dmcfg.autoLogin.user;
   };
 
-  finalConfig = defaultConfig // cfg.settings;
+  resultingConfig = defaultConfig // cfg.settings;
 
-  cfgFile = iniFmt.generate "config.ini" { globalSection = finalConfig; };
+  cfgFile = iniFmt.generate "config.ini" {
+    globalSection = resultingConfig;
+  };
 
 in
 {
+
   options = {
     services.displayManager.ly = {
       enable = mkEnableOption "ly as the display manager";
@@ -70,25 +79,95 @@ in
         type = lib.types.bool;
         default = true;
       };
-
       package = mkPackageOption pkgs [ "ly" ] { };
-
       settings = mkOption {
-        type = with lib.types; attrsOf iniFmt.lib.types.atom;
+        type = lib.types.submodule {
+          freeformType = lib.types.attrsOf iniFmt.lib.types.atom;
+
+          options = {
+            animation = mkOption {
+              type = lib.types.str;
+              default = "none";
+              example = "doom";
+              description = ''
+                The active animation.
+                Use "none" for no animation.
+              '';
+            };
+
+            clock = mkOption {
+              type = lib.types.nullOr lib.types.str;
+              default = null;
+              example = "%c";
+              description = ''
+                Format string for clock in top right corner (see {manpage}`strftime(3)`).
+                If null, the clock won't be shown.
+              '';
+            };
+
+            custom_sessions = mkOption {
+              type = lib.types.nullOr lib.types.str;
+              default = null;
+              example = "/etc/ly/custom-sessions";
+              description = ''
+                Custom sessions directory.
+                You can specify multiple directories,
+                e.g. {file}`/etc/ly/custom-sessions:/run/current-system/sw/share/ly/custom-sessions`
+              '';
+            };
+
+            lang = mkOption {
+              type = lib.types.str;
+              default = "en";
+              description = ''
+                Active language.
+                Available languages can be found in <https://codeberg.org/fairyglade/ly/src/branch/master/res/lang>.
+              '';
+            };
+
+            save = mkOption {
+              type = lib.types.bool;
+              default = true;
+              description = "Save the current desktop and login as defaults, and load them on startup";
+            };
+
+            clear_password = mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = "Erase password input on failure";
+            };
+
+            full_color = mkOption {
+              type = lib.types.bool;
+              default = true;
+              description = ''
+                Render true colors (if supported). If false, output will be in eight-color mode.
+                More details at: https://codeberg.org/fairyglade/ly/src/branch/master/res/config.ini
+              '';
+            };
+
+          };
+
+        };
+
         default = { };
+
         example = {
-          load = false;
-          save = false;
+          animation = "colormix";
+          clock = "%d/%m/%Y";
+          bigclock = "en";
+          bigclock_seconds = true;
         };
+
         description = ''
-          Extra settings merged in and overwriting defaults in config.ini.
+          Configuration for ly. Check <https://codeberg.org/fairyglade/ly/src/tag/v1.4.1/res/config.ini>
+          for available options and their behaviour.
         '';
       };
     };
   };
 
   config = mkIf cfg.enable {
-
     assertions = [
       {
         assertion = dmcfg.autoLogin.enable -> dmcfg.sessionData.autologinSession != null;
@@ -169,7 +248,6 @@ in
 
     services = {
       dbus.packages = [ ly ];
-
       displayManager = {
         enable = true;
         generic = {
@@ -182,15 +260,13 @@ in
         ly.settings.tty = 1;
       };
 
-      xserver = {
-        # To enable user switching, allow ly to allocate displays dynamically.
-        display = null;
-      };
+      # To enable user switching, allow ly to allocate displays dynamically.
+      xserver.display = null;
     };
 
     systemd = {
       # We're not using the upstream unit, so copy these:
-      # https://github.com/fairyglade/ly/blob/master/res/ly.service
+      # https://codeberg.org/fairyglade/ly/src/branch/master/res/ly@.service
       services.display-manager = {
         after = [
           "systemd-user-sessions.service"
@@ -200,7 +276,7 @@ in
         serviceConfig = {
           Type = "idle";
           StandardInput = "tty";
-          TTYPath = "/dev/tty${toString finalConfig.tty}";
+          TTYPath = "/dev/tty${toString resultingConfig.tty}";
           TTYReset = "yes";
           TTYVHangup = "yes";
         };
