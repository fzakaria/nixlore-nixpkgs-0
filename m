From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comfortaa: modernize
Date: Tue, 28 Jul 2026 21:28:51 +0000
Message-ID: <546831.patch.e96be01ce2c3@nixpkgs.nixlore.dev>
In-Reply-To: <546831@nixpkgs.nixlore.dev>
References: <546831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546831/commits/e96be01ce2c31f77780b52c62d253c411c79c764
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fix version
- use finalAttrs
- use installFonts
- install webfonts
---
 pkgs/by-name/co/comfortaa/package.nix | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/co/comfortaa/package.nix b/pkgs/by-name/co/comfortaa/package.nix
index 8fe38851cac7..0d58e3bbfba8 100644
--- a/pkgs/by-name/co/comfortaa/package.nix
+++ b/pkgs/by-name/co/comfortaa/package.nix
@@ -2,11 +2,17 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "comfortaa";
-  version = "unstable-2021-07-29";
+  version = "3.101-unstable-2021-07-29";
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
 
   src = fetchFromGitHub {
     owner = "googlefonts";
@@ -14,21 +20,20 @@ stdenvNoCC.mkDerivation {
     rev = "2a87ac6f6ea3495150bfa00d0c0fb53dd0a2f11b";
     postFetch = ''
       # Remove the OTF fonts as they are not needed and cause a hash mismatch
-      rm -rf $out/fonts/{OTF,otf}
+      rm -r $out/fonts/{OTF,otf}
     '';
     hash = "sha256-4ZBRaQyYlnt9l4NgBHezuCnR3rKTJ37L41RTbGAhd0M=";
   };
 
-  dontBuild = true;
+  sourceRoot = "${finalAttrs.src.name}/fonts";
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    mkdir -p $out/share/fonts/truetype $out/share/doc/comfortaa
-    cp fonts/TTF/*.ttf $out/share/fonts/truetype
-    cp FONTLOG.txt README.md $out/share/doc/comfortaa
+  dontBuild = true;
 
-    runHook postInstall
+  postInstall = ''
+    mkdir -p $out/share/doc/comfortaa
+    cp ../FONTLOG.txt ../README.md $out/share/doc/comfortaa
   '';
 
   meta = {
@@ -38,4 +43,4 @@ stdenvNoCC.mkDerivation {
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.rycee ];
   };
-}
+})
