From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.pyvex: 9.2.154 -> 10.0.3
Date: Mon, 12 Oct 2026 09:56:26 +0000
Message-ID: <573135.patch.31678d4b9bc6@nixpkgs.nixlore.dev>
In-Reply-To: <573135@nixpkgs.nixlore.dev>
References: <573135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573135/commits/31678d4b9bc60907a6cc0e18d9aaf4befd801fc2
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyvex/default.nix          | 59 ++++++++++---------
 1 file changed, 30 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/pyvex/default.nix b/pkgs/development/python-modules/pyvex/default.nix
index 6593f4c8cafa..c71c041090bf 100644
--- a/pkgs/development/python-modules/pyvex/default.nix
+++ b/pkgs/development/python-modules/pyvex/default.nix
@@ -1,56 +1,57 @@
 {
   lib,
   stdenv,
-  bitstring,
   buildPythonPackage,
-  buildPackages,
+  fetchFromGitHub,
+  pytestCheckHook,
+  bitstring,
   cffi,
-  fetchPypi,
-  pycparser,
-  setuptools,
+  cmake,
+  ninja,
+  scikit-build-core,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyvex";
-  version = "9.2.154";
+  version = "10.0.3";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-a3ei2w66v18QKAofpPvDUoM42zHRHPrNQic+FE+rLKY=";
+  src = fetchFromGitHub {
+    owner = "angr";
+    repo = "pyvex";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-87UoNnucymq1XYlpHImF4LB3ExQP7kiabaPtIeHXfXc=";
+    fetchSubmodules = true;
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    scikit-build-core
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    cffi
+  ];
 
   dependencies = [
     bitstring
     cffi
-    pycparser
   ];
 
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  # scikit-build-core owns the CMake configure/build lifecycle for the wheel.
+  dontUseCmakeConfigure = true;
 
-  nativeBuildInputs = [ cffi ];
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"scikit-build-core ~= 0.12.2"' '"scikit-build-core"'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace vex/Makefile-gcc \
       --replace-fail '/usr/bin/ar' 'ar'
   '';
 
-  setupPyBuildFlags = lib.optionals stdenv.hostPlatform.isLinux [
-    "--plat-name"
-    "linux"
-  ];
-
-  preBuild = ''
-    export CC=${stdenv.cc.targetPrefix}cc
-    substituteInPlace pyvex_c/Makefile \
-      --replace-fail 'AR=ar' 'AR=${stdenv.cc.targetPrefix}ar'
-  '';
-
-  # No tests are available on PyPI, GitHub release has tests
-  # Switch to GitHub release after all angr parts are present
-  doCheck = false;
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "pyvex" ];
 
