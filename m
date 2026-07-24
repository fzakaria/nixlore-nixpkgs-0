From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/28] python3Packages.torch: preserve cross tools and installed JIT interfaces
Date: Fri, 24 Jul 2026 02:02:56 +0000
Message-ID: <545092.patch.315d7a8a033e@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/315d7a8a033e598c8724044dcc7ed35f9cfeff30
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select BUILD generators and HOST runtime compilers before extracting executable paths. Publish declared CUDA interfaces to CMake, C++ consumers and installed extension helpers without relying on a merged toolkit.

Assisted-by: Codex
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../packages/tests/nvcc-backend.nix           | 142 ++++++
 .../cpp-extension-dependency-paths.patch      |  92 ++++
 .../torch/source/cross-blas-dot.patch         |  46 ++
 .../python-modules/torch/source/default.nix   | 435 ++++++++++--------
 .../torch/source/disable-cross-lwyu.patch     |  24 +
 .../source/find-cuda-use-package-paths.patch  | 126 +++++
 .../torch/source/native-tools.nix             |  61 +++
 .../torch/tests/cpp-extension.nix             |  65 +--
 .../torch/tests/cpp-extension.py              |  52 +++
 .../torch/tests/cpu-cpp-extension.nix         |  35 ++
 .../python-modules/torch/tests/cpu-dot.py     |  30 ++
 .../torch/tests/cuda-architectures.nix        |  83 ++++
 .../python-modules/torch/tests/default.nix    |   2 +-
 13 files changed, 959 insertions(+), 234 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/packages/tests/nvcc-backend.nix
 create mode 100644 pkgs/development/python-modules/torch/source/cpp-extension-dependency-paths.patch
 create mode 100644 pkgs/development/python-modules/torch/source/cross-blas-dot.patch
 create mode 100644 pkgs/development/python-modules/torch/source/disable-cross-lwyu.patch
 create mode 100644 pkgs/development/python-modules/torch/source/find-cuda-use-package-paths.patch
 create mode 100644 pkgs/development/python-modules/torch/source/native-tools.nix
 create mode 100644 pkgs/development/python-modules/torch/tests/cpp-extension.py
 create mode 100644 pkgs/development/python-modules/torch/tests/cpu-cpp-extension.nix
 create mode 100644 pkgs/development/python-modules/torch/tests/cpu-dot.py
 create mode 100644 pkgs/development/python-modules/torch/tests/cuda-architectures.nix

diff --git a/pkgs/development/cuda-modules/packages/tests/nvcc-backend.nix b/pkgs/development/cuda-modules/packages/tests/nvcc-backend.nix
new file mode 100644
index 000000000000..590a0f11918e
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/nvcc-backend.nix
@@ -0,0 +1,142 @@
+{
+  backendStdenv,
+  cmake,
+  cudaConfig,
+  cuda_cudart,
+  cuda_nvcc,
+  cuda_nvrtc,
+  cuda_nvtx,
+  cudaNamePrefix,
+  cudaMajorMinorVersion,
+  lib,
+  libcublas,
+  libnvjitlink,
+  ninja,
+  pkgs,
+}:
+let
+  # CUDA 12 supports at most GCC 14. Using GCC 15 for ordinary C++ makes
+  # accidentally replacing the project's compiler with NVCC's backend visible.
+  projectStdenv = pkgs.gcc15Stdenv;
+  compiler = lib.getExe (cuda_nvcc.__spliced.buildHost or cuda_nvcc);
+  runtime = "${lib.getLib cuda_cudart}/lib/libcudart.so";
+  buildCuda =
+    if lib.versions.major cudaMajorMinorVersion == "12" then
+      pkgs.cudaPackages_13
+    else
+      pkgs.cudaPackages_12_9;
+in
+projectStdenv.mkDerivation {
+  name = "${cudaNamePrefix}-tests-nvcc-backend";
+  strictDeps = true;
+  dontUnpack = true;
+  # A private BUILD backend must not activate BUILD flags for the project's
+  # HOST compiler, even when their standard wrapper salts are identical.
+  depsBuildBuild = [ buildCuda.cuda_nvcc ];
+  nativeBuildInputs = [
+    cmake
+    ninja
+    cuda_nvcc
+  ];
+  buildInputs = [
+    cuda_cudart
+    libcublas
+    cuda_nvrtc
+    cuda_nvtx
+    libnvjitlink
+  ];
+
+  preConfigure = ''
+    test "$(type -P "$CXX")" = '${projectStdenv.cc}/bin/${projectStdenv.cc.targetPrefix}g++'
+
+    # Exercise PyTorch's actual combination of legacy FindCUDA and modern
+    # CUDA language support, with the same toolkit-discovery fixes as torch.
+    cp -r ${pkgs.python3Packages.torch.src}/cmake torch-cmake
+    chmod -R u+w torch-cmake
+    patch -d torch-cmake -p2 < ${../../../python-modules/torch/source/find-cuda-use-package-paths.patch}
+
+    # A toolchain may override program lookup and the target prefix. Exercise
+    # these cross choices even when the surrounding fixture builds natively.
+    mkdir findcuda-override
+    cat > findcuda-override/CMakeLists.txt <<'CMAKE'
+    cmake_minimum_required(VERSION 3.18)
+    set(CMAKE_SYSTEM_NAME Linux)
+    project(FindCudaOverride LANGUAGES NONE)
+    set(CMAKE_MODULE_PATH "''${CMAKE_CURRENT_LIST_DIR}/../torch-cmake/Modules_CUDA_fix/upstream")
+    set(CUDA_USE_STATIC_CUDA_RUNTIME OFF)
+    set(CMAKE_FIND_ROOT_PATH "''${CMAKE_CURRENT_BINARY_DIR}/empty-sysroot")
+    set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM ONLY)
+    macro(find_host_program)
+      find_program(''${ARGN} NO_CMAKE_FIND_ROOT_PATH)
+    endmacro()
+    set(CUDA_TOOLKIT_TARGET_DIR "${lib.getLib cuda_cudart}")
+    find_package(CUDA REQUIRED)
+    if(NOT CUDA_TOOLKIT_TARGET_DIR STREQUAL "${lib.getLib cuda_cudart}" OR
+       NOT CUDA_TOOLKIT_INCLUDE STREQUAL "${lib.getInclude cuda_cudart}/include" OR
+       NOT CUDA_CUDART_LIBRARY STREQUAL "${runtime}" OR
+       NOT CUDA_NVCC_EXECUTABLE STREQUAL "${compiler}")
+      message(FATAL_ERROR "FindCUDA ignored the cross toolchain's selections")
+    endif()
+    CMAKE
+    cmake -S findcuda-override -B findcuda-override-build -GNinja
+
+    rm torch-cmake/Modules/FindCUDAToolkit.cmake
+    substituteInPlace torch-cmake/public/cuda.cmake \
+      --replace-fail 'set(CUDAToolkit_ROOT "' '# set(CUDAToolkit_ROOT "'
+    cat > CMakeLists.txt <<'CMAKE'
+    cmake_minimum_required(VERSION 3.18)
+    project(NvccBackend LANGUAGES C CXX)
+    include(torch-cmake/public/utils.cmake)
+    set(TORCH_CUDA_ARCH_LIST "${lib.concatStringsSep ";" cudaConfig.cudaCapabilities}")
+    include(torch-cmake/public/cuda.cmake)
+    if(NOT CUDAToolkit_VERSION VERSION_EQUAL "${cuda_nvcc.version}")
+      message(FATAL_ERROR "Incorrect toolkit version: ''${CUDAToolkit_VERSION}")
+    endif()
+    # FindCUDAToolkit only defines this target when version discovery works.
+    if(NOT TARGET CUDA::nvJitLink)
+      message(FATAL_ERROR "CUDA::nvJitLink was not discovered")
+    endif()
+    if(NOT CUDA_NVCC_EXECUTABLE STREQUAL "${compiler}" OR
+       NOT CMAKE_CUDA_COMPILER STREQUAL "${compiler}")
+      message(FATAL_ERROR "Legacy and modern CUDA must use the BUILD compiler")
+    endif()
+    get_target_property(cudart CUDA::cudart IMPORTED_LOCATION)
+    if(NOT CUDA_CUDART_LIBRARY STREQUAL "${runtime}" OR
+       NOT cudart STREQUAL "${runtime}")
+      message(FATAL_ERROR "Legacy and modern CUDA must use the HOST runtime")
+    endif()
+    cuda_add_library(legacy STATIC kernel.cu)
+    # Legacy FindCUDA and CMake's CUDA language must each compile a source.
+    add_library(modern SHARED modern.cu project.cpp)
+    target_link_libraries(modern PRIVATE CUDA::cudart CUDA::nvJitLink)
+    target_link_options(modern PRIVATE "LINKER:--no-undefined")
+    install(TARGETS legacy modern DESTINATION lib)
+    CMAKE
+    cat > kernel.cu <<'CUDA'
+    #if ${
+      if backendStdenv.cc.isClang then "__clang_major__" else "__GNUC__"
+    } != ${lib.versions.major backendStdenv.cc.version}
+    #error CUDA compilation did not use the selected backend
+    #endif
+    #include <cuda_runtime.h>
+    #include <vector>
+    __global__ void kernel(float* x) { x[threadIdx.x] *= 2.0f; }
+    extern "C" int launch(float* x) { kernel<<<1,32>>>(x); return cudaGetLastError(); }
+    CUDA
+    cp kernel.cu modern.cu
+    cat > project.cpp <<'CXX'
+    #if __GNUC__ != 15
+    #error NVCC's backend replaced the project's C++ compiler
+    #endif
+    #include <cuda_runtime_api.h>
+    #if CUDART_VERSION / 1000 != ${lib.versions.major cudaMajorMinorVersion}
+    #error NVCC's BUILD dependencies leaked into the project's HOST compiler
+    #endif
+    #include <vector>
+    int project_cpp() { return std::vector<int>{1, 2, 3}.size(); }
+    extern "C" int launch(float*);
+    extern "C" int project_launch(float* x) { return launch(x); }
+    CXX
+  '';
+  postInstall = ''cp CMakeCache.txt "$out/CMakeCache.txt"'';
+}
diff --git a/pkgs/development/python-modules/torch/source/cpp-extension-dependency-paths.patch b/pkgs/development/python-modules/torch/source/cpp-extension-dependency-paths.patch
new file mode 100644
index 000000000000..944a783e33bc
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/cpp-extension-dependency-paths.patch
@@ -0,0 +1,92 @@
+From 7e8f6e769c007f019681fb2b883ef7976dcfbc86 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 3 Oct 2026 10:38:56 -0700
+Subject: [PATCH] Use declared dependency paths for C++ and CUDA extensions
+
+Nixpkgs uses external pybind11 and separate CUDA component outputs. Resolve pybind11 through its public Python API when headers are not bundled. Configure CUDA header/library search paths from the package dependencies, keeping explicit consumer paths ahead of defaults. Reuse library_paths for the Unix CUDA JIT linker instead of maintaining a second toolkit-layout assumption.
+
+Originally developed against PyTorch v2.13.0; default.nix selects the package version. The cuda_cflags and cuda_library_dirs substitutions are supplied by Nixpkgs, using cudart pkg-config metadata for its transitive public headers.
+
+Assisted-by: Codex (gpt-6-astra)
+---
+ torch/utils/cpp_extension.py | 34 ++++++++++++++++++++--------------
+ 1 file changed, 20 insertions(+), 14 deletions(-)
+
+diff --git a/torch/utils/cpp_extension.py b/torch/utils/cpp_extension.py
+index 98eeda7..4f7a963 100644
+--- a/torch/utils/cpp_extension.py
++++ b/torch/utils/cpp_extension.py
+@@ -48,6 +48,10 @@ SHARED_FLAG = '/DLL' if IS_WINDOWS else '-shared'
+ _TORCH_PATH = get_file_path("torch")
+ TORCH_LIB_PATH = os.path.join(_TORCH_PATH, 'lib')
+ 
++# The package's CUDA components need not share the compiler's prefix.
++_CUDA_INCLUDE_DIRS = [flag[2:] for flag in shlex.split('@cuda_cflags@')]
++_CUDA_LIBRARY_DIRS = [path for path in shlex.split('@cuda_library_dirs@') if os.path.isdir(path)]
++
+ 
+ SUBPROCESS_DECODE_ARGS = ('oem',) if IS_WINDOWS else ()
+ MINIMUM_GCC_VERSION = (5, 0, 0)
+@@ -1745,15 +1749,19 @@ def include_paths(device_type: str = "cpu", torch_include_dirs=True) -> list[str
+             # Remove this once torch/torch.h is officially no longer supported for C++ extensions.
+             os.path.join(lib_include, 'torch', 'csrc', 'api', 'include'),
+         ])
++        if not os.path.isdir(os.path.join(lib_include, 'pybind11')):
++            import pybind11
++            paths.append(pybind11.get_include())
+     if device_type == "cuda" and IS_HIP_EXTENSION:
+         paths.append(os.path.join(lib_include, 'THH'))
+         paths.append(_join_rocm_home('include'))
+     elif device_type == "cuda":
+-        cuda_home_include = _join_cuda_home('include')
+-        # if we have the Debian/Ubuntu packages for cuda, we get /usr as cuda home.
+-        # but gcc doesn't like having /usr/include passed explicitly
+-        if cuda_home_include != '/usr/include':
+-            paths.append(cuda_home_include)
++        if not _CUDA_INCLUDE_DIRS:
++            cuda_home_include = _join_cuda_home('include')
++            # if we have the Debian/Ubuntu packages for cuda, we get /usr as cuda home.
++            # but gcc doesn't like having /usr/include passed explicitly
++            if cuda_home_include != '/usr/include':
++                paths.append(cuda_home_include)
+ 
+         # Support CUDA_INC_PATH env variable supported by CMake files
+         if (cuda_inc_path := os.environ.get("CUDA_INC_PATH", None)) and \
+@@ -1762,6 +1770,7 @@ def include_paths(device_type: str = "cpu", torch_include_dirs=True) -> list[str
+             paths.append(cuda_inc_path)
+         if CUDNN_HOME is not None:
+             paths.append(os.path.join(CUDNN_HOME, 'include'))
++        paths.extend(_CUDA_INCLUDE_DIRS)
+     elif device_type == "xpu":
+         paths.append(_join_sycl_home('include'))
+         paths.append(_join_sycl_home('include', 'sycl'))
+@@ -1796,6 +1805,11 @@ def library_paths(device_type: str = "cpu", torch_include_dirs: bool = True, cro
+             if WINDOWS_CUDA_HOME is None:
+                 raise RuntimeError("Need to set WINDOWS_CUDA_HOME for windows cross-compilation")
+             paths.append(os.path.join(WINDOWS_CUDA_HOME, lib_dir))
++        elif _CUDA_LIBRARY_DIRS and not IS_WINDOWS:
++            if CUDNN_HOME is not None:
++                lib_dir = 'lib64' if os.path.isdir(os.path.join(CUDNN_HOME, 'lib64')) else 'lib'
++                paths.append(os.path.join(CUDNN_HOME, lib_dir))
++            paths.extend(_CUDA_LIBRARY_DIRS)
+         else:
+             if IS_WINDOWS:
+                 lib_dir = os.path.join('lib', 'x64')
+@@ -2625,16 +2639,8 @@ def _prepare_ldflags(extra_ldflags, with_cuda, with_sycl, verbose, is_standalone
+             if CUDNN_HOME is not None:
+                 extra_ldflags.append(f'/LIBPATH:{os.path.join(CUDNN_HOME, "lib", "x64")}')
+         elif not IS_HIP_EXTENSION:
+-            extra_lib_dir = "lib64"
+-            if (not os.path.exists(_join_cuda_home(extra_lib_dir)) and
+-                    os.path.exists(_join_cuda_home("lib"))):
+-                # 64-bit CUDA may be installed in "lib"
+-                # Note that it's also possible both don't exist (see _find_cuda_home) - in that case we stay with "lib64"
+-                extra_lib_dir = "lib"
+-            extra_ldflags.append(f'-L{_join_cuda_home(extra_lib_dir)}')
++            extra_ldflags.extend(f'-L{path}' for path in library_paths("cuda", torch_include_dirs=False))
+             extra_ldflags.append('-lcudart')
+-            if CUDNN_HOME is not None:
+-                extra_ldflags.append(f'-L{os.path.join(CUDNN_HOME, "lib64")}')
+         elif IS_HIP_EXTENSION:
+             if IS_WINDOWS:
+                 extra_ldflags.append(f'/LIBPATH:{_join_rocm_home("lib")}')
diff --git a/pkgs/development/python-modules/torch/source/cross-blas-dot.patch b/pkgs/development/python-modules/torch/source/cross-blas-dot.patch
new file mode 100644
index 000000000000..c3a4eddf03da
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/cross-blas-dot.patch
@@ -0,0 +1,46 @@
+From 6b418ad9d7b6cf77919665bff56483d30f3e0ca3 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:29:12 -0700
+Subject: [PATCH] Avoid executing target BLAS ABI probes when cross compiling
+
+Originally developed against PyTorch v2.13.0; default.nix selects the package version.
+---
+ cmake/BLAS_ABI.cmake | 18 ++++++++++++++++--
+ 1 file changed, 16 insertions(+), 2 deletions(-)
+
+diff --git a/cmake/BLAS_ABI.cmake b/cmake/BLAS_ABI.cmake
+index 45a15af..4b29e10 100644
+--- a/cmake/BLAS_ABI.cmake
++++ b/cmake/BLAS_ABI.cmake
+@@ -2,7 +2,7 @@ include(CMakePushCheckState)
+ # Push host architecture when cross-compiling otherwise check would fail
+ # when cross-compiling for arm64 on x86_64
+ cmake_push_check_state(RESET)
+-if(CMAKE_SYSTEM_NAME STREQUAL "Darwin" AND CMAKE_OSX_ARCHITECTURES MATCHES "^(x86_64|arm64)$")
++if(NOT CMAKE_CROSSCOMPILING AND CMAKE_SYSTEM_NAME STREQUAL "Darwin" AND CMAKE_OSX_ARCHITECTURES MATCHES "^(x86_64|arm64)$")
+   list(APPEND CMAKE_REQUIRED_FLAGS "-arch ${CMAKE_HOST_SYSTEM_PROCESSOR}")
+ endif()
+ 
+@@ -14,7 +14,21 @@ if(CMAKE_CROSSCOMPILING)
+     SET(BLAS_F2C FALSE)
+   endif()
+ 
+-  if("$ENV{PYTORCH_BLAS_USE_CBLAS_DOT}" STREQUAL "ON")
++  if(NOT DEFINED ENV{PYTORCH_BLAS_USE_CBLAS_DOT})
++    # CBLAS has a fixed return convention, so availability only needs a link test.
++    include(CheckFunctionExists)
++    block(PROPAGATE BLAS_USE_CBLAS_DOT)
++      set(CMAKE_TRY_COMPILE_TARGET_TYPE EXECUTABLE)
++      set(CMAKE_REQUIRED_LIBRARIES ${BLAS_LIBRARIES})
++      set(BLAS_USE_CBLAS_DOT TRUE)
++      foreach(_cblas_dot IN ITEMS cblas_sdot cblas_cdotu_sub cblas_zdotu_sub cblas_cdotc_sub cblas_zdotc_sub)
++        check_function_exists(${_cblas_dot} BLAS_HAS_${_cblas_dot})
++        if(NOT BLAS_HAS_${_cblas_dot})
++          set(BLAS_USE_CBLAS_DOT FALSE)
++        endif()
++      endforeach()
++    endblock()
++  elseif("$ENV{PYTORCH_BLAS_USE_CBLAS_DOT}" STREQUAL "ON")
+     SET(BLAS_USE_CBLAS_DOT TRUE)
+   else()
+     SET(BLAS_USE_CBLAS_DOT FALSE)
diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index dc8a05cdc596..866487e7e54d 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -6,6 +6,7 @@
   fetchpatch,
   git-unroll,
   buildPythonPackage,
+  buildPackages,
   python,
   runCommand,
   writeShellScript,
@@ -35,7 +36,7 @@
   MPISupport ? false,
   mpi,
   buildDocs ? false,
-  targetPackages,
+  pkgsHostHost,
 
   # tests.cudaAvailable:
   callPackage,
@@ -122,67 +123,70 @@ let
     ;
   inherit (cudaPackages) cudnn flags nccl;
 
-  triton = throw "python3Packages.torch: use _tritonEffective instead of triton to avoid divergence";
-
-  setBool = v: if v then "1" else "0";
-
-  # Compiler and build tool used at runtime by torch.compile and torch.utils.cpp_extension
-  cxx = lib.getExe' targetPackages.stdenv.cc "${targetPackages.stdenv.cc.targetPrefix}c++";
-  ninjaExe = lib.getExe targetPackages.ninja;
+  cudaInputs = lib.optionals cudaSupport (
+    with cudaPackages;
+    [
+      cccl # <thrust/*>
+      cuda_cudart # cuda_runtime.h, propagated CRT headers, and libraries
+      cuda_cupti # For kineto
+      cuda_nvml_dev # <nvml.h>
+      cuda_nvrtc
+      nvtx # -llibNVToolsExt
+      libcublas
+      libcufft
+      libcurand
+      libcusolver
+      libcusparse
+    ]
+    ++ lists.optionals (cudaPackages ? cudnn) [ cudnn ]
+    ++ lists.optionals useSystemNccl [
+      # Some platforms do not support NCCL (i.e., Jetson)
+      nccl # Provides nccl.h
+      (if useStaticNccl then lib.getOutput "static" nccl else lib.getLib nccl)
+    ]
+    ++ lists.optionals withNvshmem [
+      cudaPackages.libnvshmem
+    ]
+    ++ lists.optionals withCufile [ cudaPackages.libcufile ]
+    ++ lists.optionals withCusparselt [ cudaPackages.libcusparse_lt ]
+    ++ [
+      cuda_profiler_api # <cuda_profiler_api.h>
+    ]
+  );
 
-  # https://github.com/pytorch/pytorch/blob/v2.11.0/torch/utils/cpp_extension.py#L2569-L2572
-  supportedTorchCudaCapabilities =
+  # Derive installed JIT paths before mkDerivation projects inputs to dev.
+  # Explicit static archive inputs are link-only; their package's ordinary
+  # input above supplies the public headers and shared-library interface.
+  cudaPublicInputs = map (input: input.__spliced.hostTarget or input) (
+    lib.filter (
+      input: !(input.outputSpecified or false) || (input.outputName or "") != "static"
+    ) cudaInputs
+  );
+  cudaIncludeFlags = lib.concatMapStringsSep " " (
+    input:
     let
-      real = [
-        "3.5"
-        "3.7"
-        "5.0"
-        "5.2"
-        "5.3"
-        "6.0"
-        "6.1"
-        "6.2"
-        "7.0"
-        "7.2"
-        "7.5"
-        "8.0"
-        "8.6"
-        "8.7"
-        "8.9"
-        "9.0"
-        "9.0a"
-        "10.0"
-        "10.0a"
-        "10.3"
-        "10.3a"
-        "11.0"
-        "11.0a"
-        "12.0"
-        "12.0a"
-        "12.1"
-        "12.1a"
-      ];
-      ptx = lists.map (x: "${x}+PTX") real;
+      include =
+        if input ? outputInclude then lib.getOutput input.outputInclude input else lib.getInclude input;
     in
-    real ++ ptx;
+    "-I${include}/include"
+  ) cudaPublicInputs;
+  cudaLibraryDirs = lib.concatMapStringsSep " " (
+    input: "${lib.getOutput (input.outputLib or "lib") input}/lib"
+  ) cudaPublicInputs;
 
-  # NOTE: The lists.subtractLists function is perhaps a bit unintuitive. It subtracts the elements
-  #   of the first list *from* the second list. That means:
-  #   lists.subtractLists a b = b - a
+  # Inductor loads its generated code in the running HOST process. Select the
+  # HOST -> HOST compiler before extracting the nested stdenv.cc attribute.
+  runtimeCC = pkgsHostHost.targetPackages.stdenv.cc;
 
-  # For CUDA
-  supportedCudaCapabilities = lists.intersectLists flags.cudaCapabilities supportedTorchCudaCapabilities;
-  unsupportedCudaCapabilities = lists.subtractLists supportedCudaCapabilities flags.cudaCapabilities;
+  triton = throw "python3Packages.torch: use _tritonEffective instead of triton to avoid divergence";
 
-  isCudaJetson = cudaSupport && cudaPackages.flags.isJetsonBuild;
+  setBool = v: if v then "1" else "0";
 
-  # Use trivial.warnIf to print a warning if any unsupported GPU targets are specified.
-  gpuArchWarner =
-    supported: unsupported:
-    trivial.throwIf (supported == [ ]) (
-      "No supported GPU targets specified. Requested GPU targets: "
-      + strings.concatStringsSep ", " unsupported
-    ) supported;
+  # Installed compilation tools execute on HOST.
+  cxx = lib.getExe' runtimeCC "${runtimeCC.targetPrefix}c++";
+  ninjaExe = lib.getExe pkgsHostHost.ninja;
+
+  isCudaJetson = cudaSupport && cudaPackages.flags.isJetsonBuild;
 
   # Create the gpuTargetString.
   gpuTargetString = strings.concatStringsSep ";" (
@@ -190,7 +194,10 @@ let
       # If gpuTargets is specified, it always takes priority.
       gpuTargets
     else if cudaSupport then
-      gpuArchWarner supportedCudaCapabilities unsupportedCudaCapabilities
+      # The CUDA scope validates toolkit support. Torch's CMake parser accepts
+      # numeric targets (including a/f suffixes); its Python JIT allowlist is a
+      # separate interface and must not silently narrow the package build.
+      flags.cudaCapabilities
     else if rocmSupport then
       lib.lists.subtractLists [
         # Remove RDNA1 gfx101x archs from default ROCm support list to avoid
@@ -308,7 +315,6 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     "lib" # output libtorch libraries
     "cxxdev" # propagated deps for the cmake consumers of torch
   ];
-  cudaPropagateToOutput = "cxxdev";
 
   src = callPackage ./src.nix {
     inherit
@@ -323,9 +329,18 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
 
   patches = [
     ./clang19-template-warning.patch
+    ./cpp-extension-dependency-paths.patch
+  ]
+  ++ lib.optionals (!(lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform)) [
+    ./cross-blas-dot.patch
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    # Link What You Use runs ldd on the linked HOST libraries.
+    ./disable-cross-lwyu.patch
   ]
   ++ lib.optionals cudaSupport [
     ./fix-cmake-cuda-toolkit.patch
+    ./find-cuda-use-package-paths.patch
 
     # Let CMake find CUPTI through the variables we export in `preConfigure`, so that the
     # `CUDA::cupti` target kineto requires gets defined
@@ -354,116 +369,128 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   ];
 
   postPatch =
-    # Provide path to openssl binary for inductor code cache hash
-    # InductorError: FileNotFoundError: [Errno 2] No such file or directory: 'openssl'
-    ''
-      substituteInPlace torch/_inductor/codecache.py \
-        --replace-fail \
-          '"openssl"' \
-          '"${lib.getExe openssl}"'
-    ''
-    + ''
-      substituteInPlace cmake/public/cuda.cmake \
-        --replace-fail \
-          'message(FATAL_ERROR "Found two conflicting CUDA' \
-          'message(WARNING "Found two conflicting CUDA' \
-        --replace-warn \
-          "set(CUDAToolkit_ROOT" \
-          "# Upstream: set(CUDAToolkit_ROOT"
-      substituteInPlace third_party/gloo/cmake/Cuda.cmake \
-        --replace-warn \
-          "find_package(CUDAToolkit 7.0" \
-          "find_package(CUDAToolkit"
-    ''
-    # annotations (3.7), print_function (3.0), with_statement (2.6) are all supported
-    + ''
-      sed -i -e "/from __future__ import/d" **.py
-      substituteInPlace third_party/NNPACK/CMakeLists.txt \
-        --replace-fail \
-          "PYTHONPATH=" \
-          'PYTHONPATH=$ENV{PYTHONPATH}:'
-    ''
-    # flag from cmakeFlags doesn't work, not clear why
-    # setting it at the top of NNPACK's own CMakeLists does
-    + ''
-      sed -i '2s;^;set(PYTHON_SIX_SOURCE_DIR ${six.src})\n;' third_party/NNPACK/CMakeLists.txt
-    ''
-    # ATenConfig.cmake would otherwise point to the (temporary) scikit-build-core install prefix
-    + ''
-      substituteInPlace aten/src/ATen/CMakeLists.txt \
-        --replace-fail \
-          'set(ATEN_INCLUDE_DIR "''${CMAKE_INSTALL_PREFIX}/''${AT_INSTALL_INCLUDE_DIR}")' \
-          'set(ATEN_INCLUDE_DIR "${placeholder "dev"}/include")'
-    ''
-    # Ensure that torch profiler unwind uses addr2line from nix
-    + ''
-      substituteInPlace torch/csrc/profiler/unwind/unwind.cpp \
-        --replace-fail \
-          'addr2line_binary_ = "addr2line"' \
-          'addr2line_binary_ = "${lib.getExe' binutils "addr2line"}"'
+    # Publish the same CUDA public interface to installed Python JIT consumers.
+    # pkg-config supplies cudart's transitive CRT/CCCL headers without copying
+    # stdenv propagation logic into the installed helper.
     ''
-    # Ensures torch compile can find and use compilers from nix.
-    + ''
-      substituteInPlace torch/_inductor/config.py \
-        --replace-fail \
-          '"clang++" if sys.platform == "darwin" else "g++"' \
-          '"${cxx}"'
-    ''
-    # cpp_extension: find the compiler and ninja without relying on PATH.
-    # Also add pybind11's headers, which upstream wheels vendor under torch/include.
-    + ''
+      cudartCflags=""
+      ${lib.optionalString cudaSupport ''
+        cudartCflags="$($PKG_CONFIG --cflags-only-I cudart-${cudaPackages.cudaMajorMinorVersion})"
+      ''}
       substituteInPlace torch/utils/cpp_extension.py \
-        --replace-fail \
-          "compiler = os.environ.get('CXX', 'c++')" \
-          "compiler = os.environ.get('CXX', '${cxx}')" \
-        --replace-fail \
-          "['ninja', '--version']" \
-          "['${ninjaExe}', '--version']" \
-        --replace-fail \
-          "['ninja', '-v']" \
-          "['${ninjaExe}', '-v']" \
-        --replace-fail \
-          "os.path.join(lib_include, 'torch', 'csrc', 'api', 'include')," \
-          "os.path.join(lib_include, 'torch', 'csrc', 'api', 'include'), '${lib.getInclude pybind11}/include'," \
-        --replace-fail \
-          '"-I {}".format(sysconfig.get_path("include")),' \
-          '"-I {}".format(sysconfig.get_path("include")), "-I ${lib.getInclude pybind11}/include",'
+        --subst-var-by cuda_cflags ${lib.escapeShellArg cudaIncludeFlags}" $cudartCflags" \
+        --subst-var-by cuda_library_dirs ${lib.escapeShellArg cudaLibraryDirs}
     ''
-    # Doesn't pick up the environment variable?
-    + lib.optionalString rocmSupport ''
-      substituteInPlace third_party/kineto/libkineto/CMakeLists.txt \
-        --replace-fail \
-          "\''$ENV{ROCM_SOURCE_DIR}" \
-          "${rocmtoolkit_joined}"
+  # Provide path to openssl binary for inductor code cache hash
+  # InductorError: FileNotFoundError: [Errno 2] No such file or directory: 'openssl'
+  + ''
+    substituteInPlace torch/_inductor/codecache.py \
+      --replace-fail \
+        '"openssl"' \
+        '"${lib.getExe openssl}"'
+  ''
+  + ''
+    substituteInPlace cmake/public/cuda.cmake \
+      --replace-fail \
+        'message(FATAL_ERROR "Found two conflicting CUDA' \
+        'message(WARNING "Found two conflicting CUDA' \
+      --replace-warn \
+        "set(CUDAToolkit_ROOT" \
+        "# Upstream: set(CUDAToolkit_ROOT"
+    substituteInPlace third_party/gloo/cmake/Cuda.cmake \
+      --replace-warn \
+        "find_package(CUDAToolkit 7.0" \
+        "find_package(CUDAToolkit"
+  ''
+  # annotations (3.7), print_function (3.0), with_statement (2.6) are all supported
+  + ''
+    sed -i -e "/from __future__ import/d" **.py
+    substituteInPlace third_party/NNPACK/CMakeLists.txt \
+      --replace-fail \
+        "PYTHONPATH=" \
+        'PYTHONPATH=$ENV{PYTHONPATH}:'
+  ''
+  # flag from cmakeFlags doesn't work, not clear why
+  # setting it at the top of NNPACK's own CMakeLists does
+  + ''
+    sed -i '2s;^;set(PYTHON_SIX_SOURCE_DIR ${six.src})\n;' third_party/NNPACK/CMakeLists.txt
+  ''
+  # ATenConfig.cmake would otherwise point to the (temporary) scikit-build-core install prefix
+  + ''
+    substituteInPlace aten/src/ATen/CMakeLists.txt \
+      --replace-fail \
+        'set(ATEN_INCLUDE_DIR "''${CMAKE_INSTALL_PREFIX}/''${AT_INSTALL_INCLUDE_DIR}")' \
+        'set(ATEN_INCLUDE_DIR "${placeholder "dev"}/include")'
+  ''
+  # Ensure that torch profiler unwind uses addr2line from nix
+  + ''
+    substituteInPlace torch/csrc/profiler/unwind/unwind.cpp \
+      --replace-fail \
+        'addr2line_binary_ = "addr2line"' \
+        'addr2line_binary_ = "${lib.getExe' binutils "addr2line"}"'
+  ''
+  # Ensures torch compile can find and use compilers from nix.
+  + ''
+    substituteInPlace torch/_inductor/config.py \
+      --replace-fail \
+        '"clang++" if sys.platform == "darwin" else "g++"' \
+        '"${cxx}"'
+  ''
+  # cpp_extension: find the compiler and ninja without relying on PATH.
+  # Also add pybind11's headers, which upstream wheels vendor under torch/include.
+  + ''
+    substituteInPlace torch/utils/cpp_extension.py \
+      --replace-fail \
+        "compiler = os.environ.get('CXX', 'c++')" \
+        "compiler = os.environ.get('CXX', '${cxx}')" \
+      --replace-fail \
+        "['ninja', '--version']" \
+        "['${ninjaExe}', '--version']" \
+      --replace-fail \
+        "['ninja', '-v']" \
+        "['${ninjaExe}', '-v']" \
+      --replace-fail \
+        "os.path.join(lib_include, 'torch', 'csrc', 'api', 'include')," \
+        "os.path.join(lib_include, 'torch', 'csrc', 'api', 'include'), '${lib.getInclude pybind11}/include'," \
+      --replace-fail \
+        '"-I {}".format(sysconfig.get_path("include")),' \
+        '"-I {}".format(sysconfig.get_path("include")), "-I ${lib.getInclude pybind11}/include",'
+  ''
+  # Doesn't pick up the environment variable?
+  + lib.optionalString rocmSupport ''
+    substituteInPlace third_party/kineto/libkineto/CMakeLists.txt \
+      --replace-fail \
+        "\''$ENV{ROCM_SOURCE_DIR}" \
+        "${rocmtoolkit_joined}"
 
-      patchShebangs aten/src/ATen/native/transformers/hip/flash_attn/ck/add_make_kernel_pt.sh
-    ''
-    # When possible, composable kernel as dependency, rather than built-in third-party
-    + lib.optionalString (rocmSupport && !vendorComposableKernel) ''
-      substituteInPlace aten/src/ATen/CMakeLists.txt \
-        --replace-fail \
-          "list(APPEND ATen_HIP_INCLUDE \''${CMAKE_CURRENT_SOURCE_DIR}/../../../third_party/composable_kernel/include)" \
-          "" \
-        --replace-fail \
-          "list(APPEND ATen_HIP_INCLUDE \''${CMAKE_CURRENT_SOURCE_DIR}/../../../third_party/composable_kernel/library/include)" \
-          ""
-    ''
-    # Remove PyTorch's FindCUDAToolkit.cmake and use CMake's default.
-    # NOTE: Parts of pytorch rely on unmaintained FindCUDA.cmake with custom patches to support e.g.
-    # newer architectures (sm_90a). We do want to delete vendored patches, but have to keep them
-    # until https://github.com/pytorch/pytorch/issues/76082 is addressed
-    + lib.optionalString cudaSupport ''
-      rm cmake/Modules/FindCUDAToolkit.cmake
-    ''
-    # Otherwise, torch compile will fail at runtime if openmp is not available
-    #   torch._inductor.exc.InductorError: CppCompileError: C++ compile error
-    #   fatal error: 'omp.h' file not found
-    + lib.optionalString stdenv.cc.isClang ''
-      substituteInPlace torch/csrc/inductor/cpp_prefix.h \
-        --replace-fail \
-          "#include <omp.h>" \
-          '#include "${lib.getInclude llvmPackages.openmp}/include/omp.h"'
-    '';
+    patchShebangs aten/src/ATen/native/transformers/hip/flash_attn/ck/add_make_kernel_pt.sh
+  ''
+  # When possible, composable kernel as dependency, rather than built-in third-party
+  + lib.optionalString (rocmSupport && !vendorComposableKernel) ''
+    substituteInPlace aten/src/ATen/CMakeLists.txt \
+      --replace-fail \
+        "list(APPEND ATen_HIP_INCLUDE \''${CMAKE_CURRENT_SOURCE_DIR}/../../../third_party/composable_kernel/include)" \
+        "" \
+      --replace-fail \
+        "list(APPEND ATen_HIP_INCLUDE \''${CMAKE_CURRENT_SOURCE_DIR}/../../../third_party/composable_kernel/library/include)" \
+        ""
+  ''
+  # Remove PyTorch's FindCUDAToolkit.cmake and use CMake's default.
+  # NOTE: Parts of pytorch rely on unmaintained FindCUDA.cmake with custom patches to support e.g.
+  # newer architectures (sm_90a). We do want to delete vendored patches, but have to keep them
+  # until https://github.com/pytorch/pytorch/issues/76082 is addressed
+  + lib.optionalString cudaSupport ''
+    rm cmake/Modules/FindCUDAToolkit.cmake
+  ''
+  # Otherwise, torch compile will fail at runtime if openmp is not available
+  #   torch._inductor.exc.InductorError: CppCompileError: C++ compile error
+  #   fatal error: 'omp.h' file not found
+  + lib.optionalString stdenv.cc.isClang ''
+    substituteInPlace torch/csrc/inductor/cpp_prefix.h \
+      --replace-fail \
+        "#include <omp.h>" \
+        '#include "${lib.getInclude llvmPackages.openmp}/include/omp.h"'
+  '';
 
   # NOTE(@connorbaker): Though we do not disable Gloo or MPI when building with CUDA support, caution should be taken
   # when using the different backends. Gloo's GPU support isn't great, and MPI and CUDA can't be used at the same time
@@ -476,7 +503,7 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
       export CUDA_cupti_LIBRARY=${lib.getLib cudaPackages.cuda_cupti}/lib/libcupti.so
     ''
     + lib.optionalString (cudaSupport && cudaPackages ? cudnn) ''
-      export CUDNN_INCLUDE_DIR=${lib.getLib cudnn}/include
+      export CUDNN_INCLUDE_DIR=${lib.getInclude cudnn}/include
       export CUDNN_LIB_DIR=${lib.getLib cudnn}/lib
     ''
     + lib.optionalString rocmSupport ''
@@ -581,6 +608,8 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeFeature "PYTHON_SIX_SOURCE_DIR" "${six.src}")
+    (lib.cmakeFeature "Python_INCLUDE_DIR" "${lib.getInclude python}/include/${python.libPrefix}")
+    (lib.cmakeFeature "Python_NumPy_INCLUDE_DIR" numpy.coreIncludeDir)
     # (lib.cmakeBool "CMAKE_FIND_DEBUG_MODE" true)
 
     # The vendored fmt (>= 12) enables C++20 module scanning with clang, but the unwrapped
@@ -593,7 +622,16 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     # Unbreaks version discovery in enable_language(CUDA) when wrapping nvcc with ccache
     # Cf. https://gitlab.kitware.com/cmake/cmake/-/issues/26363
     (lib.cmakeFeature "CMAKE_CUDA_COMPILER_TOOLKIT_VERSION" cudaPackages.cudaMajorMinorVersion)
-  ];
+  ]
+  ++ lib.optionals (!(lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform)) (
+    let
+      nativeTools = buildPackages.callPackage ./native-tools.nix { inherit (finalAttrs) src; };
+    in
+    [
+      (lib.cmakeFeature "NATIVE_BUILD_DIR" "${nativeTools.sleef}")
+      (lib.cmakeFeature "CAFFE2_CUSTOM_PROTOC_EXECUTABLE" "${nativeTools.protoc}/bin/protoc")
+    ]
+  );
 
   preBuild = ''
     export MAX_JOBS=$NIX_BUILD_CORES
@@ -650,37 +688,7 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   # Including openmp leads to two copies being used on ARM, which segfaults.
   # https://github.com/pytorch/pytorch/issues/149201#issuecomment-2776842320
   ++ lib.optionals (stdenv.cc.isClang && !stdenv.hostPlatform.isAarch64) [ llvmPackages.openmp ]
-  ++ lib.optionals cudaSupport (
-    with cudaPackages;
-    [
-      cccl # <thrust/*>
-      cuda_cudart # cuda_runtime.h and libraries
-      cuda_cupti # For kineto
-      cuda_nvcc # crt/host_config.h; even though we include this in nativeBuildInputs, it's needed here too
-      cuda_nvml_dev # <nvml.h>
-      cuda_nvrtc
-      nvtx # -llibNVToolsExt
-      libcublas
-      libcufft
-      libcurand
-      libcusolver
-      libcusparse
-    ]
-    ++ lists.optionals (cudaPackages ? cudnn) [ cudnn ]
-    ++ lists.optionals useSystemNccl [
-      # Some platforms do not support NCCL (i.e., Jetson)
-      (lib.getDev nccl) # Provides nccl.h
-      (if useStaticNccl then lib.getOutput "static" nccl else lib.getLib nccl)
-    ]
-    ++ lists.optionals withNvshmem [
-      cudaPackages.libnvshmem
-    ]
-    ++ lists.optionals withCufile [ cudaPackages.libcufile ]
-    ++ lists.optionals withCusparselt [ cudaPackages.libcusparse_lt ]
-    ++ [
-      cuda_profiler_api # <cuda_profiler_api.h>
-    ]
-  )
+  ++ cudaInputs
   ++ lib.optionals rocmSupport [ rocmPackages.llvm.openmp ]
   ++ lib.optionals (cudaSupport || rocmSupport) [ effectiveMagma ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ numactl ]
@@ -715,8 +723,14 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     vulkan-loader
   ];
 
-  propagatedCxxBuildInputs =
-    [ ] ++ lib.optionals MPISupport [ mpi ] ++ lib.optionals rocmSupport [ rocmtoolkit_joined ];
+  # Custom output lists need the same role-before-output projection as
+  # mkDerivation's propagatedBuildInputs/propagatedNativeBuildInputs.
+  propagatedCxxBuildInputs = map (p: lib.getDev (p.__spliced.hostTarget or p)) (
+    cudaInputs ++ lib.optionals MPISupport [ mpi ] ++ lib.optionals rocmSupport [ rocmtoolkit_joined ]
+  );
+  propagatedCxxNativeBuildInputs = lib.optionals cudaSupport [
+    (lib.getDev (cudaPackages.cuda_nvcc.__spliced.buildHost or cudaPackages.cuda_nvcc))
+  ];
 
   # Tests take a long time and may be flaky, so just sanity-check imports
   doCheck = false;
@@ -787,7 +801,8 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
 
   postFixup = ''
     mkdir -p "$cxxdev/nix-support"
-    printWords "''${propagatedCxxBuildInputs[@]}" >> "$cxxdev/nix-support/propagated-build-inputs"
+    printWords "''${!outputDev}" "''${propagatedCxxBuildInputs[@]}" > "$cxxdev/nix-support/propagated-build-inputs"
+    printWords "''${propagatedCxxNativeBuildInputs[@]}" > "$cxxdev/nix-support/propagated-native-build-inputs"
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     for f in $(ls $lib/lib/*.dylib); do
@@ -841,15 +856,29 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
       withCusparselt
       withCufile
       ;
-    cudaCapabilities = if cudaSupport then supportedCudaCapabilities else [ ];
+    cudaCapabilities = if cudaSupport then flags.cudaCapabilities else [ ];
     # At least for 1.10.2 `torch.fft` is unavailable unless BLAS provider is MKL. This attribute allows for easy detection of its availability.
     blasProvider = blas.provider;
     triton = _tritonEffective;
     # To help debug when a package is broken due to CUDA support
     inherit brokenConditions;
-    tests = callPackage ../tests {
-      inherit rocmSupport cudaSupport;
-    };
+    tests =
+      callPackage ../tests {
+        inherit rocmSupport cudaSupport;
+      }
+      // lib.optionalAttrs (cudaSupport && cudaPackages.cudaAtLeast "12.9") {
+        cudaArchitectures = callPackage ../tests/cuda-architectures.nix {
+          inherit cudaPackages;
+          inherit (finalAttrs) src;
+        };
+      }
+      // lib.optionalAttrs cudaSupport {
+        tester-cppExtension = callPackage ../tests/cpp-extension.nix {
+          inherit cudaPackages python;
+          torch = finalAttrs.finalPackage;
+        };
+      }
+      ;
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/torch/source/disable-cross-lwyu.patch b/pkgs/development/python-modules/torch/source/disable-cross-lwyu.patch
new file mode 100644
index 000000000000..30c2654718b1
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/disable-cross-lwyu.patch
@@ -0,0 +1,24 @@
+From d6175d7f762e2b4ade3205088cc4c3e35b5820b8 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:29:12 -0700
+Subject: [PATCH] Disable execution-based Link What You Use when cross
+ compiling
+
+Based on PyTorch v2.14.1.
+---
+ CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 294545e..d553dd1 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -120,7 +120,7 @@ string(APPEND CMAKE_CUDA_FLAGS
+        " -DLIBCUDACXX_ENABLE_SIMPLIFIED_COMPLEX_OPERATIONS")
+ 
+ set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
+-set(CMAKE_LINK_WHAT_YOU_USE TRUE)
++set(CMAKE_LINK_WHAT_YOU_USE FALSE)
+ 
+ # One variable that determines whether the current cmake process is being run
+ # with the main Caffe2 library. This is useful for building modules - if modules
diff --git a/pkgs/development/python-modules/torch/source/find-cuda-use-package-paths.patch b/pkgs/development/python-modules/torch/source/find-cuda-use-package-paths.patch
new file mode 100644
index 000000000000..5c1783baef1c
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/find-cuda-use-package-paths.patch
@@ -0,0 +1,126 @@
+From 137b36938b8fd571c5da1b13a5b0f523894d6fbc Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:29:12 -0700
+Subject: [PATCH] Find split CUDA libraries and build-platform tools
+
+Based on PyTorch v2.13.0.
+---
+ .../Modules_CUDA_fix/upstream/FindCUDA.cmake  | 75 ++++++-------------
+ 1 file changed, 23 insertions(+), 52 deletions(-)
+
+diff --git a/cmake/Modules_CUDA_fix/upstream/FindCUDA.cmake b/cmake/Modules_CUDA_fix/upstream/FindCUDA.cmake
+index 411a246..d1b1237 100644
+--- a/cmake/Modules_CUDA_fix/upstream/FindCUDA.cmake
++++ b/cmake/Modules_CUDA_fix/upstream/FindCUDA.cmake
+@@ -668,10 +668,20 @@ endif()
+ #  Start looking for things
+ #
+ 
++# Nix's normal find_program uses BUILD's PATH. Preserve any explicit
++# host-program search supplied by a cross toolchain.
++macro( cuda_find_host_program )
++  if(CMAKE_CROSSCOMPILING AND COMMAND find_host_program)
++    find_host_program( ${ARGN} )
++  else()
++    find_program( ${ARGN} )
++  endif()
++endmacro()
++
+ # Search for the cuda distribution.
+-if(NOT CUDA_TOOLKIT_ROOT_DIR AND NOT CMAKE_CROSSCOMPILING)
++if(NOT CUDA_TOOLKIT_ROOT_DIR)
+   # Search in the CUDA_BIN_PATH first.
+-  find_program(CUDA_TOOLKIT_ROOT_DIR_NVCC
++  cuda_find_host_program(CUDA_TOOLKIT_ROOT_DIR_NVCC
+     NAMES nvcc nvcc.exe
+     PATHS
+       ENV CUDA_TOOLKIT_ROOT
+@@ -683,7 +693,7 @@ if(NOT CUDA_TOOLKIT_ROOT_DIR AND NOT CMAKE_CROSSCOMPILING)
+     )
+ 
+   # Now search default paths
+-  find_program(CUDA_TOOLKIT_ROOT_DIR_NVCC
++  cuda_find_host_program(CUDA_TOOLKIT_ROOT_DIR_NVCC
+     NAMES nvcc nvcc.exe
+     PATHS /opt/cuda/bin
+     PATH_SUFFIXES cuda/bin
+@@ -696,7 +706,6 @@ if(NOT CUDA_TOOLKIT_ROOT_DIR AND NOT CMAKE_CROSSCOMPILING)
+     string(REGEX REPLACE "[/\\\\]?bin[64]*[/\\\\]?$" "" CUDA_TOOLKIT_ROOT_DIR ${CUDA_TOOLKIT_ROOT_DIR})
+     # We need to force this back into the cache.
+     set(CUDA_TOOLKIT_ROOT_DIR ${CUDA_TOOLKIT_ROOT_DIR} CACHE PATH "Toolkit location." FORCE)
+-    set(CUDA_TOOLKIT_TARGET_DIR ${CUDA_TOOLKIT_ROOT_DIR})
+   endif()
+   unset(CUDA_TOOLKIT_ROOT_DIR_NVCC CACHE)
+ 
+@@ -709,46 +718,9 @@ if(NOT CUDA_TOOLKIT_ROOT_DIR AND NOT CMAKE_CROSSCOMPILING)
+   endif ()
+ endif ()
+ 
+-if(CMAKE_CROSSCOMPILING)
+-  SET (CUDA_TOOLKIT_ROOT $ENV{CUDA_TOOLKIT_ROOT})
+-  if(CMAKE_SYSTEM_PROCESSOR STREQUAL "armv7-a")
+-    # Support for NVPACK
+-    set (CUDA_TOOLKIT_TARGET_NAMES "armv7-linux-androideabi")
+-  elseif(CMAKE_SYSTEM_PROCESSOR MATCHES "arm")
+-    # Support for arm cross compilation
+-    set(CUDA_TOOLKIT_TARGET_NAMES "armv7-linux-gnueabihf")
+-  elseif(CMAKE_SYSTEM_PROCESSOR MATCHES "aarch64")
+-    # Support for aarch64 cross compilation
+-    if (ANDROID_ARCH_NAME STREQUAL "arm64")
+-      set(CUDA_TOOLKIT_TARGET_NAMES "aarch64-linux-androideabi")
+-    else()
+-      set(CUDA_TOOLKIT_TARGET_NAMES "aarch64-linux" "sbsa-linux")
+-    endif (ANDROID_ARCH_NAME STREQUAL "arm64")
+-  endif()
+-
+-  foreach(CUDA_TOOLKIT_TARGET_NAME IN LISTS CUDA_TOOLKIT_TARGET_NAMES)
+-    if (EXISTS "${CUDA_TOOLKIT_ROOT}/targets/${CUDA_TOOLKIT_TARGET_NAME}")
+-      set(CUDA_TOOLKIT_TARGET_DIR "${CUDA_TOOLKIT_ROOT}/targets/${CUDA_TOOLKIT_TARGET_NAME}" CACHE PATH "CUDA Toolkit target location.")
+-      SET (CUDA_TOOLKIT_ROOT_DIR ${CUDA_TOOLKIT_ROOT} CACHE PATH "Toolkit location." FORCE)
+-      mark_as_advanced(CUDA_TOOLKIT_TARGET_DIR)
+-      break()
+-    endif()
+-  endforeach()
+-
+-  # add known CUDA targetr root path to the set of directories we search for programs, libraries and headers
+-  set( CMAKE_FIND_ROOT_PATH "${CUDA_TOOLKIT_TARGET_DIR};${CMAKE_FIND_ROOT_PATH}")
+-  macro( cuda_find_host_program )
+-    if (COMMAND find_host_program)
+-      find_host_program( ${ARGN} )
+-    else()
+-      find_program( ${ARGN} )
+-    endif()
+-  endmacro()
+-else()
+-  # for non-cross-compile, find_host_program == find_program and CUDA_TOOLKIT_TARGET_DIR == CUDA_TOOLKIT_ROOT_DIR
+-  macro( cuda_find_host_program )
+-    find_program( ${ARGN} )
+-  endmacro()
++# Component archives have no targets/<arch> tree. Use Nix's normal header and
++# library searches, while preserving an explicitly supplied cross target prefix.
++if(NOT CMAKE_CROSSCOMPILING OR NOT CUDA_TOOLKIT_TARGET_DIR)
+   SET (CUDA_TOOLKIT_TARGET_DIR ${CUDA_TOOLKIT_ROOT_DIR})
+ endif()
+ 
+@@ -828,14 +800,13 @@ macro(cuda_find_library_local_first_with_path_ext _var _names _doc _path_ext )
+     DOC ${_doc}
+     NO_DEFAULT_PATH
+     )
+-  if (NOT CMAKE_CROSSCOMPILING)
+-    # Search default search paths, after we search our own set of paths.
+-    find_library(${_var}
+-      NAMES ${_names}
+-      PATHS "/usr/lib/nvidia-current"
+-      DOC ${_doc}
+-      )
+-  endif()
++  # Nix's CMake search paths contain HOST libraries during cross builds too.
++  # Do not restrict discovery to the compiler's own prefix.
++  find_library(${_var}
++    NAMES ${_names}
++    PATHS "/usr/lib/nvidia-current"
++    DOC ${_doc}
++    )
+ endmacro()
+ 
+ macro(cuda_find_library_local_first _var _names _doc)
diff --git a/pkgs/development/python-modules/torch/source/native-tools.nix b/pkgs/development/python-modules/torch/source/native-tools.nix
new file mode 100644
index 000000000000..4ae3e9d84239
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/native-tools.nix
@@ -0,0 +1,61 @@
+# Build generators from the same sources as the target libraries. In particular,
+# a newer system protoc may emit code incompatible with the vendored protobuf.
+{
+  stdenv,
+  cmake,
+  ninja,
+  src,
+}:
+{
+  sleef = stdenv.mkDerivation {
+    name = "torch-native-sleef-generators";
+    src = "${src}/third_party/sleef";
+    nativeBuildInputs = [
+      cmake
+      ninja
+    ];
+    cmakeFlags = [
+      "-DSLEEF_BUILD_TESTS=OFF"
+      "-DSLEEF_BUILD_DFT=OFF"
+      "-DSLEEF_BUILD_GNUABI_LIBS=OFF"
+      "-DSLEEF_DISABLE_OPENMP=ON"
+    ];
+    # Upstream has no aggregate target for these generators. Build them without
+    # building the native SLEEF libraries; the cross build supplies those.
+    ninjaFlags = [
+      "mkrename"
+      "mkrename_gnuabi"
+      "mkmasked_gnuabi"
+      "mkalias"
+      "mkdisp"
+    ];
+    installPhase = ''
+      runHook preInstall
+      mkdir -p "$out/bin"
+      cp bin/* "$out/bin/"
+      runHook postInstall
+    '';
+  };
+
+  protoc = stdenv.mkDerivation {
+    name = "torch-native-protoc";
+    src = "${src}/third_party/protobuf";
+    nativeBuildInputs = [
+      cmake
+      ninja
+    ];
+    cmakeDir = "../cmake";
+    cmakeFlags = [
+      "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+      "-Dprotobuf_BUILD_TESTS=OFF"
+      "-Dprotobuf_WITH_ZLIB=OFF"
+      "-Dprotobuf_BUILD_SHARED_LIBS=OFF"
+    ];
+    ninjaFlags = [ "protoc" ];
+    installPhase = ''
+      runHook preInstall
+      install -Dm755 protoc "$out/bin/protoc"
+      runHook postInstall
+    '';
+  };
+}
diff --git a/pkgs/development/python-modules/torch/tests/cpp-extension.nix b/pkgs/development/python-modules/torch/tests/cpp-extension.nix
index 0a8e82bd126a..a73fc1ab08f8 100644
--- a/pkgs/development/python-modules/torch/tests/cpp-extension.nix
+++ b/pkgs/development/python-modules/torch/tests/cpp-extension.nix
@@ -1,35 +1,40 @@
 {
-  runCommandWith,
-  stdenvNoCC,
+  cudaPackages,
+  lib,
+  pkgsHostHost,
   python,
-  writableTmpDirAsHomeHook,
+  torch,
 }:
 let
-  pythonEnv = python.withPackages (ps: [ ps.torch ]);
+  # Installed JIT tools execute on, and generate code for, the package's HOST.
+  runtimePkgs = cudaPackages.pkgs.pkgsHostHost;
+  cc = pkgsHostHost.targetPackages.stdenv.cc;
+  nvcc = runtimePkgs.cudaPackages.cuda_nvcc;
 in
-# No compiler or ninja in the environment: torch.utils.cpp_extension must find them on its own
-runCommandWith
-  {
-    name = "torch-cpp-extension-check";
-    stdenv = stdenvNoCC;
-    derivationArgs.nativeBuildInputs = [ writableTmpDirAsHomeHook ];
-  }
-  ''
-    unset CC CXX
-    export TORCH_EXTENSIONS_DIR="$TMPDIR/torch_extensions"
-
-    ${pythonEnv.interpreter} - <<'EOF'
-    import torch
-    from torch.utils.cpp_extension import load_inline
-
-    ext = load_inline(
-        name="add_one",
-        cpp_sources="torch::Tensor add_one(torch::Tensor x) { return x + 1; }",
-        functions=["add_one"],
-        verbose=True,
-    )
-    assert torch.equal(ext.add_one(torch.zeros(3)), torch.ones(3))
-    EOF
-
-    touch $out
-  ''
+(cudaPackages.writeGpuTestPython.override { python3Packages = python.pkgs; }) {
+  name = "torch-cpp-extension";
+  libraries = [ torch ];
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      cc
+      nvcc
+      runtimePkgs.ninja
+      runtimePkgs.bash
+    ])
+    "--set"
+    "CXX"
+    (lib.getExe' cc "${cc.targetPrefix}c++")
+    "--set"
+    "CUDA_HOME"
+    (toString (lib.getBin nvcc))
+    "--set-default"
+    "TORCH_CUDA_ARCH_LIST"
+    "native"
+    "--set-default"
+    "MAX_JOBS"
+    "2"
+  ];
+} (builtins.readFile ./cpp-extension.py)
diff --git a/pkgs/development/python-modules/torch/tests/cpp-extension.py b/pkgs/development/python-modules/torch/tests/cpp-extension.py
new file mode 100644
index 000000000000..c6736c714440
--- /dev/null
+++ b/pkgs/development/python-modules/torch/tests/cpp-extension.py
@@ -0,0 +1,52 @@
+import os
+from pathlib import Path
+import tempfile
+
+# Exercise the installed consumer interface, without stdenv's search flags.
+for name in list(os.environ):
+    if name.startswith("NIX_") or name in {
+        "CC", "CFLAGS", "CXXFLAGS", "CPPFLAGS", "LDFLAGS", "CPATH", "C_INCLUDE_PATH",
+        "CPLUS_INCLUDE_PATH", "LIBRARY_PATH", "CUDA_INC_PATH", "CUDNN_HOME",
+        "NVCC_PREPEND_FLAGS", "NVCC_APPEND_FLAGS",
+    }:
+        del os.environ[name]
+
+import torch
+from torch.utils.cpp_extension import load
+
+with tempfile.TemporaryDirectory(prefix="torch-cpp-extension-") as directory:
+    root = Path(directory)
+    (root / "binding.cpp").write_text(r"""
+#include <pybind11/pybind11.h>
+#include <ATen/cuda/CUDAContext.h>
+#include <cstdint>
+extern "C" int saxpy_launch(float*, const float*, int);
+PYBIND11_MODULE(TORCH_EXTENSION_NAME, module) {
+  module.def("run", [](std::uintptr_t y, std::uintptr_t x, int n) {
+    return saxpy_launch(reinterpret_cast<float*>(y), reinterpret_cast<const float*>(x), n);
+  });
+}
+""")
+    (root / "saxpy.cu").write_text(r"""
+#include <cuda_runtime.h>
+__global__ void saxpy(float* y, const float* x, int n) {
+  int i = blockIdx.x * blockDim.x + threadIdx.x;
+  if (i < n) y[i] = 2.0f * x[i] + y[i];
+}
+extern "C" int saxpy_launch(float* y, const float* x, int n) {
+  saxpy<<<(n + 255) / 256, 256>>>(y, x, n);
+  return static_cast<int>(cudaGetLastError());
+}
+""")
+    module = load(
+        name="torch_cpp_extension_saxpy",
+        sources=[str(root / "binding.cpp"), str(root / "saxpy.cu")],
+        build_directory=str(root),
+        verbose=True,
+    )
+    x = torch.arange(1024, device="cuda", dtype=torch.float32)
+    y = torch.full_like(x, 3.0)
+    assert module.run(y.data_ptr(), x.data_ptr(), x.numel()) == 0
+    torch.cuda.synchronize()
+    torch.testing.assert_close(y, 2 * x + 3, atol=0, rtol=0)
+    print(f"Ordinary C++/CUDA extension passed on {torch.cuda.get_device_name()}")
diff --git a/pkgs/development/python-modules/torch/tests/cpu-cpp-extension.nix b/pkgs/development/python-modules/torch/tests/cpu-cpp-extension.nix
new file mode 100644
index 000000000000..0a8e82bd126a
--- /dev/null
+++ b/pkgs/development/python-modules/torch/tests/cpu-cpp-extension.nix
@@ -0,0 +1,35 @@
+{
+  runCommandWith,
+  stdenvNoCC,
+  python,
+  writableTmpDirAsHomeHook,
+}:
+let
+  pythonEnv = python.withPackages (ps: [ ps.torch ]);
+in
+# No compiler or ninja in the environment: torch.utils.cpp_extension must find them on its own
+runCommandWith
+  {
+    name = "torch-cpp-extension-check";
+    stdenv = stdenvNoCC;
+    derivationArgs.nativeBuildInputs = [ writableTmpDirAsHomeHook ];
+  }
+  ''
+    unset CC CXX
+    export TORCH_EXTENSIONS_DIR="$TMPDIR/torch_extensions"
+
+    ${pythonEnv.interpreter} - <<'EOF'
+    import torch
+    from torch.utils.cpp_extension import load_inline
+
+    ext = load_inline(
+        name="add_one",
+        cpp_sources="torch::Tensor add_one(torch::Tensor x) { return x + 1; }",
+        functions=["add_one"],
+        verbose=True,
+    )
+    assert torch.equal(ext.add_one(torch.zeros(3)), torch.ones(3))
+    EOF
+
+    touch $out
+  ''
diff --git a/pkgs/development/python-modules/torch/tests/cpu-dot.py b/pkgs/development/python-modules/torch/tests/cpu-dot.py
new file mode 100644
index 000000000000..7e31faf55cd7
--- /dev/null
+++ b/pkgs/development/python-modules/torch/tests/cpu-dot.py
@@ -0,0 +1,30 @@
+"""Check the installed Torch BLAS selection, including strided/conjugate inputs.
+
+Run directly with the Python environment under review, outside setup hooks.
+"""
+
+import json
+import torch
+
+
+def cpu_dot():
+    cases = 0
+    for dtype in (torch.float32, torch.float64, torch.complex64, torch.complex128):
+        values = torch.arange(1, 18, dtype=torch.float64).to(dtype)
+        if dtype.is_complex:
+            values = values + 0.25j * values.flip(0)
+        for lhs, rhs in (
+            (values, values),
+            (values[::2], values.flip(0)[::2]),
+            (values.conj(), values),
+        ):
+            torch.testing.assert_close(torch.dot(lhs, rhs), (lhs * rhs).sum())
+            torch.testing.assert_close(torch.vdot(lhs, rhs), (lhs.conj() * rhs).sum())
+            cases += 2
+    return {"passed": True, "cases": cases}
+
+
+if __name__ == "__main__":
+    torch.set_num_threads(2)
+    print(json.dumps({"torch": torch.__version__, "torch_path": torch.__file__,
+                      "cuda": torch.version.cuda, **cpu_dot()}, indent=2))
diff --git a/pkgs/development/python-modules/torch/tests/cuda-architectures.nix b/pkgs/development/python-modules/torch/tests/cuda-architectures.nix
new file mode 100644
index 000000000000..857782cdd493
--- /dev/null
+++ b/pkgs/development/python-modules/torch/tests/cuda-architectures.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  callPackage,
+  runCommand,
+  cmake,
+  cudaPackages,
+  src,
+}:
+let
+  # Exercise the recipe's default selection without building another Torch.
+  mixed = callPackage ../source {
+    cudaSupport = true;
+    gpuTargets = [ ];
+    cudaPackages = cudaPackages.overrideScope (
+      _: prev: {
+        flags = prev.flags // {
+          cudaCapabilities = [
+            "8.9"
+            "10.0f"
+          ];
+        };
+      }
+    );
+  };
+  explicit = mixed.override { gpuTargets = [ "8.9+PTX" ]; };
+in
+assert
+  mixed.cudaCapabilities == [
+    "8.9"
+    "10.0f"
+  ];
+assert mixed.gpuTargetString == "8.9;10.0f";
+assert lib.hasInfix ''export TORCH_CUDA_ARCH_LIST="8.9;10.0f"'' mixed.preConfigure;
+assert explicit.gpuTargetString == "8.9+PTX";
+runCommand "torch-cuda-architectures"
+  {
+    nativeBuildInputs = [
+      cmake
+      cudaPackages.cuda_nvcc
+      cudaPackages.cuda_cuobjdump
+    ];
+    strictDeps = true;
+  }
+  ''
+    cat > architectures.cmake <<'EOF'
+    set(CUDA_VERSION "${cudaPackages.cudaMajorMinorVersion}")
+    include("${src}/cmake/Modules_CUDA_fix/upstream/FindCUDA/select_compute_arch.cmake")
+    CUDA_SELECT_NVCC_ARCH_FLAGS(flags "$ENV{TORCH_CUDA_ARCH_LIST}")
+    list(JOIN flags "\n" flags)
+    file(WRITE flags.rsp "''${flags}\n")
+    EOF
+    echo 'extern "C" __global__ void kernel() {}' > kernel.cu
+
+    export TORCH_CUDA_ARCH_LIST=${lib.escapeShellArg mixed.gpuTargetString}
+    cmake -P architectures.cmake
+    nvcc --fatbin --options-file flags.rsp kernel.cu -o mixed.fatbin
+    cuobjdump --dump-elf mixed.fatbin > mixed.elf
+    grep -Fx 'arch = sm_89' mixed.elf
+    grep -Fx 'arch = sm_100f' mixed.elf
+
+    export TORCH_CUDA_ARCH_LIST=${lib.escapeShellArg explicit.gpuTargetString}
+    cmake -P architectures.cmake
+    nvcc --fatbin --options-file flags.rsp kernel.cu -o explicit.fatbin
+    cuobjdump --list-ptx explicit.fatbin > explicit.list
+    grep -F 'sm_89' explicit.list
+
+    export TORCH_CUDA_ARCH_LIST=not-an-architecture
+    if cmake -P architectures.cmake > malformed.log 2>&1; then
+      echo 'CMake accepted a malformed architecture' >&2
+      exit 1
+    fi
+    grep -F 'Unknown CUDA Architecture Name' malformed.log
+
+    export TORCH_CUDA_ARCH_LIST=99.9
+    cmake -P architectures.cmake
+    if nvcc --fatbin --options-file flags.rsp kernel.cu -o unsupported.fatbin > unsupported.log 2>&1; then
+      echo 'NVCC accepted an unsupported architecture' >&2
+      exit 1
+    fi
+    grep -F "Unsupported gpu architecture 'compute_999'" unsupported.log
+    mkdir -p "$out"
+    cp mixed.{fatbin,elf} explicit.{fatbin,list} malformed.log unsupported.log "$out/"
+  ''
diff --git a/pkgs/development/python-modules/torch/tests/default.nix b/pkgs/development/python-modules/torch/tests/default.nix
index 0ece3b7e31eb..2ee19cb4b799 100644
--- a/pkgs/development/python-modules/torch/tests/default.nix
+++ b/pkgs/development/python-modules/torch/tests/default.nix
@@ -49,7 +49,7 @@ in
   inherit tester-compileCpu;
   compileCpu = tester-compileCpu.gpuCheck;
 
-  cpp-extension = callPackage ./cpp-extension.nix { };
+  cpp-extension = callPackage ./cpu-cpp-extension.nix { };
 
   mnist-example = callPackage ./mnist-example { };
 
