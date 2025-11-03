From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rusty-path-of-building: 0.2.6 -> 0.2.7
Date: Mon, 03 Nov 2025 00:01:44 +0000
Message-ID: <457937.patch.d4a15f921b80@nixpkgs.nixlore.dev>
In-Reply-To: <457937@nixpkgs.nixlore.dev>
References: <457937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457937/commits/d4a15f921b805d13826fb723b560db29178781fb
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also use icon that's now vendored in upstream repo.
---
 .../ru/rusty-path-of-building/package.nix     | 26 +++++--------------
 1 file changed, 7 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ru/rusty-path-of-building/package.nix b/pkgs/by-name/ru/rusty-path-of-building/package.nix
index d25cf32ca346..4812537786fb 100644
--- a/pkgs/by-name/ru/rusty-path-of-building/package.nix
+++ b/pkgs/by-name/ru/rusty-path-of-building/package.nix
@@ -15,24 +15,18 @@
   wayland,
 }:
 
-let
-  icon = fetchurl {
-    url = "https://raw.githubusercontent.com/PathOfBuildingCommunity/PathOfBuilding-Launcher/9ee18657fa6597c42811152604da4e6b73fac342/PathOfBuilding.ico";
-    hash = "sha256-9EW4ld+xg7GLfd4dEY/xUCBMnKb3uu7LBq2Of3Gq1Y8=";
-  };
-in
 rustPlatform.buildRustPackage rec {
   pname = "rusty-path-of-building";
-  version = "0.2.6";
+  version = "0.2.7";
 
   src = fetchFromGitHub {
     owner = "meehl";
     repo = "rusty-path-of-building";
     rev = "v${version}";
-    hash = "sha256-U2OWNV8bUNXo8/Sro+gV/o3O/D1lMWVlbX3tCONmGOk=";
+    hash = "sha256-J/tTifOcbY1mfcNbQFN4Vdyl78O7vTVbfew3fcnVyTA=";
   };
 
-  cargoHash = "sha256-xB7nhCqUalGE0M762Zw7vVFKzz/TgnMU77xbEHorJ2U=";
+  cargoHash = "sha256-Oekl6SDIvgFIzPnve7nuib3fEjPGC46F/TNULmgOpew=";
 
   nativeBuildInputs = [
     pkg-config
@@ -62,13 +56,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postInstall = ''
-    icotool -x ${icon}
-
-    for size in 16 32 48 256; do
-      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
-      install -Dm 644 *PathOfBuilding*"$size"x"$size"*.png \
-        $out/share/icons/hicolor/"$size"x"$size"/apps/pathofbuilding.png
-    done
+    install -Dm444 assets/icon.png $out/share/icons/hicolor/256x256/apps/path-of-building.png
   '';
 
   postFixup = ''
@@ -88,13 +76,13 @@ rustPlatform.buildRustPackage rec {
 
   desktopItems = [
     (makeDesktopItem {
-      name = "rusty-path-of-building";
+      name = "rusty-path-of-building-1";
       desktopName = "Path of Building";
       comment = "Offline build planner for Path of Exile";
       exec = "rusty-path-of-building poe1";
       terminal = false;
       type = "Application";
-      icon = "pathofbuilding";
+      icon = "path-of-building";
       categories = [ "Game" ];
       keywords = [
         "poe"
@@ -111,7 +99,7 @@ rustPlatform.buildRustPackage rec {
       exec = "rusty-path-of-building poe2";
       terminal = false;
       type = "Application";
-      icon = "pathofbuilding";
+      icon = "path-of-building";
       categories = [ "Game" ];
       keywords = [
         "poe"
