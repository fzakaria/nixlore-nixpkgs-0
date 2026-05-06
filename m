From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Revert "xacro: no tests before #517456"
Date: Wed, 06 May 2026 22:03:42 +0000
Message-ID: <517456.patch.111132a3f67c@nixpkgs.nixlore.dev>
In-Reply-To: <517456@nixpkgs.nixlore.dev>
References: <517456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517456/commits/111132a3f67c61cb63364edcc262a4b38366509a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit bc00f47c44f4cfe7bab2f260d17662da9a5e8247.
---
 pkgs/by-name/xa/xacro/package.nix | 64 ++++++++++++++++++++++++++++++-
 1 file changed, 62 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xa/xacro/package.nix b/pkgs/by-name/xa/xacro/package.nix
index 2c603d7ac3ca..d6cc3cdf2960 100644
--- a/pkgs/by-name/xa/xacro/package.nix
+++ b/pkgs/by-name/xa/xacro/package.nix
@@ -3,12 +3,29 @@
   fetchFromGitHub,
 
   python3Packages,
+
+  ament-cmake,
+  ament-cmake-export-definitions,
+  ament-cmake-export-include-directories,
+  ament-cmake-export-libraries,
+  ament-cmake-export-link-flags,
+  ament-cmake-export-targets,
+  ament-cmake-gen-version-h,
+  ament-cmake-include-directories,
+  ament-cmake-libraries,
+  ament-cmake-pytest,
+  ament-cmake-python,
+  ament-cmake-target-dependencies,
+  ament-cmake-test,
+  ament-cmake-version,
+  ament-lint-auto,
+  cmake,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "xacro";
   version = "2.1.1";
-  pyproject = true;
+  pyproject = false; # build with CMake to get tests
 
   src = fetchFromGitHub {
     owner = "ros";
@@ -17,15 +34,58 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-xYFwVM5qpy2/cYKtcf/v5sSlL2e/taIC4IQ48ZiRxiw=";
   };
 
+  postPatch = ''
+    patchShebangs test/test-cmake.sh
+  '';
+
   build-system = [
+    cmake
     python3Packages.setuptools
-    python3Packages.setuptools-scm
+  ];
+
+  buildInputs = [
+    ament-cmake
+    ament-cmake-export-definitions
+    ament-cmake-export-include-directories
+    ament-cmake-export-libraries
+    ament-cmake-export-link-flags
+    ament-cmake-export-targets
+    ament-cmake-gen-version-h
+    ament-cmake-include-directories
+    ament-cmake-libraries
+    ament-cmake-python
+    ament-cmake-target-dependencies
+    ament-cmake-test
+    ament-cmake-version
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytest
+  ];
+
+  checkInputs = [
+    python3Packages.ament-index-python
+    ament-lint-auto
+    ament-cmake-pytest
   ];
 
   dependencies = [
+    python3Packages.ament-package
+    python3Packages.catkin-pkg
     python3Packages.pyyaml
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doInstallCheck)
+  ];
+
+  preInstallCheck = ''
+    export PATH=$out/bin:$PATH
+    export PYTHONPATH=$out/${python3Packages.python.sitePackages}:$PYTHONPATH
+  '';
+
+  installCheckTarget = "test";
+
   pythonImportsCheck = [ "xacro" ];
 
   meta = {
