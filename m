From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pivy: switch format to other
Date: Tue, 30 Sep 2025 03:55:04 +0000
Message-ID: <447375.patch.b4999b227442@nixpkgs.nixlore.dev>
In-Reply-To: <447375@nixpkgs.nixlore.dev>
References: <447375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447375/commits/b4999b2274425c73c20e763b719b53013498ae79
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pivy/default.nix           | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pivy/default.nix b/pkgs/development/python-modules/pivy/default.nix
index ef81f8d92b13..a817681896aa 100644
--- a/pkgs/development/python-modules/pivy/default.nix
+++ b/pkgs/development/python-modules/pivy/default.nix
@@ -2,7 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  python,
+  pythonRecompileBytecodeHook,
   swig,
   cmake,
   coin3d,
@@ -13,7 +14,7 @@
 buildPythonPackage rec {
   pname = "pivy";
   version = "0.6.10";
-  pyproject = true;
+  format = "other";
 
   src = fetchFromGitHub {
     owner = "coin3d";
@@ -22,20 +23,10 @@ buildPythonPackage rec {
     hash = "sha256-DRA4NTAHg2iB/D1CU9pJEpsZwX9GW3X5gpxbIwP54Ko=";
   };
 
-  # https://github.com/coin3d/pivy/pull/138
-  # FindThreads only works if either C or CXX language is enabled
-  postPatch = ''
-    substituteInPlace distutils_cmake/CMakeLists.txt \
-      --replace-fail 'project(pivy_cmake_setup NONE)' 'project(pivy_cmake_setup CXX)'
-  '';
-
-  build-system = [ setuptools ];
-
-  dontUseCmakeConfigure = true;
-
   nativeBuildInputs = [
     swig
     cmake
+    pythonRecompileBytecodeHook
   ];
 
   buildInputs = [
@@ -44,6 +35,11 @@ buildPythonPackage rec {
     libGLU # dummy buildInput that provides missing header <GL/glu.h>
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "PIVY_USE_QT6" true)
+    (lib.cmakeFeature "PIVY_Python_SITEARCH" "${placeholder "out"}/${python.sitePackages}")
+  ];
+
   dontWrapQtApps = true;
 
   pythonImportsCheck = [ "pivy" ];
