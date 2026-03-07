From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/solaar: init
Date: Sat, 07 Mar 2026 10:52:30 +0000
Message-ID: <497516.patch.41e401ae9fd8@nixpkgs.nixlore.dev>
In-Reply-To: <497516@nixpkgs.nixlore.dev>
References: <497516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497516/commits/41e401ae9fd81cf0e65c9b7a639c44050c3f9f99
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/hardware/logitech.nix           | 13 +--
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/solaar.nix             | 93 +++++++++++++++++++
 4 files changed, 98 insertions(+), 11 deletions(-)
 create mode 100644 nixos/modules/programs/solaar.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e84c3bfbbd63..b6d5a3f69434 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -62,6 +62,8 @@
 
 - [Zapret2](https://github.com/bol-van/zapret2), an extensible DPI bypass program. Available as [services.zapret2](#opt-services.zapret2.enable).
 
+- [Solaar](https://github.com/pwr-Solaar/Solaar), a program to control logitech devices.
+
 - [FlapAlerted](https://github.com/Kioubit/FlapAlerted), detects BGP flapping events and provides statistics based on BGP update messages. Available as [services.flap-alerted](#opt-services.flap-alerted.enable).
 
 - [gocron](https://github.com/flohoss/gocron), a task scheduler with web interface. Available as [services.gocron](#opt-services.gocron.enable).
diff --git a/nixos/modules/hardware/logitech.nix b/nixos/modules/hardware/logitech.nix
index 74c8a230bc46..07adf77a9965 100644
--- a/nixos/modules/hardware/logitech.nix
+++ b/nixos/modules/hardware/logitech.nix
@@ -19,8 +19,8 @@ in
       [ "hardware" "logitech" "wireless" "enable" ]
     )
     (lib.mkRenamedOptionModule
-      [ "hardware" "logitech" "enableGraphical" ]
       [ "hardware" "logitech" "wireless" "enableGraphical" ]
+      [ "programs" "solaar" "enable" ]
     )
   ];
 
@@ -56,20 +56,11 @@ in
 
     wireless = {
       enable = lib.mkEnableOption "support for Logitech Wireless Devices";
-
-      enableGraphical = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Enable graphical support applications.";
-      };
     };
   };
 
   config = lib.mkIf (cfg.wireless.enable || cfg.lcd.enable) {
-    environment.systemPackages =
-      [ ]
-      ++ lib.optional cfg.wireless.enable pkgs.ltunify
-      ++ lib.optional cfg.wireless.enableGraphical pkgs.solaar;
+    environment.systemPackages = lib.optional cfg.wireless.enable pkgs.ltunify;
 
     services.udev = {
       # ltunifi and solaar both provide udev rules but the most up-to-date have been split
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 953343df682e..c8c9dcf057fd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -326,6 +326,7 @@
   ./programs/skim.nix
   ./programs/slock.nix
   ./programs/sniffnet.nix
+  ./programs/solaar.nix
   ./programs/soundmodem.nix
   ./programs/ssh.nix
   ./programs/starship.nix
diff --git a/nixos/modules/programs/solaar.nix b/nixos/modules/programs/solaar.nix
new file mode 100644
index 000000000000..320e8559b8db
--- /dev/null
+++ b/nixos/modules/programs/solaar.nix
@@ -0,0 +1,93 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.solaar;
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkOption
+    types
+    maintainers
+    mkPackageOption
+    ;
+in
+{
+  options.programs.solaar = {
+    enable = mkEnableOption "Solaar, the open source driver for Logitech devices.";
+
+    package = mkPackageOption pkgs "solaar" { };
+
+    userService = {
+      enable = mkEnableOption "Enable the solaar systemd service for each user.";
+
+      window = mkOption {
+        type = types.enum [
+          "show"
+          "hide"
+          "only"
+        ];
+        default = "hide";
+        description = ''
+          Start with window showing / hidden / only (no tray icon).
+        '';
+      };
+
+      batteryIcons = mkOption {
+        type = types.enum [
+          "regular"
+          "symbolic"
+          "solaar"
+        ];
+        default = "regular";
+        description = ''
+          Prefer regular battery / symbolic battery / solaar icons.
+        '';
+      };
+
+      extraArgs = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        example = [ "--restart-on-wake-up" ];
+        description = ''
+          Extra arguments to pass to Solaar.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    hardware.logitech.wireless.enable = lib.mkDefault true;
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.user.services.solaar = mkIf cfg.userService.enable {
+      description = "Solaar, the open source driver for Logitech devices";
+      wantedBy = [ "graphical-session.target" ];
+      partOf = [ "graphical-session.target" ];
+      after = [ "dbus.service" ];
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = lib.escapeShellArgs (
+          [
+            (lib.getExe cfg.package)
+            "--window"
+            cfg.userService.window
+            "--battery-icons"
+            cfg.userService.batteryIcons
+          ]
+          ++ cfg.userService.extraArgs
+        );
+        Restart = "on-failure";
+        RestartSec = "5";
+      };
+    };
+  };
+
+  meta = {
+    maintainers = [ maintainers.Svenum ];
+  };
+}
