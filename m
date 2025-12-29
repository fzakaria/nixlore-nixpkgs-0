From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pfstools: use imagemagick; fix build
Date: Mon, 29 Dec 2025 18:34:00 +0000
Message-ID: <475117.patch.e1f662834456@nixpkgs.nixlore.dev>
In-Reply-To: <475117@nixpkgs.nixlore.dev>
References: <475117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475117/commits/e1f6628344564ccabea985724cea2051b3a9448d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/pfstools/default.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/graphics/pfstools/default.nix b/pkgs/tools/graphics/pfstools/default.nix
index 50d491759a86..11e293825c20 100644
--- a/pkgs/tools/graphics/pfstools/default.nix
+++ b/pkgs/tools/graphics/pfstools/default.nix
@@ -7,7 +7,7 @@
   pkg-config,
   openexr,
   zlib,
-  imagemagick6,
+  imagemagick,
   libGLU,
   libGL,
   libglut,
@@ -20,6 +20,7 @@
   netpbm,
   enableUnfree ? false,
   opencv,
+  ilmbase,
 }:
 
 mkDerivation rec {
@@ -37,7 +38,10 @@ mkDerivation rec {
     "man"
   ];
 
-  cmakeFlags = [ "-DWITH_MATLAB=false" ];
+  cmakeFlags = [
+    "-DWITH_MATLAB=false"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
 
   preConfigure = ''
     sed -e 's|#include( ''${PROJECT_SRC_DIR}/cmake/FindNETPBM.cmake )|include( ''${PROJECT_SOURCE_DIR}/cmake/FindNETPBM.cmake )|' -i CMakeLists.txt
@@ -54,17 +58,19 @@ mkDerivation rec {
     cmake
     pkg-config
   ];
+
   buildInputs = [
-    openexr
-    zlib
-    imagemagick6
-    fftwFloat
     fftw
+    fftwFloat
     gsl
+    ilmbase
+    imagemagick
     libexif
+    netpbm
+    openexr
     perl
     qtbase
-    netpbm
+    zlib
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libGLU
