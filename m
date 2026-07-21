From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.nvbandwidth: 0.9 -> 0.10.0
Date: Tue, 21 Jul 2026 18:52:52 +0000
Message-ID: <544310.patch.6bb92e174344@nixpkgs.nixlore.dev>
In-Reply-To: <544310@nixpkgs.nixlore.dev>
References: <544310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544310/commits/6bb92e174344b4177b9dafb7e1f6fd62385653ae
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/nvbandwidth/compare/v0.9...v0.10.0

Changelog: https://github.com/NVIDIA/nvbandwidth/blob/v0.10.0/CHANGELOG.md
---
 .../packages/nvbandwidth/package.nix          |  8 +--
 .../use-cuda-imported-targets.patch           | 55 ++++++++++---------
 2 files changed, 32 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/nvbandwidth/package.nix b/pkgs/development/cuda-modules/packages/nvbandwidth/package.nix
index 0e36cd50bf28..276131ac4937 100644
--- a/pkgs/development/cuda-modules/packages/nvbandwidth/package.nix
+++ b/pkgs/development/cuda-modules/packages/nvbandwidth/package.nix
@@ -9,7 +9,7 @@
   cuda_nvcc,
 
   # buildInputs
-  boost,
+  argparse,
   cuda_cudart,
   cuda_nvml_dev,
 
@@ -21,7 +21,7 @@
 }:
 backendStdenv.mkDerivation (finalAttrs: {
   pname = "nvbandwidth";
-  version = "0.9";
+  version = "0.10.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -30,7 +30,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     owner = "NVIDIA";
     repo = "nvbandwidth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j1bKWXHIkjsE/M+w5rRF0UGjkj1gLA2yi+5hc1sWl/A=";
+    hash = "sha256-bmE9EEe4mPzgo2QQucs+gof/NYN0rkvV/4ZxPWP1mMs=";
   };
 
   patches = [
@@ -49,7 +49,7 @@ backendStdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    boost
+    argparse
     cuda_cudart # cuda_runtime.h, libcuda stub
     cuda_nvml_dev # libnvidia-ml
   ];
diff --git a/pkgs/development/cuda-modules/packages/nvbandwidth/use-cuda-imported-targets.patch b/pkgs/development/cuda-modules/packages/nvbandwidth/use-cuda-imported-targets.patch
index f0707cc4021f..248eb10635b4 100644
--- a/pkgs/development/cuda-modules/packages/nvbandwidth/use-cuda-imported-targets.patch
+++ b/pkgs/development/cuda-modules/packages/nvbandwidth/use-cuda-imported-targets.patch
@@ -1,4 +1,4 @@
-Use CMake imported targets and disable the static Boost build.
+Use CMake imported targets and a system argparse instead of FetchContent.
 
 The upstream link command `target_link_libraries(... ${NVML_LIB_NAME} cuda)`
 expands to plain `-lnvidia-ml -lcuda`, which forces the linker to look up
@@ -8,40 +8,41 @@ build fails. Switching to the `CUDA::nvml` / `CUDA::cuda_driver` imported
 targets exposed by `find_package(CUDAToolkit)` makes CMake link against the
 absolute stub paths it discovers via `CUDAToolkit_ROOT` instead.
 
-The static-Boost branch is also dropped: it dispatches on `/etc/os-release`,
-which doesn't exist in the Nix sandbox, and we want a dynamic build anyway.
+The `FetchContent` argparse dependency is also dropped in favour of the
+`argparse` package from Nixpkgs (pinned to the same v3.2 upstream requests):
+`FetchContent` downloads a tarball over the network, which isn't available in
+the Nix sandbox.
 ---
- CMakeLists.txt | 11 +++--------
- 1 file changed, 3 insertions(+), 8 deletions(-)
+ CMakeLists.txt | 12 +++---------
+ 1 file changed, 3 insertions(+), 9 deletions(-)
 
 diff --git a/CMakeLists.txt b/CMakeLists.txt
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -43,16 +43,11 @@
+@@ -76,14 +76,8 @@
      set(CMAKE_BUILD_TYPE "Release")
  endif()
 
--if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
--    file(READ "/etc/os-release" OS_RELEASE_CONTENT)
--    # Skip static libs on Fedora - https://github.com/NVIDIA/nvbandwidth/issues/4
--    if(NOT OS_RELEASE_CONTENT MATCHES "ID=.*fedora|azurelinux")
--        set(Boost_USE_STATIC_LIBS ON)
--    endif()
--else()
-+if(NOT CMAKE_SYSTEM_NAME STREQUAL "Linux")
-     set(Boost_USE_STATIC_LIBS ON)
- endif()
- find_package(Boost COMPONENTS program_options REQUIRED)
+-include(FetchContent)
+-FetchContent_Declare(
+-        argparse
+-        URL https://github.com/p-ranav/argparse/archive/refs/tags/v3.2.tar.gz
+-        URL_HASH SHA256=9dcb3d8ce0a41b2a48ac8baa54b51a9f1b6a2c52dd374e28cc713bab0568ec98
+-        # Pinned version - provides .flag(), .store_into(), .choices()
+-)
+-FetchContent_MakeAvailable(argparse)
++find_package(argparse REQUIRED)
 +find_package(CUDAToolkit REQUIRED)
 
  set(src
-     environment.cpp
-@@ -85,7 +80,7 @@
-
- add_executable(nvbandwidth ${src})
- target_include_directories(nvbandwidth PRIVATE ${CMAKE_CUDA_TOOLKIT_INCLUDE_DIRECTORIES} .)
--target_link_libraries(nvbandwidth Boost::program_options ${NVML_LIB_NAME} cuda)
-+target_link_libraries(nvbandwidth Boost::program_options CUDA::nvml CUDA::cuda_driver)
-
- if (MULTINODE)
-     find_package(MPI REQUIRED)
+     cuda_version_check.cpp
+@@ -107,7 +101,7 @@
+ target_include_directories(nvbandwidth PRIVATE
+     ${CMAKE_CURRENT_BINARY_DIR}
+     ${CMAKE_CUDA_TOOLKIT_INCLUDE_DIRECTORIES}
+     .)
+-target_link_libraries(nvbandwidth argparse ${NVML_LIB_NAME} cuda)
++target_link_libraries(nvbandwidth argparse::argparse CUDA::nvml CUDA::cuda_driver)
+ if(NOT WIN32)
+     target_link_libraries(nvbandwidth dl)
+ endif()
