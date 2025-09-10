From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siril: 1.2.6 -> 1.4.0
Date: Wed, 10 Sep 2025 21:59:24 +0000
Message-ID: <441906.patch.ace3147ec7f9@nixpkgs.nixlore.dev>
In-Reply-To: <441906@nixpkgs.nixlore.dev>
References: <441906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441906/commits/ace3147ec7f9469c2e0bfd0c1f2aaa17b05fb3d8
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siril/package.nix | 31 ++++++++++++++++++-------------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/si/siril/package.nix b/pkgs/by-name/si/siril/package.nix
index afae29ab2724..d35779d0f926 100644
--- a/pkgs/by-name/si/siril/package.nix
+++ b/pkgs/by-name/si/siril/package.nix
@@ -9,9 +9,11 @@
   git,
   criterion,
   gtk3,
+  gtksourceview4,
   libconfig,
   gnuplot,
   opencv,
+  python3,
   json-glib,
   fftwFloat,
   cfitsio,
@@ -23,24 +25,28 @@
   libraw,
   libtiff,
   libpng,
+  libgit2,
   libjpeg,
+  libjxl,
   libheif,
+  libxisf,
   ffms,
   wrapGAppsHook3,
   curl,
+  yyjson,
   versionCheckHook,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "siril";
-  version = "1.2.6";
+  version = "1.4.0";
 
   src = fetchFromGitLab {
     owner = "free-astro";
     repo = "siril";
     tag = finalAttrs.version;
-    hash = "sha256-pSJp4Oj8x4pKuwPSaSyGbyGfpnanoWBxAdXtzGTP7uA=";
+    hash = "sha256-qE1K3/o7ubrIEWldRgus1quSVehJqjFxhsKb1HQPNLA=";
   };
 
   nativeBuildInputs = [
@@ -59,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     gsl
     exiv2
     gnuplot
+    gtksourceview4
     opencv
     fftwFloat
     librtprocess
@@ -67,30 +74,27 @@ stdenv.mkDerivation (finalAttrs: {
     libraw
     libtiff
     libpng
+    libgit2
     libjpeg
+    libjxl
     libheif
+    libxisf
     ffms
     ffmpeg
     json-glib
     curl
+    yyjson
   ];
 
-  # Necessary because project uses default build dir for flatpaks/snaps
-  dontUseMesonConfigure = true;
-  dontUseCmakeConfigure = true;
-
-  # Meson fails to find libcurl unless the option is specifically enabled
-  configureScript = ''
-    ${meson}/bin/meson setup -Denable-libcurl=yes --buildtype release nixbld .
-  '';
+  propagatedBuildInputs = [ python3 ];
 
-  postConfigure = ''
-    cd nixbld
-  '';
+  # Necessary because project uses default build dir for flatpaks/snaps
+  mesonBuildDir = "nixbld";
 
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
+
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
@@ -107,5 +111,6 @@ stdenv.mkDerivation (finalAttrs: {
       returntoreality
     ];
     platforms = lib.platforms.linux;
+    mainProgram = "siril";
   };
 })
