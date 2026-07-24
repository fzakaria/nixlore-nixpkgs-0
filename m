From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/28] cudaPackages.libnvshmem: preserve cross tools and public interfaces
Date: Fri, 24 Jul 2026 02:02:50 +0000
Message-ID: <545092.patch.3a842fc6d904@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/3a842fc6d904ebc2b6a92849ee5a61c98eaabc69
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the BUILD NVCC consistently, exclude that compiler from installed requisites, and publish the dependencies required by installed consumers.

Assisted-by: Codex
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../cuda-modules/packages/libnvshmem.nix      |  77 ++++++++++---
 .../packages/libnvshmem/cmake-interface.patch |  67 +++++++++++
 .../libnvshmem/cxxfilt-toolchain-prefix.patch |  42 +++++++
 .../packages/tests/nvshmem-cmake.nix          | 103 +++++++++++++++++
 .../packages/tests/nvshmem-device.cu          | 106 ++++++++++++++++++
 5 files changed, 382 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/packages/libnvshmem/cmake-interface.patch
 create mode 100644 pkgs/development/cuda-modules/packages/libnvshmem/cxxfilt-toolchain-prefix.patch
 create mode 100644 pkgs/development/cuda-modules/packages/tests/nvshmem-cmake.nix
 create mode 100644 pkgs/development/cuda-modules/packages/tests/nvshmem-device.cu

diff --git a/pkgs/development/cuda-modules/packages/libnvshmem.nix b/pkgs/development/cuda-modules/packages/libnvshmem.nix
index 0673666fbe1e..7dfa1f3c003d 100644
--- a/pkgs/development/cuda-modules/packages/libnvshmem.nix
+++ b/pkgs/development/cuda-modules/packages/libnvshmem.nix
@@ -2,7 +2,7 @@
   _cuda,
   autoAddDriverRunpath,
   backendStdenv,
-  buildPackages,
+  callPackage,
   cmake,
   cccl,
   cuda_cudart,
@@ -40,6 +40,9 @@
   withUcx ? true,
 }:
 let
+  # Compiler paths embedded in strings bypass nativeBuildInputs splicing.
+  buildNvcc = cuda_nvcc.__spliced.buildHost or cuda_nvcc;
+  isCross = !(lib.systems.equals backendStdenv.buildPlatform backendStdenv.hostPlatform);
   inherit (lib)
     cmakeBool
     cmakeFeature
@@ -47,6 +50,7 @@ let
     getBin
     getDev
     getExe
+    getInclude
     getLib
     licenses
     maintainers
@@ -81,6 +85,13 @@ backendStdenv.mkDerivation (finalAttrs: {
     "test"
   ];
 
+  patches = [
+    ./libnvshmem/cmake-interface.patch
+    # The host ABI test finds c++filt without the target prefix CMake uses for nm,
+    # so cross configuration fails. https://github.com/NVIDIA/nvshmem/pull/130
+    ./libnvshmem/cxxfilt-toolchain-prefix.patch
+  ];
+
   nativeBuildInputs = [
     # libnvshmem_host dlopens libcuda.so.1 and libnvidia-ml.so.1 by bare soname
     # (src/host/init/{cudawrap,nvmlwrap}.cpp).
@@ -95,9 +106,9 @@ backendStdenv.mkDerivation (finalAttrs: {
     python3Packages.python
     removeReferencesTo
   ]
-  ++ optionals withMpi [
-    # NOTE: mpi is in nativeBuildInputs because it contains compilers and is only discoverable by CMake
-    # when a nativeBuildInput.
+  ++ optionals (withMpi && !isCross) [
+    # Native FindMPI discovery interrogates the compiler wrappers. Cross builds
+    # instead provide the HOST library and headers without executing its tools.
     mpi
   ];
 
@@ -116,13 +127,28 @@ backendStdenv.mkDerivation (finalAttrs: {
     done
     unset -v cmakeFileToPatch
     unset -v standardName
+
+    # These select CPU definitions and flags for the produced libraries, including
+    # the installed transport template, rather than the machine running CMake.
+    substituteInPlace src/CMakeLists.txt src/device/CMakeLists.txt src/modules/transport/CMakeLists.txt.in \
+      --replace-fail CMAKE_HOST_SYSTEM_PROCESSOR CMAKE_SYSTEM_PROCESSOR
+
+    # ExternalProject does not inherit the parent's cross-compilation settings.
+    # Leave native configuration alone: setting CMAKE_SYSTEM_NAME would make
+    # even a native child project consider itself cross-compiled.
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail 'ExternalProject_Add(nvshmem_device_project' \
+        'if(CMAKE_CROSSCOMPILING)
+          list(APPEND my_cmake_cache_args
+            -DCMAKE_SYSTEM_NAME:STRING=''${CMAKE_SYSTEM_NAME}
+            -DCMAKE_SYSTEM_PROCESSOR:STRING=''${CMAKE_SYSTEM_PROCESSOR})
+        endif()
+        ExternalProject_Add(nvshmem_device_project'
   '';
 
   enableParallelBuilding = true;
 
   buildInputs = [
-    cccl
-    cuda_cudart
     cuda_nvml_dev
     cuda_nvrtc
     nvtx
@@ -138,6 +164,9 @@ backendStdenv.mkDerivation (finalAttrs: {
   ++ optionals withNccl [
     nccl
   ]
+  ++ optionals withMpi [
+    mpi
+  ]
   ++ optionals withPmix [
     pmix
   ]
@@ -145,20 +174,28 @@ backendStdenv.mkDerivation (finalAttrs: {
     ucx
   ];
 
+  # Public headers use CUDA types and the exported targets depend on CCCL.
+  propagatedBuildInputs = [
+    cccl
+    cuda_cudart
+  ];
+
   # NOTE: This *must* be an environment variable NVIDIA saw fit to *configure and build CMake projects* while *inside*
   # a CMake build and didn't correctly thread arguments through, so the environment is the only way to get
   # configurations to the nested build.
-  env.CUDA_HOME = (getBin cuda_nvcc).outPath;
+  env.CUDA_HOME = (getBin buildNvcc).outPath;
 
   # https://docs.nvidia.com/nvshmem/release-notes-install-guide/install-guide/nvshmem-install-proc.html#other-distributions
   cmakeFlags = lib.concatLists [
     [
       (cmakeFeature "NVSHMEM_PREFIX" (placeholder "out"))
 
-      (cmakeFeature "CUDA_HOME" (getBin cuda_nvcc).outPath)
-      (cmakeFeature "CMAKE_CUDA_COMPILER" (getExe cuda_nvcc))
+      (cmakeFeature "CUDA_HOME" (getBin buildNvcc).outPath)
+      (cmakeFeature "CMAKE_CUDA_COMPILER" (getExe buildNvcc))
 
       (cmakeFeature "CMAKE_CUDA_ARCHITECTURES" flags.cmakeCudaArchitecturesString)
+      # The device ExternalProject otherwise selects its own toolkit-wide list.
+      (cmakeFeature "NVSHMEM_DEVICELIB_CUDA_ARCHITECTURES" "INHERIT")
 
       (cmakeBool "NVSHMEM_BUILD_TESTS" true)
       (cmakeBool "NVSHMEM_BUILD_EXAMPLES" true)
@@ -180,9 +217,19 @@ backendStdenv.mkDerivation (finalAttrs: {
     [ (cmakeBool "NVSHMEM_USE_GDRCOPY" withGdrcopy) ]
     (optional withGdrcopy (cmakeFeature "GDRCOPY_HOME" (getDev gdrcopy).outPath))
 
-    # NOTE: Make sure to use mpi from buildPackages to match the spliced version created through nativeBuildInputs.
     [ (cmakeBool "NVSHMEM_MPI_SUPPORT" withMpi) ]
-    (optional withMpi (cmakeFeature "MPI_HOME" (getLib buildPackages.mpi).outPath))
+    (optional withMpi (cmakeFeature "MPI_HOME" (getLib mpi).outPath))
+    # Cross discovery must not require executing HOST compiler wrappers. FindMPI's
+    # explicit metadata path still validates MPI by compiling and linking tests.
+    # NVSHMEM uses the C MPI API from both C and C++, not the old MPI-2 C++ API.
+    (optionals (withMpi && isCross) [
+      (cmakeBool "MPI_CXX_SKIP_MPICXX" true)
+      (cmakeFeature "MPI_C_LIB_NAMES" "mpi")
+      (cmakeFeature "MPI_CXX_LIB_NAMES" "mpi")
+      (cmakeFeature "MPI_mpi_LIBRARY" "${getLib mpi}/lib/libmpi${backendStdenv.hostPlatform.extensions.sharedLibrary}")
+      (cmakeFeature "MPI_C_COMPILER_INCLUDE_DIRS" "${getInclude mpi}/include")
+      (cmakeFeature "MPI_CXX_COMPILER_INCLUDE_DIRS" "${getInclude mpi}/include")
+    ])
 
     # TODO: Doesn't UCX need to be built with some argument when we want to use it with libnvshmem?
     [ (cmakeBool "NVSHMEM_UCX_SUPPORT" withUcx) ]
@@ -240,7 +287,7 @@ backendStdenv.mkDerivation (finalAttrs: {
       nixLog "removing build-time references baked into NVSHMEM_BUILD_VARS"
       remove-references-to ${
         concatMapStringsSep " " (p: ''-t "${p}"'') (
-          [ (getBin cuda_nvcc) ]
+          [ (getBin buildNvcc) ]
           ++ optional withNccl (getDev nccl)
           ++ optional withUcx (getDev ucx)
           ++ optional withLibfabric (getDev libfabric)
@@ -254,11 +301,15 @@ backendStdenv.mkDerivation (finalAttrs: {
     '';
 
   # C.f. remove-references-to above, and cuda_nvcc's nvlink wrapper for the device code.
-  disallowedRequisites = [ (getBin cuda_nvcc) ];
+  disallowedRequisites = [ (getBin buildNvcc) ];
 
   doCheck = false;
 
   passthru = {
+    tests.cmake = callPackage ./tests/nvshmem-cmake.nix {
+      libnvshmem = finalAttrs.finalPackage;
+    };
+
     updateScript = gitUpdater {
       inherit (finalAttrs) pname version;
       rev-prefix = "v";
diff --git a/pkgs/development/cuda-modules/packages/libnvshmem/cmake-interface.patch b/pkgs/development/cuda-modules/packages/libnvshmem/cmake-interface.patch
new file mode 100644
index 000000000000..6799aeba30d0
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/libnvshmem/cmake-interface.patch
@@ -0,0 +1,67 @@
+From 6b1e5bfbdb3915c8cf2314c80d4d0233ea9f7c83 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:28:41 -0700
+Subject: [PATCH] cmake: export toolkit headers and install a discoverable
+ package version
+
+Public NVSHMEM headers require CUDA headers. Publish CUDA::toolkit on both
+installed targets and use the ConfigVersion filename expected by find_package.
+
+Assisted-by: Codex (gpt-6-astra)
+---
+ CMakeLists.txt            | 2 +-
+ src/CMakeLists.txt        | 4 ++--
+ src/device/CMakeLists.txt | 2 +-
+ 3 files changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 0c66e33..6f1717c 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -170,7 +170,7 @@ configure_package_config_file(
+   PATH_VARS INCLUDE_INSTALL_DIR LIB_INSTALL_DIR BIN_INSTALL_DIR)
+ 
+ write_basic_package_version_file(
+-  NVSHMEMVersion.cmake
++  NVSHMEMConfigVersion.cmake
+   VERSION ${NVSHMEM_BASE_VERSION}
+   COMPATIBILITY AnyNewerVersion)
+ 
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index 85a6da7..30bdd71 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -682,7 +682,7 @@ if (NVSHMEM_BUILD_WITH_CUTLASS)
+ 
+ endif()
+ 
+-target_link_libraries(nvshmem_host PRIVATE CUDA::cudart_static)
++target_link_libraries(nvshmem_host PRIVATE CUDA::cudart_static PUBLIC CUDA::toolkit)
+ if (CCCL_FOUND AND CUDAToolkit_VERSION_MAJOR GREATER 12)
+   target_link_libraries(nvshmem_host PUBLIC CCCL::CCCL)
+ endif()
+@@ -1256,7 +1256,7 @@ install(
+ )
+ 
+ # ${CMAKE_CURRENT_BINARY_DIR}/NVSHMEMConfig.cmake
+-install(FILES ${CMAKE_BINARY_DIR}/NVSHMEMVersion.cmake
++install(FILES ${CMAKE_BINARY_DIR}/NVSHMEMConfigVersion.cmake
+         DESTINATION lib/cmake/nvshmem
+ )
+ 
+diff --git a/src/device/CMakeLists.txt b/src/device/CMakeLists.txt
+index 7b6f7c4..e6084db 100644
+--- a/src/device/CMakeLists.txt
++++ b/src/device/CMakeLists.txt
+@@ -186,7 +186,7 @@ else()
+   configure_file(../include/non_abi/device/pt-to-pt/transfer_device.cuh.in ${CMAKE_CURRENT_SOURCE_DIR}/comm/transfer_device.cu COPYONLY)
+ endif()
+ 
+-target_link_libraries(nvshmem_device PRIVATE CUDA::cudart_static)
++target_link_libraries(nvshmem_device PRIVATE CUDA::cudart_static PUBLIC CUDA::toolkit)
+ if (CCCL_FOUND AND CUDAToolkit_VERSION_MAJOR GREATER 12)
+   target_link_libraries(nvshmem_device PUBLIC CCCL::CCCL)
+ endif()
+-- 
+2.43.0
+
diff --git a/pkgs/development/cuda-modules/packages/libnvshmem/cxxfilt-toolchain-prefix.patch b/pkgs/development/cuda-modules/packages/libnvshmem/cxxfilt-toolchain-prefix.patch
new file mode 100644
index 000000000000..e3520a7eb31c
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/libnvshmem/cxxfilt-toolchain-prefix.patch
@@ -0,0 +1,42 @@
+From e142dc8267569d3eac29490540c8a084699d0f2b Mon Sep 17 00:00:00 2001
+From: Connor Baker <connorb@nvidia.com>
+Date: Fri, 23 Oct 2026 09:44:30 -0700
+Subject: [PATCH] test: find c++filt with CMAKE_NM's target prefix
+
+The host ABI test pairs CMAKE_NM with c++filt, but finds c++filt by its
+unprefixed name. CMake finds nm with the compiler's target prefix, and
+cross toolchains may install only prefixed tools (for example
+aarch64-linux-gnu-c++filt), so configuration fails when cross-compiling.
+
+Look for the c++filt that shares CMAKE_NM's prefix and directory first,
+then fall back to the previous names.
+
+Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
+Signed-off-by: Connor Baker <connorb@nvidia.com>
+---
+ test/host/abi/CMakeLists.txt | 11 ++++++++++-
+ 1 file changed, 10 insertions(+), 1 deletion(-)
+
+diff --git a/test/host/abi/CMakeLists.txt b/test/host/abi/CMakeLists.txt
+index a2bcd1d..bdcde28 100644
+--- a/test/host/abi/CMakeLists.txt
++++ b/test/host/abi/CMakeLists.txt
+@@ -1,5 +1,14 @@
+ find_package(Python3 REQUIRED COMPONENTS Interpreter)
+-find_program(NVSHMEM_CXXFILT NAMES c++filt llvm-cxxfilt REQUIRED)
++# Demangle with the binutils that provide CMAKE_NM. CMake finds nm with the
++# compiler's target prefix, and cross toolchains may install only prefixed
++# tools (for example aarch64-linux-gnu-c++filt).
++get_filename_component(NVSHMEM_NM_DIR "${CMAKE_NM}" DIRECTORY)
++get_filename_component(NVSHMEM_NM_NAME "${CMAKE_NM}" NAME)
++set(NVSHMEM_CXXFILT_NAMES c++filt llvm-cxxfilt)
++if(NVSHMEM_NM_NAME MATCHES "^(.+-)nm$")
++  list(PREPEND NVSHMEM_CXXFILT_NAMES "${CMAKE_MATCH_1}c++filt")
++endif()
++find_program(NVSHMEM_CXXFILT NAMES ${NVSHMEM_CXXFILT_NAMES} HINTS "${NVSHMEM_NM_DIR}" REQUIRED)
+ 
+ if(SubBuild)
+   # Use the configured headers that the test target itself consumes. In
+-- 
+2.43.0
+
diff --git a/pkgs/development/cuda-modules/packages/tests/nvshmem-cmake.nix b/pkgs/development/cuda-modules/packages/tests/nvshmem-cmake.nix
new file mode 100644
index 000000000000..b76e3a10d5cf
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/nvshmem-cmake.nix
@@ -0,0 +1,103 @@
+{
+  addDriverRunpath,
+  backendCC,
+  backendStdenv,
+  cmake,
+  cuda_nvcc,
+  cudaNamePrefix,
+  flags,
+  lib,
+  libnvshmem,
+  ninja,
+}:
+let
+  cc = backendCC.__spliced.buildHost or backendCC;
+  expectedVersion = lib.replaceStrings [ "-" ] [ "." ] libnvshmem.version;
+in
+backendStdenv.mkDerivation {
+  name = "${cudaNamePrefix}-tests-nvshmem-cmake";
+  strictDeps = true;
+  nativeBuildInputs = [
+    addDriverRunpath
+    cmake
+    cuda_nvcc
+    ninja
+  ];
+  # CCCL and CUDA development metadata must arrive through NVSHMEM's interface.
+  buildInputs = [ libnvshmem ];
+  buildCommand = ''
+    cat > CMakeLists.txt <<'CMAKE'
+    cmake_minimum_required(VERSION 3.25)
+    project(nvshmem_consumer LANGUAGES CXX)
+    if(REJECT_VERSION)
+      find_package(NVSHMEM 999 CONFIG QUIET)
+      if(NVSHMEM_FOUND)
+        message(FATAL_ERROR "NVSHMEM accepted an unsatisfiable version")
+      endif()
+      return()
+    endif()
+    # Discover the dependency before enabling CUDA: a host API consumer need
+    # not compile a CUDA translation unit to obtain the toolkit interface.
+    find_package(NVSHMEM ${lib.versions.majorMinor libnvshmem.version} CONFIG REQUIRED)
+    if(NOT NVSHMEM_VERSION VERSION_EQUAL "${expectedVersion}")
+      message(FATAL_ERROR "Incorrect NVSHMEM_VERSION: ''${NVSHMEM_VERSION}")
+    endif()
+    foreach(target IN ITEMS nvshmem_host nvshmem_device)
+      get_target_property(dependencies nvshmem::''${target} INTERFACE_LINK_LIBRARIES)
+      if(NOT "CUDA::toolkit" IN_LIST dependencies)
+        message(FATAL_ERROR "''${target} omits its public CUDA header interface")
+      endif()
+    endforeach()
+    add_executable(host host.cpp)
+    target_link_libraries(host PRIVATE nvshmem::nvshmem_host)
+    enable_language(CUDA)
+    add_executable(device device.cu)
+    set_target_properties(device PROPERTIES CUDA_SEPARABLE_COMPILATION ON)
+    target_link_libraries(device PRIVATE nvshmem::nvshmem_device nvshmem::nvshmem_host)
+    CMAKE
+    cat > host.cpp <<'CPP'
+    #include <nvshmem_host.h>
+    int main() {
+      char name[256]{};
+      nvshmem_info_get_name(name);
+      return name[0] == '\0';
+    }
+    CPP
+    # Execute this GPU regression outside the sandbox on the HOST machine.
+    cp ${./nvshmem-device.cu} device.cu
+
+    # Keep role-aware CMake discovery, but do not let compiler input flags
+    # conceal missing include or library properties on imported targets.
+    for role in "" _FOR_BUILD _FOR_HOST _FOR_TARGET; do
+      unset "NIX_CFLAGS_COMPILE$role" "NIX_LDFLAGS$role"
+    done
+    unset CPATH C_INCLUDE_PATH CPLUS_INCLUDE_PATH LIBRARY_PATH
+    args=(
+      -S . -G Ninja
+      -DCMAKE_CXX_COMPILER="$CXX"
+      -DCMAKE_CUDA_COMPILER="$CUDACXX"
+      -DCMAKE_CUDA_ARCHITECTURES=${lib.escapeShellArg flags.cmakeCudaArchitecturesString}
+      -DCMAKE_LIBRARY_PATH=${lib.getLib cc.libc}/lib
+      -DNVSHMEM_DIR=${libnvshmem}/lib/cmake/nvshmem
+      ${lib.optionalString
+        (!(lib.systems.equals backendStdenv.buildPlatform backendStdenv.hostPlatform))
+        ''
+          -DCMAKE_SYSTEM_NAME=Linux
+          -DCMAKE_SYSTEM_PROCESSOR=${backendStdenv.hostPlatform.parsed.cpu.name}
+        ''
+      }
+    )
+    cmake "''${args[@]}" -B build
+    cmake --build build --verbose
+    cmake "''${args[@]}" -B reject -DREJECT_VERSION=ON
+    mkdir -p "$out/bin" "$out/share"
+    cp build/{host,device} "$out/bin/"
+    # buildCommand does not run fixupPhase. The executable's static CUDA
+    # runtime dlopens the machine's driver, as in other CUDA sample programs.
+    addDriverRunpath "$out/bin/device"
+    cp build/CMakeCache.txt "$out/share/"
+    ${lib.optionalString (backendStdenv.buildPlatform.canExecute backendStdenv.hostPlatform) ''
+      "$out/bin/host"
+    ''}
+  '';
+}
diff --git a/pkgs/development/cuda-modules/packages/tests/nvshmem-device.cu b/pkgs/development/cuda-modules/packages/tests/nvshmem-device.cu
new file mode 100644
index 000000000000..6f2e77c30230
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/nvshmem-device.cu
@@ -0,0 +1,106 @@
+#include <cuda_runtime.h>
+#include <nvshmem.h>
+#include <nvshmemx.h>
+
+#include <array>
+#include <cstdio>
+#include <cstdlib>
+
+constexpr int elements = 257;
+constexpr int threads = 128;
+constexpr int words = 2 * elements + threads + 3;
+
+static void cuda_check(cudaError_t status, const char *operation) {
+    if (status != cudaSuccess) {
+        std::fprintf(stderr, "%s: %s\n", operation, cudaGetErrorString(status));
+        std::exit(1);
+    }
+}
+
+static void shmem_check(int status, const char *operation) {
+    if (status != 0) {
+        std::fprintf(stderr, "%s: NVSHMEM status %d\n", operation, status);
+        std::exit(1);
+    }
+}
+
+// One collective block is sufficient for this single-PE test. The barriers
+// deliberately execute on one thread, after every issuing thread has quieted.
+__global__ void exercise(int *storage) {
+    int *payload = storage;
+    int *observed = payload + elements;
+    int *tickets = observed + elements;
+    int *counter = tickets + threads;
+    const int pe = nvshmem_my_pe();
+    for (int i = threadIdx.x; i < elements; i += blockDim.x)
+        nvshmem_int_p(payload + i, 7 * i - 19, pe);
+    nvshmem_quiet();
+    __syncthreads();
+    if (threadIdx.x == 0) nvshmem_barrier_all();
+    __syncthreads();
+
+    for (int i = threadIdx.x; i < elements; i += blockDim.x)
+        observed[i] = nvshmem_int_g(payload + i, pe);
+    tickets[threadIdx.x] = nvshmem_int_atomic_fetch_add(counter, 1, pe);
+    nvshmem_quiet();
+    __syncthreads();
+    if (threadIdx.x == 0) {
+        nvshmem_barrier_all();
+        counter[1] = pe;
+        counter[2] = nvshmem_n_pes();
+    }
+}
+
+int main() {
+    cuda_check(cudaSetDevice(0), "cudaSetDevice");
+    cudaDeviceProp device{};
+    cuda_check(cudaGetDeviceProperties(&device, 0), "cudaGetDeviceProperties");
+    nvshmemx_uniqueid_t id = NVSHMEMX_UNIQUEID_INITIALIZER;
+    nvshmemx_init_attr_t attributes = NVSHMEMX_INIT_ATTR_INITIALIZER;
+    shmem_check(nvshmemx_get_uniqueid(&id), "nvshmemx_get_uniqueid");
+    shmem_check(nvshmemx_set_attr_uniqueid_args(0, 1, &id, &attributes),
+                "nvshmemx_set_attr_uniqueid_args");
+    shmem_check(nvshmemx_init_attr(NVSHMEMX_INIT_WITH_UNIQUEID, &attributes),
+                "nvshmemx_init_attr");
+    if (nvshmem_my_pe() != 0 || nvshmem_n_pes() != 1) return 2;
+
+    int *storage = static_cast<int *>(nvshmem_malloc(words * sizeof(int)));
+    if (storage == nullptr) return 3;
+    cuda_check(cudaMemset(storage, 0xff, words * sizeof(int)), "initialize sentinels");
+    cuda_check(cudaMemset(storage + 2 * elements + threads, 0, sizeof(int)),
+               "initialize atomic counter");
+    void *arguments[] = {&storage};
+    shmem_check(nvshmemx_collective_launch(reinterpret_cast<const void *>(exercise),
+                                          dim3(1), dim3(threads), arguments, 0, nullptr),
+                "nvshmemx_collective_launch");
+    cuda_check(cudaGetLastError(), "kernel launch");
+    cuda_check(cudaDeviceSynchronize(), "kernel execution");
+    std::array<int, words> result{};
+    cuda_check(cudaMemcpy(result.data(), storage, sizeof(result), cudaMemcpyDeviceToHost),
+               "read device results");
+    nvshmem_free(storage);
+    nvshmem_finalize();
+
+    for (int i = 0; i < elements; ++i) {
+        if (result[i] != 7 * i - 19 || result[elements + i] != 7 * i - 19) {
+            std::fprintf(stderr, "put/get mismatch at %d: %d, %d\n", i,
+                         result[i], result[elements + i]);
+            return 4;
+        }
+    }
+    std::array<bool, threads> seen{};
+    for (int i = 0; i < threads; ++i) {
+        const int ticket = result[2 * elements + i];
+        if (ticket < 0 || ticket >= threads || seen[ticket]) {
+            std::fprintf(stderr, "invalid atomic ticket at %d: %d\n", i, ticket);
+            return 5;
+        }
+        seen[ticket] = true;
+    }
+    if (result[words - 3] != threads || result[words - 2] != 0 || result[words - 1] != 1)
+        return 6;
+    std::printf("{\"passed\":true,\"gpu\":\"%s\",\"compute\":\"%d.%d\","
+                "\"pes\":1,\"put_get_values\":%d,\"atomic_tickets\":%d}\n",
+                device.name, device.major, device.minor, elements, threads);
+    return 0;
+}
