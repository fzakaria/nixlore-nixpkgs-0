From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] dartsim: 6.15.0 -> 6.20.3
Date: Sat, 05 Dec 2026 12:55:21 +0000
Message-ID: <597916.patch.fa9578b56723@nixpkgs.nixlore.dev>
In-Reply-To: <597916@nixpkgs.nixlore.dev>
References: <597916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597916/commits/fa9578b5672382b7b9b068bd723c15fa8225219c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dartsim/dart/compare/v6.15.0...v6.20.3

Changelog: https://github.com/dartsim/dart/blob/v6.20.3/CHANGELOG.md
(cherry picked from commit 1ccc34d2476a8ffe5cf919e9de048f390d11248b)
---
 .../da/dartsim/disable-failing-tests.patch    | 78 -------------------
 pkgs/by-name/da/dartsim/package.nix           | 58 +++++---------
 2 files changed, 18 insertions(+), 118 deletions(-)
 delete mode 100644 pkgs/by-name/da/dartsim/disable-failing-tests.patch

diff --git a/pkgs/by-name/da/dartsim/disable-failing-tests.patch b/pkgs/by-name/da/dartsim/disable-failing-tests.patch
deleted file mode 100644
index d808dc837246..000000000000
--- a/pkgs/by-name/da/dartsim/disable-failing-tests.patch
+++ /dev/null
@@ -1,78 +0,0 @@
-diff --git a/tests/integration/CMakeLists.txt b/tests/integration/CMakeLists.txt
-index 623102952bfa..c193d6e405fa 100644
---- a/tests/integration/CMakeLists.txt
-+++ b/tests/integration/CMakeLists.txt
-@@ -74,11 +74,6 @@ if(TARGET dart-utils)
- endif()
- 
- if(TARGET dart-utils-urdf)
--  if(NOT MSVC)
--    dart_add_test("integration" test_DartLoader)
--    target_link_libraries(test_DartLoader dart-utils-urdf)
--  endif()
--
-   dart_add_library(SharedLibraryWamIkFast SharedLibraryWamIkFast.hpp SharedLibraryWamIkFast.cpp)
-   target_link_libraries(SharedLibraryWamIkFast PUBLIC dart)
-   target_compile_definitions(SharedLibraryWamIkFast PUBLIC IKFAST_NO_MAIN IKFAST_CLIBRARY)
-@@ -88,12 +83,6 @@ if(TARGET dart-utils-urdf)
-   target_link_libraries(GeneratedWamIkFast PUBLIC dart)
-   target_compile_definitions(GeneratedWamIkFast PUBLIC IKFAST_NO_MAIN IKFAST_CLIBRARY)
-   target_compile_options(GeneratedWamIkFast PRIVATE -w)
--
--  if(BUILD_SHARED_LIBS)
--    dart_add_test("integration" test_IkFast)
--    target_link_libraries(test_IkFast dart-utils-urdf)
--    add_dependencies(test_IkFast GeneratedWamIkFast SharedLibraryWamIkFast)
--  endif()
- endif()
- 
- dart_format_add(
-@@ -117,24 +106,8 @@ if(TARGET dart-collision-bullet)
-   target_link_libraries(test_Raycast dart-collision-bullet)
- endif()
- 
--if(TARGET dart-collision-ode)
--  # This test doesn't work with FCL because it converts simple shapes to meshes, which makes
--  # it difficult to come up with correct test expectations.
--  dart_add_test("integration" test_ForceDependentSlip)
--  target_link_libraries(test_ForceDependentSlip dart-collision-ode)
--endif()
--
- if(TARGET dart-utils)
- 
--  dart_add_test("integration" test_Collision)
--  target_link_libraries(test_Collision dart-utils)
--  if(TARGET dart-collision-bullet)
--    target_link_libraries(test_Collision dart-collision-bullet)
--  endif()
--  if(TARGET dart-collision-ode)
--    target_link_libraries(test_Collision dart-collision-ode)
--  endif()
--
-   dart_add_test("integration" test_Dynamics)
-   target_link_libraries(test_Dynamics dart-utils)
- 
-@@ -159,9 +132,4 @@ if(TARGET dart-utils)
-     target_link_libraries(test_World dart-collision-bullet)
-   endif()
- 
--  if(TARGET dart-utils-urdf)
--    dart_add_test("integration" test_ForwardKinematics)
--    target_link_libraries(test_ForwardKinematics dart-utils-urdf)
--  endif()
--
- endif()
-diff --git a/tests/regression/CMakeLists.txt b/tests/regression/CMakeLists.txt
-index e0dd73c6a461..fa3f7c61c7b0 100644
---- a/tests/regression/CMakeLists.txt
-+++ b/tests/regression/CMakeLists.txt
-@@ -12,9 +12,6 @@ endif()
- 
- if(TARGET dart-utils-urdf)
- 
--  dart_add_test("regression" test_Issue838)
--  target_link_libraries(test_Issue838 dart-utils-urdf)
--
-   dart_add_test("regression" test_Issue892)
- 
-   dart_add_test("regression" test_Issue895)
diff --git a/pkgs/by-name/da/dartsim/package.nix b/pkgs/by-name/da/dartsim/package.nix
index c1c120016c29..65106fd1ff1b 100644
--- a/pkgs/by-name/da/dartsim/package.nix
+++ b/pkgs/by-name/da/dartsim/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
 
   pythonSupport ? false,
   python3Packages,
@@ -36,6 +35,9 @@
   urdfdom,
   urdfdom-headers,
 
+  # nativeCheckInputs
+  ctestCheckHook,
+
   # checkInputs
   gbenchmark,
   gtest,
@@ -43,51 +45,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dartsim";
-  version = "6.15.0";
+  version = "6.20.3";
 
   src = fetchFromGitHub {
     owner = "dartsim";
     repo = "dart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ik6FwrN5Ta1LinrXpZZc7AmzdFPoLjG07/zo1IZdmgI=";
+    hash = "sha256-hOFJEV3cWo83QrBIMSYY27Mb0WCsQj7bBNa2B2TW0ME=";
   };
 
-  patches = [
-    # disable failing tests. CMAKE_CTEST_ARGUMENTS does not work.
-    ./disable-failing-tests.patch
-    # Fix use of system gbenchmark, merged upstream
-    # ref. https://github.com/dartsim/dart/pull/1904
-    (fetchpatch {
-      url = "https://github.com/dartsim/dart/commit/c18c48a1b0beff6660b9923e8a6f8f09a86a6039.patch";
-      hash = "sha256-i8Ga0FGVQ3OMprEoGEwVy0j139wjnmR6ABxr/3syhzw=";
-    })
-    # Fix use of system pybind11, merged upstream
-    # ref. https://github.com/dartsim/dart/pull/1907
-    (fetchpatch {
-      url = "https://github.com/dartsim/dart/commit/940c425c19e50a9ded2629422db54785802143af.patch";
-      hash = "sha256-T3992uD0Z36tTxlcFaikVaLt08N9EP4gOHP0Y2AFBzQ=";
-    })
-    # fix use of absolute CMake paths in .pc, merged upstream
-    # ref. https://github.com/dartsim/dart/pull/2006
-    (fetchpatch {
-      url = "https://github.com/dartsim/dart/commit/6f3d6086780a311ef6e1928697f56a4d845ae028.patch";
-      hash = "sha256-sfbTm9C74fl7lVnGPZ1h3cvKXILHhkeNYxd/BpSQvg8=";
-    })
-  ];
-
-  # Install python bindings
-  postPatch = ''
-    echo "install(TARGETS $""{pybind_module} DESTINATION ${python3Packages.python.sitePackages})" \
-      >> python/dartpy/CMakeLists.txt
-  '';
-
-  buildFlags = [
-    # build unit tests
-    "tests"
-  ]
-  ++ lib.optionals pythonSupport [
-    "dartpy"
-  ];
+  buildFlags =
+    lib.optional finalAttrs.finalPackage.doCheck "tests" ++ lib.optional pythonSupport "dartpy";
 
   nativeBuildInputs = [
     cmake
@@ -133,11 +101,20 @@ stdenv.mkDerivation (finalAttrs: {
     gtest
   ];
 
-  nativeCheckInputs = lib.optionals pythonSupport [
+  nativeCheckInputs = [
+    ctestCheckHook
+  ]
+  ++ lib.optionals pythonSupport [
     python3Packages.pytest
     python3Packages.pythonImportsCheckHook
   ];
 
+  disabledTests = [
+    "test_Collision"
+    "test_ForceDependentSlip"
+    "test_SoftFootSimbiconModel"
+  ];
+
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=deprecated-literal-operator";
 
   doCheck = true;
@@ -147,6 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "DART_VERBOSE" true)
     (lib.cmakeBool "DART_BUILD_DARTPY" pythonSupport)
+    (lib.cmakeBool "DART_BUILD_EXAMPLES" false)
     (lib.cmakeBool "DART_USE_SYSTEM_GOOGLEBENCHMARK" true)
     (lib.cmakeBool "DART_USE_SYSTEM_GOOGLETEST" true)
     (lib.cmakeBool "DART_USE_SYSTEM_IMGUI" true)
