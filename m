From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.{astropy-extension-helpers,extension-helpers}: combine at 1.4.0
Date: Sat, 11 Oct 2025 19:07:08 +0000
Message-ID: <451089.patch.777bff68be6c@nixpkgs.nixlore.dev>
In-Reply-To: <451089@nixpkgs.nixlore.dev>
References: <451089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451089/commits/777bff68be6cb3c0f8878b6e172cd5f8da61d9ca
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

astropy-extension-helpers was at 1.1.0.

extension-helpers was at 1.4.0.

They are both the same package; they were just packaged twice.
---
 .../astropy-extension-helpers/default.nix     | 68 -------------------
 .../astropy-healpix/default.nix               |  4 +-
 .../extension-helpers/default.nix             | 12 ++--
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 5 files changed, 9 insertions(+), 78 deletions(-)
 delete mode 100644 pkgs/development/python-modules/astropy-extension-helpers/default.nix

diff --git a/pkgs/development/python-modules/astropy-extension-helpers/default.nix b/pkgs/development/python-modules/astropy-extension-helpers/default.nix
deleted file mode 100644
index 6cebb395c8c2..000000000000
--- a/pkgs/development/python-modules/astropy-extension-helpers/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  fetchpatch,
-  findutils,
-  pytestCheckHook,
-  pythonOlder,
-  pip,
-  setuptools,
-  setuptools-scm,
-  tomli,
-  wheel,
-}:
-
-buildPythonPackage rec {
-  pname = "extension-helpers";
-  version = "1.1.0";
-  pyproject = true;
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-SUYMeKP40fjOwXRHn16FrURZSMzEFgM8WqPm3fLFAik=";
-  };
-
-  patches = [
-    # Not needed to allow this package to build, but meant for it's dependent
-    # packages, like astropy. See explanation at:
-    # https://github.com/astropy/extension-helpers/pull/59
-    (fetchpatch {
-      url = "https://github.com/astropy/extension-helpers/commit/796f3e7831298df2d26b6d994b13fd57061a56d1.patch";
-      hash = "sha256-NnqK9HQq1hQ66RUJf9gTCuLyA0BVqVtL292mSXJ9860=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    setuptools
-    setuptools-scm
-    wheel
-  ];
-
-  propagatedBuildInputs = [ tomli ];
-
-  nativeCheckInputs = [
-    findutils
-    pip
-    pytestCheckHook
-  ];
-
-  # avoid import mismatch errors, as conftest.py is copied to build dir
-  enabledTestPaths = [ "extension_helpers" ];
-
-  disabledTests = [
-    # https://github.com/astropy/extension-helpers/issues/43
-    "test_write_if_different"
-  ];
-
-  pythonImportsCheck = [ "extension_helpers" ];
-
-  meta = with lib; {
-    description = "Utilities for building and installing packages in the Astropy ecosystem";
-    homepage = "https://github.com/astropy/extension-helpers";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ rmcgibbo ];
-  };
-}
diff --git a/pkgs/development/python-modules/astropy-healpix/default.nix b/pkgs/development/python-modules/astropy-healpix/default.nix
index 236050ea25c3..d6fed0f21447 100644
--- a/pkgs/development/python-modules/astropy-healpix/default.nix
+++ b/pkgs/development/python-modules/astropy-healpix/default.nix
@@ -5,7 +5,7 @@
   fetchPypi,
   numpy,
   astropy,
-  astropy-extension-helpers,
+  extension-helpers,
   setuptools,
   setuptools-scm,
   pytestCheckHook,
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    astropy-extension-helpers
+    extension-helpers
     numpy
     setuptools
     setuptools-scm
diff --git a/pkgs/development/python-modules/extension-helpers/default.nix b/pkgs/development/python-modules/extension-helpers/default.nix
index 6908f66127ef..ba036029682a 100644
--- a/pkgs/development/python-modules/extension-helpers/default.nix
+++ b/pkgs/development/python-modules/extension-helpers/default.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   build,
   cython,
+  findutils,
+  pip,
   pytestCheckHook,
   pythonOlder,
   setuptools-scm,
@@ -17,8 +19,6 @@ buildPythonPackage rec {
   version = "1.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "astropy";
     repo = "extension-helpers";
@@ -36,6 +36,8 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     build
     cython
+    findutils
+    pip
     pytestCheckHook
     wheel
   ];
@@ -45,10 +47,8 @@ buildPythonPackage rec {
   enabledTestPaths = [ "extension_helpers/tests" ];
 
   disabledTests = [
-    # Test require network access
-    "test_only_pyproject"
-    # ModuleNotFoundError
-    "test_no_setup_py"
+    # https://github.com/astropy/extension-helpers/issues/43
+    "test_write_if_different"
   ];
 
   meta = with lib; {
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 0521f9bc947b..a1b9434ef09d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -87,6 +87,7 @@ mapAliases {
   argon2_cffi = argon2-cffi; # added 2022-05-09
   arnparse = throw "arnparse has been removed because the upstream repository was archived in 2023"; # Added 2024-10-04
   APScheduler = apscheduler; # added 2023-02-19
+  astropy-extension-helpers = extension-helpers; # Added 2025-10-15
   async_generator = async-generator; # added 2023-08-08
   async_stagger = async-stagger; # added 2023-08-08
   asyncio-mqtt = throw "asyncio-mqtt has been replaced by aiomqtt, which is not API compatible."; # added 2024-07-07
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f5db002b880..f851762b2e0e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1001,8 +1001,6 @@ self: super: with self; {
 
   astropy = callPackage ../development/python-modules/astropy { };
 
-  astropy-extension-helpers = callPackage ../development/python-modules/astropy-extension-helpers { };
-
   astropy-healpix = callPackage ../development/python-modules/astropy-healpix { };
 
   astropy-helpers = callPackage ../development/python-modules/astropy-helpers { };
