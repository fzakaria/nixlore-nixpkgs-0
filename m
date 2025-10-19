From: "Artem Gorbatiuk" <wfrced@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siril: 1.2.6 -> 1.4.0-beta4 (#403409)
Date: Sun, 19 Oct 2025 11:56:25 +0000
Message-ID: <453513.patch.f45c432ec101@nixpkgs.nixlore.dev>
In-Reply-To: <453513@nixpkgs.nixlore.dev>
References: <453513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453513/commits/f45c432ec101de89d9abcf468b5b8cfb1abf1ae8
X-GitHub-Login: wfrced
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siril/package.nix | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/si/siril/package.nix b/pkgs/by-name/si/siril/package.nix
index afae29ab2724..0152a41edeb6 100644
--- a/pkgs/by-name/si/siril/package.nix
+++ b/pkgs/by-name/si/siril/package.nix
@@ -11,7 +11,7 @@
   gtk3,
   libconfig,
   gnuplot,
-  opencv,
+  opencv4,
   json-glib,
   fftwFloat,
   cfitsio,
@@ -30,17 +30,25 @@
   curl,
   versionCheckHook,
   nix-update-script,
+  gtksourceview4,
+  lcms2,
+  gettext,
+  desktop-file-utils,
+  appstream-glib,
+  yyjson,
+  libjxl,
+  libxisf,
+  libgit2,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "siril";
-  version = "1.2.6";
+  version = "1.4.0-beta4";
 
   src = fetchFromGitLab {
     owner = "free-astro";
     repo = "siril";
     tag = finalAttrs.version;
-    hash = "sha256-pSJp4Oj8x4pKuwPSaSyGbyGfpnanoWBxAdXtzGTP7uA=";
+    hash = "sha256-oWw8LmcFXQkbpZz1Vvo1MSCRjAa3WexHrKGsJWpZnIA=";
   };
 
   nativeBuildInputs = [
@@ -51,6 +59,9 @@ stdenv.mkDerivation (finalAttrs: {
     git
     criterion
     wrapGAppsHook3
+    gettext
+    desktop-file-utils
+    appstream-glib
   ];
 
   buildInputs = [
@@ -59,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     gsl
     exiv2
     gnuplot
-    opencv
+    opencv4
     fftwFloat
     librtprocess
     wcslib
@@ -73,6 +84,12 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg
     json-glib
     curl
+    gtksourceview4
+    lcms2
+    yyjson
+    libjxl
+    libxisf
+    libgit2
   ];
 
   # Necessary because project uses default build dir for flatpaks/snaps
@@ -81,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Meson fails to find libcurl unless the option is specifically enabled
   configureScript = ''
-    ${meson}/bin/meson setup -Denable-libcurl=yes --buildtype release nixbld .
+    ${meson}/bin/meson setup -Dlibcurl=true --buildtype release nixbld .
   '';
 
   postConfigure = ''
