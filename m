From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cosmic-greeter: allow use with other WM/DE
Date: Sun, 27 Jul 2025 09:02:53 +0000
Message-ID: <428803.patch.f4d06754ed08@nixpkgs.nixlore.dev>
In-Reply-To: <428803@nixpkgs.nixlore.dev>
References: <428803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428803/commits/f4d06754ed08360c12cc88d1780b2f41f644ba6a
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit allows users to use `cosmic-greeter` as their display
manager with their choice of window manager/desktop environment.
---
 .../display-managers/cosmic-greeter.nix         | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
index fa8c6835bd49..2bac5ffb2600 100644
--- a/nixos/modules/services/display-managers/cosmic-greeter.nix
+++ b/nixos/modules/services/display-managers/cosmic-greeter.nix
@@ -12,6 +12,7 @@
 
 let
   cfg = config.services.displayManager.cosmic-greeter;
+  cfgCosmic = config.services.desktopManager.cosmic;
   cfgAutoLogin = config.services.displayManager.autoLogin;
 in
 
@@ -21,6 +22,18 @@ in
   options.services.displayManager.cosmic-greeter = {
     enable = lib.mkEnableOption "COSMIC greeter";
     package = lib.mkPackageOption pkgs "cosmic-greeter" { };
+
+    loginSessionCommand = lib.mkOption {
+      type = lib.types.str;
+      default = lib.optionalString cfgCosmic.enable ''${lib.getExe' pkgs.coreutils "env"} XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" systemd-cat -t cosmic-greeter ${lib.getExe pkgs.cosmic-comp} ${lib.getExe cfg.package}'';
+      example = lib.literalExpression ''"${lib.getExe config.programs.hyprland.package}"'';
+    };
+
+    autologinSessionCommand = lib.mkOption {
+      type = lib.types.str;
+      default = lib.optionalString cfgCosmic.enable ''${lib.getExe' pkgs.coreutils "env"} XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" systemd-cat -t cosmic-session ${lib.getExe' pkgs.cosmic-session "start-cosmic"}'';
+      example = lib.literalExpression ''"${lib.getExe config.programs.hyprland.package}"'';
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -29,11 +42,11 @@ in
       settings = {
         default_session = {
           user = "cosmic-greeter";
-          command = ''${lib.getExe' pkgs.coreutils "env"} XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" systemd-cat -t cosmic-greeter ${lib.getExe pkgs.cosmic-comp} ${lib.getExe cfg.package}'';
+          command = cfg.loginSessionCommand;
         };
         initial_session = lib.mkIf (cfgAutoLogin.enable && (cfgAutoLogin.user != null)) {
           user = cfgAutoLogin.user;
-          command = ''${lib.getExe' pkgs.coreutils "env"} XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" systemd-cat -t cosmic-session ${lib.getExe' pkgs.cosmic-session "start-cosmic"}'';
+          command = cfg.autologinSessionCommand;
         };
       };
     };
