From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/67] rocmPackages_10.rocwmma: init at 10.1
Date: Tue, 27 Oct 2026 04:26:55 +0000
Message-ID: <579526.patch.9740c79068fc@nixpkgs.nixlore.dev>
In-Reply-To: <579526@nixpkgs.nixlore.dev>
References: <579526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579526/commits/9740c79068fc5702c8eecb671cc8bd42318be363
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocwmma copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope.

From "rocmPackages.rocwmma: rocm_smi -> amd_smi, system googletest":

ROCm 10 rocWMMA's benchmark tests find_package(amd_smi) (was rocm_smi)
and replaced the hardcoded FetchContent(googletest) with a
ROCWMMA_USE_SYSTEM_GOOGLETEST option. Switch to amdsmi, enable the
system-gtest option, and drop the obsolete
0000-dont-fetch-googletest.patch.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix  |  2 ++
 .../rocwmma/0000-dont-fetch-googletest.patch  | 35 -------------------
 .../rocm-modules/10/rocwmma/default.nix       | 19 +++++-----
 3 files changed, 12 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/development/rocm-modules/10/rocwmma/0000-dont-fetch-googletest.patch

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 64a17f94a5bc..1238c93ec6dd 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -142,6 +142,8 @@ let
 
       rocsolver = self.callPackage ./rocsolver { };
 
+      rocwmma = self.callPackage ./rocwmma { };
+
       rocalution = self.callPackage ./rocalution { };
 
       hipsolver = self.callPackage ./hipsolver { };
diff --git a/pkgs/development/rocm-modules/10/rocwmma/0000-dont-fetch-googletest.patch b/pkgs/development/rocm-modules/10/rocwmma/0000-dont-fetch-googletest.patch
deleted file mode 100644
index fa47a3c42249..000000000000
--- a/pkgs/development/rocm-modules/10/rocwmma/0000-dont-fetch-googletest.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-diff --git a/test/CMakeLists.txt b/test/CMakeLists.txt
-index 0d00883..86ce282 100644
---- a/test/CMakeLists.txt
-+++ b/test/CMakeLists.txt
-@@ -30,30 +30,6 @@ cmake_dependent_option( ROCWMMA_BUILD_VALIDATION_TESTS "Build validation tests"
- cmake_dependent_option( ROCWMMA_BUILD_BENCHMARK_TESTS "Build benchmarking tests" OFF "ROCWMMA_BUILD_TESTS" OFF )
- cmake_dependent_option( ROCWMMA_BUILD_EXTENDED_TESTS "Build extended test parameter coverage" OFF "ROCWMMA_BUILD_TESTS" OFF )
- 
--# Test/benchmark requires additional dependencies
--include( FetchContent )
--
--FetchContent_Declare(
--  googletest
--  GIT_REPOSITORY https://github.com/google/googletest.git
--  GIT_TAG release-1.12.1
--)
--FetchContent_GetProperties(googletest)
--if(NOT googletest_POPULATED)
--
--  # Fetch the content using default details
--  FetchContent_Populate(googletest)
--  # Save the shared libs setting, then force to static libs
--  set(BUILD_SHARED_LIBS_OLD ${BUILD_SHARED_LIBS})
--  set(BUILD_SHARED_LIBS OFF CACHE INTERNAL "Build SHARED libraries" FORCE)
--  
--  # Add gtest targets as static libs
--  add_subdirectory(${googletest_SOURCE_DIR} ${googletest_BINARY_DIR})
--  
--  # Restore shared libs setting
--  set(BUILD_SHARED_LIBS ${BUILD_SHARED_LIBS_OLD} CACHE INTERNAL "Build SHARED libraries" FORCE)
--endif()
--
- set(ROCWMMA_TEST_INCLUDE_DIRS ${CMAKE_CURRENT_SOURCE_DIR})
- set(ROCWMMA_COMMON_TEST_SOURCES ${CMAKE_CURRENT_SOURCE_DIR}/hip_device.cpp
-                                 ${CMAKE_CURRENT_SOURCE_DIR}/rocwmma_gtest_main.cpp)
diff --git a/pkgs/development/rocm-modules/10/rocwmma/default.nix b/pkgs/development/rocm-modules/10/rocwmma/default.nix
index 454cced2a0fd..bf9c553de511 100644
--- a/pkgs/development/rocm-modules/10/rocwmma/default.nix
+++ b/pkgs/development/rocm-modules/10/rocwmma/default.nix
@@ -5,7 +5,7 @@
   rocmUpdateScript,
   cmake,
   rocm-cmake,
-  rocm-smi,
+  amdsmi,
   clr,
   openmp,
   gtest,
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocwmma";
-  version = "7.2.4";
+  version = "10.1";
 
   outputs = [
     "out"
@@ -37,19 +37,15 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocwmma"
       "shared"
     ];
-    hash = "sha256-eoF8a7zknpgvDOSDzolOrdtszUJ5tC7Ur2sRShiQEO0=";
+    hash = "sha256-RvhZH4VVJLpj9ThF3MuvUPsAC7Y4BBTdIAReq7NyX3A=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocwmma";
 
-  patches = lib.optionals (buildTests || buildBenchmarks) [
-    ./0000-dont-fetch-googletest.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     rocm-cmake
@@ -60,7 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
     openmp
   ]
   ++ lib.optionals (buildTests || buildBenchmarks) [
-    rocm-smi
+    # rocWMMA's benchmark tests do find_package(amd_smi)
+    amdsmi
     gtest
     rocblas
   ];
@@ -74,6 +71,10 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
   ]
+  ++ lib.optionals (buildTests || buildBenchmarks) [
+    # Use nixpkgs gtest instead of the upstream FetchContent googletest download
+    "-DROCWMMA_USE_SYSTEM_GOOGLETEST=ON"
+  ]
   ++ lib.optionals (gpuTargets != [ ]) [
     "-DGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
   ]
