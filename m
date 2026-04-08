From: "gedanziger" <gedanziger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gdm: add extraPackages to extend XDG_DATA_DIRS
Date: Wed, 08 Apr 2026 00:42:05 +0000
Message-ID: <507768.patch.b0ae5a671eb0@nixpkgs.nixlore.dev>
In-Reply-To: <507768@nixpkgs.nixlore.dev>
References: <507768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507768/commits/b0ae5a671eb0d14a288fde12137fc70a823397be
X-GitHub-Login: gedanziger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This value is currently hard to extend/modify as it is an
environment variable. This makes it easier to change.
---
 .../modules/services/display-managers/gdm.nix | 27 ++++++++++++++-----
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
index 9fc92e91018c..62b90efa92b9 100644
--- a/nixos/modules/services/display-managers/gdm.nix
+++ b/nixos/modules/services/display-managers/gdm.nix
@@ -169,6 +169,16 @@ in
         '';
       };
 
+      extraPackages = lib.mkOption {
+        type = lib.types.listOf lib.types.package;
+        default = [ ];
+        example = lib.literalExpression "[ pkgs.gnome-themes-extra ]";
+        description = ''
+          Additional packages to add to XDG_DATA_DIRS for GDM.
+          The `/share` directory of each package will be added to the data path.
+        '';
+      };
+
     };
 
   };
@@ -221,13 +231,16 @@ in
         enable = true;
         environment = {
           GDM_X_SERVER_EXTRA_ARGS = toString (lib.filter (arg: arg != "-terminate") xdmcfg.xserverArgs);
-          XDG_DATA_DIRS = lib.makeSearchPath "share" [
-            gdm # for gnome-login.session
-            config.services.displayManager.sessionData.desktops
-            pkgs.gnome-control-center # for accessibility icon
-            pkgs.adwaita-icon-theme
-            pkgs.hicolor-icon-theme # empty icon theme as a base
-          ];
+          XDG_DATA_DIRS = lib.makeSearchPath "share" (
+            [
+              gdm # for gnome-login.session
+              config.services.displayManager.sessionData.desktops
+              pkgs.gnome-control-center # for accessibility icon
+              pkgs.adwaita-icon-theme
+              pkgs.hicolor-icon-theme # empty icon theme as a base
+            ]
+            ++ cfg.extraPackages
+          );
         }
         // lib.optionalAttrs (xSessionWrapper != null) {
           # Make GDM use this wrapper before running the session, which runs the
