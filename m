From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluemap: 5.16 -> 5.29
Date: Tue, 24 Mar 2026 21:05:04 +0000
Message-ID: <503157.patch.68e2510be7a5@nixpkgs.nixlore.dev>
In-Reply-To: <503157@nixpkgs.nixlore.dev>
References: <503157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503157/commits/68e2510be7a54e657ff0f3df599418857038dc6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bluemap.nix | 26 +++++++++++++--------
 pkgs/by-name/bl/bluemap/package.nix         | 10 ++++----
 2 files changed, 22 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/web-apps/bluemap.nix b/nixos/modules/services/web-apps/bluemap.nix
index bd01d6470186..56ac526d2230 100644
--- a/nixos/modules/services/web-apps/bluemap.nix
+++ b/nixos/modules/services/web-apps/bluemap.nix
@@ -110,7 +110,7 @@ in
           metrics = lib.mkEnableOption "Sending usage metrics containing the version of bluemap in use";
         };
       };
-      description = "Settings for the core.conf file, [see upstream docs](https://github.com/BlueMap-Minecraft/BlueMap/blob/master/BlueMapCommon/src/main/resources/de/bluecolored/bluemap/config/core.conf).";
+      description = "Settings for the core.conf file, [see upstream docs](https://github.com/BlueMap-Minecraft/BlueMap/blob/master/common/src/main/resources/de/bluecolored/bluemap/config/core.conf).";
     };
 
     webappSettings = mkOption {
@@ -127,7 +127,7 @@ in
           webroot = config.services.bluemap.webRoot;
         }
       '';
-      description = "Settings for the webapp.conf file, see [upstream docs](https://github.com/BlueMap-Minecraft/BlueMap/blob/master/BlueMapCommon/src/main/resources/de/bluecolored/bluemap/config/webapp.conf).";
+      description = "Settings for the webapp.conf file, see [upstream docs](https://github.com/BlueMap-Minecraft/BlueMap/blob/master/common/src/main/resources/de/bluecolored/bluemap/config/webapp.conf).";
     };
 
     webserverSettings = mkOption {
@@ -147,7 +147,7 @@ in
       default = { };
       description = ''
         Settings for the webserver.conf file, usually not required.
-        [See upstream docs](https://github.com/BlueMap-Minecraft/BlueMap/blob/master/BlueMapCommon/src/main/resources/de/bluecolored/bluemap/config/webserver.conf).
+        [See upstream docs](https://github.com/BlueMap-Minecraft/BlueMap/blob/master/common/src/main/resources/de/bluecolored/bluemap/config/webserver.conf).
       '';
     };
 
@@ -158,7 +158,7 @@ in
           options = {
             world = lib.mkOption {
               type = lib.types.path;
-              description = "Path to world folder containing the dimension to render";
+              description = "Path to the world directory.";
             };
           };
         }
@@ -166,12 +166,14 @@ in
       default = {
         "overworld" = {
           world = "${cfg.defaultWorld}";
+          dimension = "minecraft:overworld";
           ambient-light = 0.1;
           cave-detection-ocean-floor = -5;
         };
 
         "nether" = {
-          world = "${cfg.defaultWorld}/DIM-1";
+          world = "${cfg.defaultWorld}";
+          dimension = "minecraft:the_nether";
           sorting = 100;
           sky-color = "#290000";
           void-color = "#150000";
@@ -184,7 +186,8 @@ in
         };
 
         "end" = {
-          world = "${cfg.defaultWorld}/DIM1";
+          world = "${cfg.defaultWorld}";
+          dimension = "minecraft:the_end";
           sorting = 200;
           sky-color = "#080010";
           void-color = "#080010";
@@ -198,12 +201,14 @@ in
         {
           "overworld" = {
             world = "''${cfg.defaultWorld}";
+            dimension = "minecraft:overworld";
             ambient-light = 0.1;
             cave-detection-ocean-floor = -5;
           };
 
           "nether" = {
-            world = "''${cfg.defaultWorld}/DIM-1";
+            world = "''${cfg.defaultWorld}";
+            dimension = "minecraft:the_nether";
             sorting = 100;
             sky-color = "#290000";
             void-color = "#150000";
@@ -216,7 +221,8 @@ in
           };
 
           "end" = {
-            world = "''${cfg.defaultWorld}/DIM1";
+            world = "''${cfg.defaultWorld}";
+            dimension = "minecraft:the_end";
             sorting = 200;
             sky-color = "#080010";
             void-color = "#080010";
@@ -231,7 +237,7 @@ in
         Settings for files in `maps/`.
         If you define anything here you must define everything yourself.
         See the default for an example with good options for the different world types.
-        For valid values [consult upstream docs](https://github.com/BlueMap-Minecraft/BlueMap/blob/master/BlueMapCommon/src/main/resources/de/bluecolored/bluemap/config/maps/map.conf).
+        For valid values [consult upstream docs](https://github.com/BlueMap-Minecraft/BlueMap/blob/master/common/src/main/resources/de/bluecolored/bluemap/config/maps/map.conf).
       '';
     };
 
@@ -254,7 +260,7 @@ in
       description = ''
         Where the rendered map will be stored.
         Unless you are doing something advanced you should probably leave this alone and configure webRoot instead.
-        [See upstream docs](https://github.com/BlueMap-Minecraft/BlueMap/tree/master/BlueMapCommon/src/main/resources/de/bluecolored/bluemap/config/storages)
+        [See upstream docs](https://github.com/BlueMap-Minecraft/BlueMap/tree/master/common/src/main/resources/de/bluecolored/bluemap/config/storages)
       '';
       default = {
         "file" = {
diff --git a/pkgs/by-name/bl/bluemap/package.nix b/pkgs/by-name/bl/bluemap/package.nix
index 3193c6ce5f87..d238cc989cdf 100644
--- a/pkgs/by-name/bl/bluemap/package.nix
+++ b/pkgs/by-name/bl/bluemap/package.nix
@@ -3,16 +3,18 @@
   stdenvNoCC,
   fetchurl,
   makeWrapper,
-  jre,
+  javaPackages,
 }:
-
+let
+  jre = javaPackages.compiler.temurin-bin.jre-25;
+in
 stdenvNoCC.mkDerivation rec {
   pname = "bluemap";
-  version = "5.16";
+  version = "5.29";
 
   src = fetchurl {
     url = "https://github.com/BlueMap-Minecraft/BlueMap/releases/download/v${version}/BlueMap-${version}-cli.jar";
-    hash = "sha256-eUDVYYkDc4l/j2vpGlLnZUYfQOW+ThxEAQBAc+4NJYA=";
+    hash = "sha256-6DB2f6Y2S1K5MQ+1mFCOvefuxevoNgqYniQNmRr4mjo=";
   };
 
   dontUnpack = true;
