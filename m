From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vvvvvv: modernize
Date: Mon, 23 Feb 2026 22:11:19 +0000
Message-ID: <493465.patch.eb9eb8148a01@nixpkgs.nixlore.dev>
In-Reply-To: <493465@nixpkgs.nixlore.dev>
References: <493465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493465/commits/eb9eb8148a01380b127cfb0b757ecb23e9af24c1
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Keenan Weaver <keenanweaver@protonmail.com>
Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/vv/vvvvvv/package.nix | 43 +++++++++++++++++-------------
 1 file changed, 25 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/vv/vvvvvv/package.nix b/pkgs/by-name/vv/vvvvvv/package.nix
index fd4953794c91..e78e1c65c707 100644
--- a/pkgs/by-name/vv/vvvvvv/package.nix
+++ b/pkgs/by-name/vv/vvvvvv/package.nix
@@ -11,12 +11,21 @@
   faudio,
   physfs,
   SDL2,
+  sdl_gamecontrollerdb,
   tinyxml-2,
   imagemagick,
   makeAndPlay ? false,
 }:
 
-stdenv.mkDerivation rec {
+let
+  dataZip = fetchurl {
+    url = "https://thelettervsixtim.es/makeandplay/data.zip";
+    name = "data.zip";
+    hash = "sha256-x2eAlZT2Ry2p9WE252ZX44ZA1YQWSkYRIlCsYpPswOo=";
+    meta.license = lib.licenses.unfree;
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "vvvvvv";
   version = "2.4.4-unstable-2026-08-11";
 
@@ -28,6 +37,9 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   patches = [
     (fetchpatch {
       name = "use-vendored-lodepng.patch"; # Not packaged in nixpkgs atm
@@ -37,13 +49,6 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  dataZip = fetchurl {
-    url = "https://thelettervsixtim.es/makeandplay/data.zip";
-    name = "data.zip";
-    hash = "sha256-x2eAlZT2Ry2p9WE252ZX44ZA1YQWSkYRIlCsYpPswOo=";
-    meta.license = lib.licenses.unfree;
-  };
-
   nativeBuildInputs = [
     cmake
     makeWrapper
@@ -61,17 +66,17 @@ stdenv.mkDerivation rec {
   cmakeDir = "../desktop_version";
 
   cmakeFlags = [
-    "-DBUNDLE_DEPENDENCIES=OFF"
-  ]
-  ++ lib.optional makeAndPlay "-DMAKEANDPLAY=ON";
+    (lib.cmakeBool "BUNDLE_DEPENDENCIES" false)
+    (lib.cmakeBool "MAKEANDPLAY" makeAndPlay)
+  ];
 
   desktopItems = [
     (makeDesktopItem {
       type = "Application";
       name = "VVVVVV";
       desktopName = "VVVVVV";
-      comment = meta.description;
-      exec = "vvvvvv";
+      comment = finalAttrs.meta.description;
+      exec = finalAttrs.meta.mainProgram;
       icon = "VVVVVV";
       terminal = false;
       categories = [ "Game" ];
@@ -81,13 +86,14 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
     mkdir -p $out/share/icons/hicolor/32x32/apps
-    install -Dm755 VVVVVV $out/bin/vvvvvv
+    install -Dm755 VVVVVV $out/libexec/vvvvvv/VVVVVV
+    ln -s ${sdl_gamecontrollerdb}/share/gamecontrollerdb.txt $out/libexec/vvvvvv/gamecontrollerdb.txt
     # There's only one icon in the ico anyway
     magick "$src/desktop_version/icon.ico[-1]" "$out/share/icons/hicolor/32x32/apps/VVVVVV.png"
     cp -r "$src/desktop_version/fonts/" "$out/share/"
     cp -r "$src/desktop_version/lang/" "$out/share/"
 
-    wrapProgram $out/bin/vvvvvv \
+    makeWrapper $out/libexec/vvvvvv/VVVVVV $out/bin/vvvvvv \
       --add-flags "-assets ${dataZip}" \
       --add-flags "-langdir $out/share/lang" \
       --add-flags "-fontsdir $out/share/fonts"
@@ -97,7 +103,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description =
-      "A retro-styled platform game"
+      "Retro-styled platform game"
       + lib.optionalString makeAndPlay " (redistributable, without original levels)";
     longDescription = ''
       VVVVVV is a platform game all about exploring one simple mechanical
@@ -107,9 +113,10 @@ stdenv.mkDerivation rec {
       (Redistributable version, doesn't include the original levels.)
     '';
     homepage = "https://thelettervsixtim.es";
-    changelog = "https://github.com/TerryCavanagh/VVVVVV/releases/tag/${src.rev}";
+    changelog = "https://github.com/TerryCavanagh/VVVVVV/releases/tag/2.4.4";
     license = lib.licenses.unfree;
+    mainProgram = "vvvvvv";
     maintainers = [ ];
     platforms = lib.platforms.unix;
   };
-}
+})
