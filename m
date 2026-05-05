From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xacro: no tests before #517456
Date: Tue, 05 May 2026 20:26:41 +0000
Message-ID: <517018.patch.bc00f47c44f4@nixpkgs.nixlore.dev>
In-Reply-To: <517018@nixpkgs.nixlore.dev>
References: <517018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517018/commits/bc00f47c44f4cfe7bab2f260d17662da9a5e8247
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xacro/package.nix | 64 +------------------------------
 1 file changed, 2 insertions(+), 62 deletions(-)

diff --git a/pkgs/by-name/xa/xacro/package.nix b/pkgs/by-name/xa/xacro/package.nix
index 0db43f7b0aed..e29be57edbc5 100644
--- a/pkgs/by-name/xa/xacro/package.nix
+++ b/pkgs/by-name/xa/xacro/package.nix
@@ -3,29 +3,12 @@
   fetchFromGitHub,
 
   python3Packages,
-
-  ament-cmake,
-  ament-cmake-export-definitions,
-  ament-cmake-export-include-directories,
-  ament-cmake-export-libraries,
-  ament-cmake-export-link-flags,
-  ament-cmake-export-targets,
-  ament-cmake-gen-version-h,
-  ament-cmake-include-directories,
-  ament-cmake-libraries,
-  ament-cmake-pytest,
-  ament-cmake-python,
-  ament-cmake-target-dependencies,
-  ament-cmake-test,
-  ament-cmake-version,
-  ament-lint-auto,
-  cmake,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "xacro";
   version = "2.1.1";
-  pyproject = false; # build with CMake to get tests
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ros";
@@ -34,58 +17,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-xYFwVM5qpy2/cYKtcf/v5sSlL2e/taIC4IQ48ZiRxiw=";
   };
 
-  postPatch = ''
-    patchShebangs test/test-cmake.sh
-  '';
-
   build-system = [
-    cmake
     python3Packages.setuptools
-  ];
-
-  buildInputs = [
-    ament-cmake
-    ament-cmake-export-definitions
-    ament-cmake-export-include-directories
-    ament-cmake-export-libraries
-    ament-cmake-export-link-flags
-    ament-cmake-export-targets
-    ament-cmake-gen-version-h
-    ament-cmake-include-directories
-    ament-cmake-libraries
-    ament-cmake-python
-    ament-cmake-target-dependencies
-    ament-cmake-test
-    ament-cmake-version
-  ];
-
-  nativeCheckInputs = [
-    python3Packages.pytest
-  ];
-
-  checkInputs = [
-    python3Packages.ament-index-python
-    ament-lint-auto
-    ament-cmake-pytest
+    python3Packages.setuptools-scm
   ];
 
   dependencies = [
-    python3Packages.ament-package
-    python3Packages.catkin-pkg
     python3Packages.pyyaml
   ];
 
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doInstallCheck)
-  ];
-
-  preInstallCheck = ''
-    export PATH=$out/bin:$PATH
-    export PYTHONPATH=$out/${python3Packages.python.sitePackages}:$PYTHONPATH
-  '';
-
-  installCheckTarget = "test";
-
   pythonImportsCheck = [ "xacro" ];
 
   strictDeps = true;
