From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.amazon-ion: 0.13.0 -> 0.14.6
Date: Sat, 29 Aug 2026 23:08:06 +0000
Message-ID: <557844.patch.3c9830c3f87e@nixpkgs.nixlore.dev>
In-Reply-To: <557844@nixpkgs.nixlore.dev>
References: <557844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557844/commits/3c9830c3f87e35e03fc12962e8c7e4aa2c7c1c24
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release note: https://github.com/amazon-ion/ion-python/releases/tag/v0.14.0
Release note: https://github.com/amazon-ion/ion-python/releases/tag/v0.14.1
Release note: https://github.com/amazon-ion/ion-python/releases/tag/v0.14.2
Release note: https://github.com/amazon-ion/ion-python/releases/tag/v0.14.3
Release note: https://github.com/amazon-ion/ion-python/releases/tag/v0.14.4
Release note: https://github.com/amazon-ion/ion-python/releases/tag/v0.14.5
Release note: https://github.com/amazon-ion/ion-python/releases/tag/v0.14.6
---
 .../python-modules/amazon-ion/default.nix     | 67 ++++---------------
 pkgs/top-level/python-packages.nix            |  2 +-
 2 files changed, 13 insertions(+), 56 deletions(-)

diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
index 596108794f5f..643e06e4e2f9 100644
--- a/pkgs/development/python-modules/amazon-ion/default.nix
+++ b/pkgs/development/python-modules/amazon-ion/default.nix
@@ -4,19 +4,15 @@
   cbor2,
   docopt,
   fetchFromGitHub,
-  fetchpatch2,
   jsonconversion,
+  py-build-cmake,
   pytestCheckHook,
-  pytest_7,
-  setuptools,
-  six,
   tabulate,
-  cmake,
 }:
 
 buildPythonPackage rec {
   pname = "amazon-ion";
-  version = "0.13.0";
+  version = "0.14.6";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -27,87 +23,48 @@ buildPythonPackage rec {
     fetchSubmodules = true;
     leaveDotGit = true; # During ion-c submodule build git history/hash used to infer version
     postFetch = ''
-      # Generated file should match output of command in ion-c/cmake/VersionHeader.cmake
+      # Generated file should match output of command in src/ion-c/cmake/VersionHeader.cmake
       # Run Git before creating any files to avoid triggering false dirty suffix.
-      (cd "$out/ion-c" && v="$(git describe --long --tags --dirty --match "v*")" && echo -n "$v" > .nixpkgs-patching-IONC_FULL_VERSION.txt)
+      (cd "$out/src/ion-c" && v="$(git describe --long --tags --dirty --match "v*")" && echo -n "$v" > .nixpkgs-patching-IONC_FULL_VERSION.txt)
 
       # Based on https://github.com/NixOS/nixpkgs/blob/183125f9/pkgs/build-support/fetchgit/nix-prefetch-git#L358
       find "$out" -name .git -exec rm -rf '{}' '+'
     '';
-    hash = "sha256-VBbxGXPAwS3jwEsm64yEKqJKVKGvPStboLjHoRcoonE=";
+    hash = "sha256-W4QhRhQEHUlRAS8kYe/GxHawyj5tj6v3BHb9mEdMYL8=";
   };
 
-  patches = [
-    # backport changes that adapt code to more strict compilers
-    (fetchpatch2 {
-      name = "46aebb0-Address-incompatible-pointer-errors.patch";
-      url = "https://github.com/amazon-ion/ion-c/commit/46aebb0b650a4cf61425ef1a8e78e2443023e853.patch?full_index=1";
-      hash = "sha256-5qzSbZV9Oe5soJzkyCtVtWejedLEjAz7yuVotATPmbs=";
-      stripLen = 1;
-      extraPrefix = "ion-c/";
-    })
-  ];
-
   postPatch = ''
-    substituteInPlace setup.py \
-      --replace "'pytest-runner'," ""
-
-    # Ion C building is in _download_ion_c() which will try to remove sources and re-download
-    substituteInPlace install.py \
-      --replace-fail "isdir(_CURRENT_ION_C_DIR)" "False"
-    substituteInPlace install.py \
-      --replace-fail "check_call(['git'" "check_call(['true'"
-
     # Ion-C infers version based on Git. But there are issues with making .git folders deterministic.
     # See https://github.com/NixOS/nixpkgs/issues/8567
     # Hence, we'll inject version ourselves
-    substituteInPlace ion-c/cmake/VersionHeader.cmake \
-      --replace-fail 'set(IONC_FULL_VERSION "''${CMAKE_PROJECT_VERSION}")' \
-                     "set(IONC_FULL_VERSION \"$(cat ion-c/.nixpkgs-patching-IONC_FULL_VERSION.txt)\")"
+    substituteInPlace src/ion-c/CMakeLists.txt \
+      --replace-fail 'set(IONC_FULL_VERSION "v''${CMAKE_PROJECT_VERSION}-0-g000000")' \
+                     "set(IONC_FULL_VERSION \"$(cat src/ion-c/.nixpkgs-patching-IONC_FULL_VERSION.txt)\")"
   '';
 
   build-system = [
-    setuptools
-  ];
-
-  dontUseCmakeConfigure = true; # CMake invoked by install.py
-
-  # Can't use cmakeFlags since we do not control invocation of cmake.
-  # But build-release.sh in ion-c is sensitive to this env variable.
-  env.CMAKE_FLAGS = "-DCMAKE_SKIP_BUILD_RPATH=ON";
-
-  nativeBuildInputs = [
-    cmake
+    py-build-cmake
   ];
 
   dependencies = [
     jsonconversion
-    six
   ];
 
   nativeCheckInputs = [
     cbor2
     docopt
-    (pytestCheckHook.override { pytest = pytest_7; })
+    pytestCheckHook
     tabulate
   ];
 
-  disabledTests = [
-    # ValueError: Exceeds the limit (4300) for integer string conversion
-    "test_roundtrips"
-    # benchmark multi-top-level cbor/json fixtures mismatch upstream
-    "multiple_top_level_object_cbor"
-    "multiple_top_level_object_json"
-  ];
-
   disabledTestPaths = [
     # Exclude benchmarks
-    "tests/test_benchmark_cli.py"
+    "tests/test_benchmark*.py"
   ];
 
   pythonImportsCheck = [
     "amazon.ion"
-    "amazon.ion.ionc" # C extension module for speedup
+    "amazon._ioncmodule" # C extension module for speedup
   ];
 
   meta = {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b87064661c59..978957fbcd85 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1049,7 +1049,7 @@ self: super: with self; {
 
   amarna = callPackage ../development/python-modules/amarna { };
 
-  amazon-ion = callPackage ../development/python-modules/amazon-ion { inherit (pkgs) cmake; };
+  amazon-ion = callPackage ../development/python-modules/amazon-ion { };
 
   amberelectric = callPackage ../development/python-modules/amberelectric { };
 
