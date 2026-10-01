From: "Mike Purvis" <mike.purvis@simberobotics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtk: split dev output
Date: Thu, 01 Oct 2026 03:19:56 +0000
Message-ID: <568868.patch.c5ba6e51b2ab@nixpkgs.nixlore.dev>
In-Reply-To: <568868@nixpkgs.nixlore.dev>
References: <568868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568868/commits/c5ba6e51b2ab7016cdf21ab7ead72789df0e3f40
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/libraries/vtk/generic.nix | 24 +++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 6266a60126d1..aee5b6fc7634 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -144,6 +144,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = sourceSha256;
   };
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config # required for finding MySQl
@@ -305,13 +310,26 @@ stdenv.mkDerivation (finalAttrs: {
 
   pythonImportsCheck = [ "vtk" ];
 
+  # Absolute install path doesn't work for VTK's CMake files, so split it after.
+  # Now vtk-prefix.cmake resolves to dev output (other CMake, includes), and the
+  # fixups below repoint the library references to absolute paths.
+  postInstall = ''
+    moveToOutput lib/vtk "$dev"
+  '';
+
   dontWrapQtApps = true;
 
   postFixup =
-    # Remove thirdparty find module that have been provided in nixpkgs.
+    # Remove thirdparty find modules from VTK in favor of the nixpkgs-supplied ones.
+    ''
+      rm -rf $dev/lib/cmake/vtk/patches
+      rm $dev/lib/cmake/vtk/Find{EXPAT,Freetype,utf8cpp,LibXml2,FontConfig,TBB}.cmake
     ''
-      rm -rf $out/lib/cmake/vtk/patches
-      rm $out/lib/cmake/vtk/Find{EXPAT,Freetype,utf8cpp,LibXml2,FontConfig,TBB}.cmake
+    # Libraries are in out, no longer relative to the CMake module prefix.
+    + ''
+      substituteInPlace $dev/lib/cmake/vtk/*-targets-*.cmake \
+        --replace-fail "\''${_IMPORT_PREFIX}/lib/" "$out/lib/" \
+        --replace-fail "\''${_IMPORT_PREFIX}/bin/" "$out/bin/"
     ''
     # libvtkglad.so will find and load libGL.so at runtime.
     + lib.optionalString stdenv.hostPlatform.isLinux ''
