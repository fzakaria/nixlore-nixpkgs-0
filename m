From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma-login-manager: add extraPackages
Date: Sat, 05 Sep 2026 15:43:04 +0000
Message-ID: <560239.patch.c5ff0359ac20@nixpkgs.nixlore.dev>
In-Reply-To: <560239@nixpkgs.nixlore.dev>
References: <560239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560239/commits/c5ff0359ac20db05aa88b6b7c4049b93730f2616
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/plasma-login-manager.nix | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/display-managers/plasma-login-manager.nix b/nixos/modules/services/display-managers/plasma-login-manager.nix
index b0d2fb01b76e..29fe3e99c11c 100644
--- a/nixos/modules/services/display-managers/plasma-login-manager.nix
+++ b/nixos/modules/services/display-managers/plasma-login-manager.nix
@@ -34,6 +34,8 @@ let
 
   defaultConfigFile = iniFmt.generate "00-nixos-defaults.conf" defaultConfig;
   userConfigFile = iniFmt.generate "99-user.conf" cfg.settings;
+
+  xdgDataDirs = lib.makeSearchPath "share" ([ dmcfg.sessionData.desktops ] ++ cfg.extraPackages);
 in
 {
   options.services.displayManager.plasma-login-manager = {
@@ -51,6 +53,16 @@ in
       };
       description = "Additional settings for Plasma Login Manager (see `man plasmalogin.conf`)";
     };
+
+    extraPackages = mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      example = lib.literalExpression "[ pkgs.kdePackages.breeze-icons ]";
+      description = ''
+        Extra packages to be made available to the Plasma Login Manager greeter environment.
+        Useful for custom icon themes, look-and-feel packages, cursors, and fonts.
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
@@ -66,16 +78,12 @@ in
       path = [ cfg.package ];
       wantedBy = [ "graphical.target" ];
       restartIfChanged = false;
-      environment.XDG_DATA_DIRS = lib.mkIf (
-        dmcfg.sessionPackages != [ ]
-      ) "${dmcfg.sessionData.desktops}/share";
+      environment.XDG_DATA_DIRS = xdgDataDirs;
     };
 
     systemd.user.services.plasma-login = {
       overrideStrategy = "asDropin";
-      environment.XDG_DATA_DIRS = lib.mkIf (
-        dmcfg.sessionPackages != [ ]
-      ) "${dmcfg.sessionData.desktops}/share";
+      environment.XDG_DATA_DIRS = xdgDataDirs;
     };
 
     systemd.defaultUnit = "graphical.target";
