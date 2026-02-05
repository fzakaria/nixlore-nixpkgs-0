From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3Packages.pyvex: 9.2.154 -> 9.2.197
Date: Thu, 05 Feb 2026 16:45:04 +0000
Message-ID: <487341.patch.5fc029a95d6d@nixpkgs.nixlore.dev>
In-Reply-To: <487341@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341/commits/5fc029a95d6db9a141a6320fdec3217ab0b82876
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyvex/default.nix          | 40 +++++++++++++------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pyvex/default.nix b/pkgs/development/python-modules/pyvex/default.nix
index 6593f4c8cafa..a0bb0d55d5f5 100644
--- a/pkgs/development/python-modules/pyvex/default.nix
+++ b/pkgs/development/python-modules/pyvex/default.nix
@@ -5,22 +5,32 @@
   buildPythonPackage,
   buildPackages,
   cffi,
-  fetchPypi,
+  fetchFromGitHub,
   pycparser,
   setuptools,
+  scikit-build-core,
+  cmake,
+  ninja,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyvex";
-  version = "9.2.154";
+  version = "9.2.197";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-a3ei2w66v18QKAofpPvDUoM42zHRHPrNQic+FE+rLKY=";
+  src = fetchFromGitHub {
+    owner = "angr";
+    repo = "pyvex";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FRt+tCQLK2GFIwgCvUoRmxPGBryceJ+62tSK9WLMKQk=";
+    fetchSubmodules = true;
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    scikit-build-core
+  ];
 
   dependencies = [
     bitstring
@@ -30,7 +40,13 @@ buildPythonPackage (finalAttrs: {
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
-  nativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [
+    cffi
+    cmake
+    ninja
+  ];
+
+  dontUseCmakeConfigure = true;
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace vex/Makefile-gcc \
@@ -44,16 +60,14 @@ buildPythonPackage (finalAttrs: {
 
   preBuild = ''
     export CC=${stdenv.cc.targetPrefix}cc
-    substituteInPlace pyvex_c/Makefile \
-      --replace-fail 'AR=ar' 'AR=${stdenv.cc.targetPrefix}ar'
   '';
 
-  # No tests are available on PyPI, GitHub release has tests
-  # Switch to GitHub release after all angr parts are present
-  doCheck = false;
-
   pythonImportsCheck = [ "pyvex" ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
   meta = {
     description = "Python interface to libVEX and VEX IR";
     homepage = "https://github.com/angr/pyvex";
