From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/lomiri: Replace NIX_GSETTINGS_OVERRIDES_DIR with Dconf database
Date: Fri, 01 Aug 2025 20:26:08 +0000
Message-ID: <430212.patch.be3916c40e08@nixpkgs.nixlore.dev>
In-Reply-To: <430212@nixpkgs.nixlore.dev>
References: <430212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430212/commits/be3916c40e0830503841bc98bd96ccbebef2ec45
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix conflicting NIX_GSETTINGS_OVERRIDES_DIR definitions when enabling multiple DEs.
---
 .../services/desktop-managers/lomiri.nix      | 42 ++++++++-----------
 1 file changed, 18 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index f7d22e13b05b..77762bf9d28b 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -7,9 +7,6 @@
 
 let
   cfg = config.services.desktopManager.lomiri;
-  nixos-gsettings-overrides = pkgs.lomiri.lomiri-gsettings-overrides.override {
-    inherit (cfg) extraGSettingsOverrides extraGSettingsOverridePackages;
-  };
 in
 {
   options.services.desktopManager.lomiri = {
@@ -25,18 +22,6 @@ in
       type = lib.types.bool;
       default = config.services.xserver.displayManager.lightdm.greeters.lomiri.enable || cfg.enable;
     };
-
-    extraGSettingsOverrides = lib.mkOption {
-      description = "Additional GSettings overrides.";
-      type = lib.types.lines;
-      default = "";
-    };
-
-    extraGSettingsOverridePackages = lib.mkOption {
-      description = "List of packages for which GSettings are overridden.";
-      type = lib.types.listOf lib.types.path;
-      default = [ ];
-    };
   };
 
   config = lib.mkMerge [
@@ -58,16 +43,26 @@ in
           "/share/wallpapers"
         ];
 
-        # Override GSettings defaults
-        sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR = "${nixos-gsettings-overrides}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";
-
-        systemPackages = [
-          nixos-gsettings-overrides # GSettings default overrides
-        ]
-        ++ (with pkgs.lomiri; [
+        systemPackages = with pkgs.lomiri; [
           lomiri-wallpapers # default + additional wallpaper
           suru-icon-theme # basic indicator icons
-        ]);
+        ];
+      };
+
+      # Override GSettings defaults
+      programs.dconf = {
+        enable = true;
+        profiles.user.databases = [
+          {
+            settings = {
+              "com/lomiri/shell/launcher" = {
+                logo-picture-uri = "file://${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake-white.svg";
+                home-button-background-color = "#5277C3";
+              };
+            };
+            lockAll = true;
+          }
+        ];
       };
 
       fonts.packages = with pkgs; [
@@ -156,7 +151,6 @@ in
       # Copy-pasted basic stuff
       hardware.graphics.enable = lib.mkDefault true;
       fonts.enableDefaultPackages = lib.mkDefault true;
-      programs.dconf.enable = lib.mkDefault true;
 
       services.accounts-daemon.enable = true;
 
