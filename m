From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_sumo:_1.28.0_=E2=86=92_1.29.0?=
Date: Sun, 06 Dec 2026 15:28:37 +0000
Message-ID: <598346.patch.61f4e5df32f4@nixpkgs.nixlore.dev>
In-Reply-To: <598346@nixpkgs.nixlore.dev>
References: <598346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598346/commits/61f4e5df32f4dcde8a1d247c49378cd4a6f31ee4
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sumo/package.nix | 59 ++++++++++++++++++++------------
 1 file changed, 37 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/su/sumo/package.nix b/pkgs/by-name/su/sumo/package.nix
index b4d6a01fb467..0d8480f87134 100644
--- a/pkgs/by-name/su/sumo/package.nix
+++ b/pkgs/by-name/su/sumo/package.nix
@@ -1,64 +1,79 @@
 {
   lib,
-  bzip2,
+  stdenv,
+  fetchFromGitHub,
   cmake,
+  gettext,
+  git,
+  swig,
+
+  # build dependencies
+  arrow-cpp,
+  bzip2,
+  curl,
   eigen,
-  fetchFromGitHub,
   ffmpeg,
   fox_1_6,
   gdal,
-  git,
+  geos,
   gl2ps,
   gpp,
   gtest,
   jdk,
   libGL,
   libGLU,
-  libx11,
   libjpeg,
   libpng,
   libtiff,
+  libx11,
   libxcrypt,
+  libxcursor,
+  libxext,
+  libxft,
+  libxfixes,
+  libxrandr,
+  libxrender,
   openscenegraph,
   proj,
+  protobuf,
   python3,
   python3Packages,
-  stdenv,
-  swig,
   xercesc,
-  libxrender,
-  libxrandr,
-  libxft,
-  libxfixes,
-  libxext,
-  libxcursor,
   zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sumo";
-  version = "1.28.0";
+  version = "1.29.0";
 
   src = fetchFromGitHub {
     owner = "eclipse-sumo";
     repo = "sumo";
     tag = "v${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-nAQpHe6N0Wl8XeYMqvTJV8f2m9Fjq6s7HxLgYmt57ns=";
+    hash = "sha256-+6jC9DtumjNpjGdauR4CVVKD4SdcAaI3Nc3sNXB5oAM=";
     fetchSubmodules = true;
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
+    fox_1_6 # for fox-config
+    gettext
     git
+    python3
     swig
   ];
 
   buildInputs = [
+    arrow-cpp
     bzip2
+    curl
     eigen
     ffmpeg
     fox_1_6
     gdal
+    geos
     gl2ps
     gpp
     gtest
@@ -68,20 +83,21 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg
     libpng
     libtiff
-    libxcrypt
-    openscenegraph
-    proj
-    python3Packages.setuptools
-    xercesc
-    zlib
-    python3
     libx11
+    libxcrypt
     libxcursor
     libxext
     libxfixes
     libxft
     libxrandr
     libxrender
+    openscenegraph
+    proj
+    protobuf
+    python3
+    python3Packages.setuptools
+    xercesc
+    zlib
   ];
 
   meta = {
@@ -95,7 +111,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/eclipse/sumo";
     license = lib.licenses.epl20;
-    maintainers = [ ];
     teams = [ lib.teams.geospatial ];
   };
 })
