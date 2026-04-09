From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flightgear: darwin support
Date: Thu, 09 Apr 2026 09:45:34 +0000
Message-ID: <508268.patch.d51714f72b47@nixpkgs.nixlore.dev>
In-Reply-To: <508268@nixpkgs.nixlore.dev>
References: <508268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508268/commits/d51714f72b47c3fa097ec0efaa223556538a3441
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flightgear/openscenegraph-flightgear.nix  |  5 +-
 pkgs/by-name/fl/flightgear/package.nix        | 47 +++++++++++++------
 2 files changed, 36 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix b/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix
index 858d1f0907d7..7cbbb965b2de 100644
--- a/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix
+++ b/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix
@@ -78,7 +78,10 @@ stdenv.mkDerivation {
     })
   ];
 
-  cmakeFlags = [ "-DBUILD_OSG_APPLICATIONS=OFF" ];
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_OSG_APPLICATIONS" false)
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin (lib.cmakeFeature "OSG_WINDOWING_SYSTEM" "Cocoa");
 
   meta = {
     description = "3D graphics toolkit";
diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index 8ab1960ae548..514705cf3d3a 100644
--- a/pkgs/by-name/fl/flightgear/package.nix
+++ b/pkgs/by-name/fl/flightgear/package.nix
@@ -20,6 +20,7 @@
   libxmu,
   libxt,
   simgear,
+  xz,
   zlib,
   boost,
   cmake,
@@ -72,28 +73,14 @@ stdenv.mkDerivation rec {
     qt5.wrapQtAppsHook
   ];
   buildInputs = [
-    libglut
     freealut
-    libGLU
-    libGL
-    libice
     libjpeg
     openal
-    openscenegraph
     plib
-    libsm
-    libunwind
-    libx11
-    xorgproto
-    libxext
-    libxi
-    libxmu
-    libxt
     (simgear.override { openscenegraph = openscenegraph; })
     zlib
     boost
     libpng
-    udev
     fltk_1_3
     apr
     qt5.qtbase
@@ -101,13 +88,43 @@ stdenv.mkDerivation rec {
     glew
     qt5.qtdeclarative
     curl
+    openscenegraph
+    xz
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    libglut
+    libGLU
+    libGL
+    libice
+    libsm
+    libunwind
+    libx11
+    xorgproto
+    libxext
+    libxi
+    libxmu
+    libxt
+    udev
   ];
 
+  cmakeFlags = lib.optional stdenv.hostPlatform.isDarwin (
+    lib.cmakeFeature "CMAKE_OSX_DEPLOYMENT_TARGET" "11.0"
+  );
+
   qtWrapperArgs = [ "--set FG_ROOT ${data}/share/FlightGear" ];
 
   postInstall = ''
     # Remove redundant AppImage artifacts
     rm -rf "$out/appdir"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # The bundle copies OSG dylib dangling symlinks
+    rm -rf "$out/FlightGear.app/Contents/Frameworks"
+    # Place app bundle where macOS expects it
+    mkdir -p "$out/Applications"
+    mv "$out/FlightGear.app" "$out/Applications/"
+    # Provide fgfs in bin/ for CLI use, pointing into the bundle
+    ln -s "$out/Applications/FlightGear.app/Contents/MacOS/FlightGear" "$out/bin/fgfs"
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -118,7 +135,7 @@ stdenv.mkDerivation rec {
       raskin
       kirillrdy
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     hydraPlatforms = [ ]; # disabled from hydra because it's so big
     license = lib.licenses.gpl2Plus;
     mainProgram = "fgfs";
