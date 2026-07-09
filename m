From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.pyopengl: fetch from github, cleanup
Date: Thu, 09 Jul 2026 23:56:30 +0000
Message-ID: <540146.patch.a78507d8058f@nixpkgs.nixlore.dev>
In-Reply-To: <540146@nixpkgs.nixlore.dev>
References: <540146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540146/commits/a78507d8058f0503f44c652ae780b55800becf1d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyopengl/default.nix       | 52 ++++++++-----------
 1 file changed, 23 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/pyopengl/default.nix b/pkgs/development/python-modules/pyopengl/default.nix
index bd2d9a6ffa06..45c51b847d29 100644
--- a/pkgs/development/python-modules/pyopengl/default.nix
+++ b/pkgs/development/python-modules/pyopengl/default.nix
@@ -1,13 +1,12 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
+  fetchFromGitHub,
+  mesa,
+  pkgs,
   replaceVars,
-  fetchPypi,
   setuptools,
-  pkgs,
-  pillow,
-  mesa,
+  stdenv,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -15,23 +14,13 @@ buildPythonPackage (finalAttrs: {
   version = "3.1.10";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-xKAtaGa1TrEZyOmz+wT6g1qVq4At2WYHq0zbABLfgzU=";
+  src = fetchFromGitHub {
+    owner = "mcfletch";
+    repo = "pyopengl";
+    tag = finalAttrs.version;
+    hash = "sha256-U/7J3EoxKHp/dR2LAzTiwR5wcjZbUBuT5Dt3c76xxj4=";
   };
 
-  build-system = [ setuptools ];
-
-  dependencies = [ pillow ];
-
-  passthru.runtimeLibs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    "/run/opengl-driver/lib"
-    pkgs.libglvnd
-    pkgs.libGLU
-    pkgs.libglut
-    pkgs.gle
-  ];
-
   patches = lib.optionals (finalAttrs.passthru.runtimeLibs != [ ]) [
     # patch OpenGL.platform.ctypesloader::_loadLibraryPosix with extra search paths
     (replaceVars ./ld-preload-gl.patch {
@@ -39,11 +28,11 @@ buildPythonPackage (finalAttrs: {
     })
   ];
 
-  # Need to fix test runner
-  # Tests have many dependencies
-  # Extension types could not be found.
-  # Should run test suite from $out/${python.sitePackages}
-  doCheck = false; # does not affect pythonImportsCheck
+  build-system = [ setuptools ];
+
+  # mosts tests fail in the nix sandbox with:
+  #  GLX is not supported
+  doCheck = false;
 
   # PyOpenGL looks for libraries during import, making this a somewhat decent test of our patching
   # (these are impure deps on darwin)
@@ -61,14 +50,19 @@ buildPythonPackage (finalAttrs: {
     "OpenGL.GLX"
   ];
 
+  passthru.runtimeLibs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    "/run/opengl-driver/lib"
+    pkgs.libglvnd
+    pkgs.libGLU
+    pkgs.libglut
+    pkgs.gle
+  ];
+
   meta = {
     homepage = "https://mcfletch.github.io/pyopengl/";
     description = "PyOpenGL, the Python OpenGL bindings";
     longDescription = ''
-      PyOpenGL is the cross platform Python binding to OpenGL and
-      related APIs.  The binding is created using the standard (in
-      Python 2.5) ctypes library, and is provided under an extremely
-      liberal BSD-style Open-Source license.
+      PyOpenGL is the cross platform Python binding to OpenGL and related APIs.
     '';
     license = lib.licenses.bsd3;
     inherit (mesa.meta) platforms;
