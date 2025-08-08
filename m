From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] ansel: fix compilation
Date: Fri, 08 Aug 2025 20:20:07 +0000
Message-ID: <432089.patch.99e583be0061@nixpkgs.nixlore.dev>
In-Reply-To: <432089@nixpkgs.nixlore.dev>
References: <432089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432089/commits/99e583be0061af440e4a9717f4193d2923ff2348
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use saxon instead of libxslt like darktable
remove insecure libsoup_2_4
move libxml2 to buildInputs
---
 pkgs/by-name/an/ansel/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 89e301c54729..b5701f4f5094 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -11,7 +11,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  libxslt,
   libxml2,
   cmake,
   exiftool,
@@ -45,7 +44,6 @@
   isocodes,
   libpsl,
   libepoxy,
-  libsoup_2_4,
   exiv2,
   libXtst,
   libthai,
@@ -61,6 +59,7 @@
   libgcrypt,
   graphicsmagick,
   unstableGitUpdater,
+  saxon,
 }:
 
 let
@@ -103,11 +102,11 @@ stdenv.mkDerivation {
     desktop-file-utils
     exiftool
     intltool
-    libxml2
     pkg-config
     perlPackages.perl
     python3Packages.jsonschema
     wrapGAppsHook3
+    saxon
   ];
 
   buildInputs = [
@@ -142,13 +141,12 @@ stdenv.mkDerivation {
     libsecret
     libselinux
     libsepol
-    libsoup_2_4
     libsysprof-capture
     libthai
     libwebp
     libXdmcp
     libxkbcommon
-    libxslt
+    libxml2
     libXtst
     openexr
     openjpeg
@@ -174,11 +172,6 @@ stdenv.mkDerivation {
     hardcodeZeroVersion = true;
   };
 
-  # cmake can't find the binary itself
-  cmakeFlags = [
-    (lib.cmakeFeature "Xsltproc_BIN" (lib.getExe' libxslt "xsltproc"))
-  ];
-
   meta = {
     description = "Darktable fork minus the bloat plus some design vision";
     homepage = "https://ansel.photos/";
