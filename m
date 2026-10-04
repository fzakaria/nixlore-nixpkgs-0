From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-bindings: add cuda 13.4 support
Date: Sun, 04 Oct 2026 10:20:08 +0000
Message-ID: <570116.patch.9e05e5d57748@nixpkgs.nixlore.dev>
In-Reply-To: <570116@nixpkgs.nixlore.dev>
References: <570116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570116/commits/9e05e5d577485d8ed14adb3e3d86912a3cc9e3de
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-assisted-by: Opus 5.5
---
 .../python-modules/cuda-bindings/13_4.nix     |  61 ++++++
 .../python-modules/cuda-bindings/default.nix  |  74 ++++---
 .../patch-nvidia-libs-paths_13_4.patch        | 207 ++++++++++++++++++
 3 files changed, 315 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/development/python-modules/cuda-bindings/13_4.nix
 create mode 100644 pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_4.patch

diff --git a/pkgs/development/python-modules/cuda-bindings/13_4.nix b/pkgs/development/python-modules/cuda-bindings/13_4.nix
new file mode 100644
index 000000000000..2f9be95c805e
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-bindings/13_4.nix
@@ -0,0 +1,61 @@
+{
+  replaceVars,
+  cudaLibPaths,
+}:
+{
+  version = "13.4.3";
+  sourceHash = "sha256-U6n4qBnL3Nvd6BuTqeshpkLh9alPlkbuyuaJR3J/UPk=";
+
+  nvidiaLibsPatch = replaceVars ./patch-nvidia-libs-paths_13_4.patch {
+    inherit (cudaLibPaths)
+      libcuda
+      libcudart
+      libcudla
+      libcufile
+      libnvfatbin
+      libnvjitlink
+      libnvml
+      libnvrtc
+      libnvvm
+      ;
+  };
+
+  # Remove cuda-pathfinder from build-system requirements
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        '"cuda-pathfinder>=1.5",' \
+        ""
+  '';
+
+  pythonImportsCheck = [
+    "cuda.bindings.cudla"
+    "cuda.bindings.nvfatbin"
+    "cuda.bindings.nvml"
+  ];
+
+  disabledTests = [
+    # Requires GPU discovery support not available in the test environment
+    "test_discover_gpus"
+
+    # sysfs cpu topology is not available in the sandbox, causing:
+    #   cuda.bindings.nvml.UnknownError: Unknown Error
+    #   hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
+    "test_device_get_cpu_affinity_within_scope"
+    "test_device_get_memory_affinity"
+
+    # Requires the nvidia_fs kernel module (GPUDirect Storage), causing:
+    #   cuda.bindings.cufile.cuFileError: NVFS_SETUP_ERROR (5033): NVFS driver initialization error
+    "test_buf_register_already_registered"
+    "test_buf_register_host_memory"
+    "test_buf_register_invalid_flags"
+    "test_buf_register_large_buffer"
+    "test_buf_register_multiple_buffers"
+    "test_buf_register_simple"
+    "test_get_bar_size_in_kb"
+    "test_get_parameter_min_max_value"
+    "test_set_parameter_posix_pool_slab_array"
+    "test_set_stats_level"
+    "test_stats_start_stop"
+  ];
+}
diff --git a/pkgs/development/python-modules/cuda-bindings/default.nix b/pkgs/development/python-modules/cuda-bindings/default.nix
index 1340bd4899e5..af6d29b6c9db 100644
--- a/pkgs/development/python-modules/cuda-bindings/default.nix
+++ b/pkgs/development/python-modules/cuda-bindings/default.nix
@@ -8,10 +8,10 @@
 
   # build-system
   cython,
-  pyclibrary,
   setuptools,
   setuptools-scm,
   cuda-pathfinder,
+  pyclibrary,
 
   # env
   symlinkJoin,
@@ -31,20 +31,35 @@
 let
   cudaVersion = cudaPackages.cudaMajorMinorVersion;
 
+  cudaLibPaths = {
+    libcuda =
+      # Use cuda_compat to provide libcuda.so on pre-Thor Jetsons
+      if (cudaPackages.cuda_compat.meta.available or false) then
+        cudaPackages.cuda_compat
+
+      # Else, use the host CUDA driver library
+      else
+        addDriverRunpath.driverLink;
+    libcudart = lib.getLib cudaPackages.cuda_cudart;
+    # libcudla is only available on Xavier and Orin Jetson devices
+    libcudla =
+      if (cudaPackages.libcudla.meta.available or false) then
+        "${lib.getLib cudaPackages.libcudla}/lib/libcudla.so"
+      else
+        "libcudla.so";
+    libcufile = lib.getLib cudaPackages.libcufile;
+    libnvfatbin = lib.getLib cudaPackages.libnvfatbin;
+    libnvjitlink = lib.getLib cudaPackages.libnvjitlink;
+    libnvml = addDriverRunpath.driverLink;
+    libnvrtc = lib.getLib cudaPackages.cuda_nvrtc;
+    libnvvm =
+      if cudaOlder "13.0" then "${cudaPackages.cuda_nvcc}/nvvm" else lib.getLib cudaPackages.libnvvm;
+  };
+
   versionSpecificAttrs =
     let
       args = {
-        inherit replaceVars;
-        cudaLibPaths = {
-          libcudart = lib.getLib cudaPackages.cuda_cudart;
-          libcufile = lib.getLib cudaPackages.libcufile;
-          libnvfatbin = lib.getLib cudaPackages.libnvfatbin;
-          libnvjitlink = lib.getLib cudaPackages.libnvjitlink;
-          libnvml = addDriverRunpath.driverLink;
-          libnvrtc = lib.getLib cudaPackages.cuda_nvrtc;
-          libnvvm =
-            if cudaOlder "13.0" then "${cudaPackages.cuda_nvcc}/nvvm" else lib.getLib cudaPackages.libnvvm;
-        };
+        inherit replaceVars cudaLibPaths;
       };
     in
     {
@@ -55,6 +70,7 @@ let
       "13.1" = import ./13_1.nix args;
       "13.2" = import ./13_2.nix args;
       "13.3" = import ./13_3.nix args;
+      "13.4" = import ./13_4.nix args;
     }
     .${cudaVersion} or (throw "Unsupported cuda-bindings version: ${cudaVersion}");
 
@@ -83,26 +99,17 @@ buildPythonPackage (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/cuda_bindings";
 
   postPatch =
-    let
-      libCudaPath =
-        # Use cuda_compat to provide libcuda.so on pre-Thor Jetsons
-        if (cudaPackages.cuda_compat.meta.available or false) then
-          cudaPackages.cuda_compat
-
-        # Else, use the host CUDA driver library
-        else
-          addDriverRunpath.driverLink;
-    in
-    ''
+    # Since 13.4, libcuda is loaded from driver_linux.pyx, handled by nvidiaLibsPatch
+    lib.optionalString (cudaOlder "13.4") ''
       substituteInPlace cuda/bindings/_internal/nvjitlink_linux.pyx \
         --replace-fail \
           "handle = dlopen('libcuda.so.1'" \
-          "handle = dlopen('${libCudaPath}/lib/libcuda.so.1'"
+          "handle = dlopen('${cudaLibPaths.libcuda}/lib/libcuda.so.1'"
 
       substituteInPlace cuda/bindings/_bindings/cydriver.pyx.in \
         --replace-fail \
           "path = 'libcuda.so.1'" \
-          "path = '${libCudaPath}/lib/libcuda.so.1'"
+          "path = '${cudaLibPaths.libcuda}/lib/libcuda.so.1'"
     ''
     + (versionSpecificAttrs.postPatch or "");
 
@@ -112,15 +119,22 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [
     cython
-    pyclibrary
     setuptools
     setuptools-scm
   ]
   ++ lib.optionals (cudaAtLeast "13.3") [
     cuda-pathfinder
+  ]
+  # Since 13.4, bindings are pre-generated and headers are no longer parsed at build time
+  ++ lib.optionals (cudaOlder "13.4") [
+    pyclibrary
   ];
 
   env = {
+    # Cython compresses string constants by default, hiding the hardcoded library store paths from
+    # nix's reference scanner (they would be missing from the runtime closure)
+    NIX_CFLAGS_COMPILE = "-DCYTHON_COMPRESS_STRINGS=0";
+
     CUDA_HOME = symlinkJoin {
       name = "cuda-redist";
       paths = with cudaPackages; [
@@ -202,7 +216,13 @@ buildPythonPackage (finalAttrs: {
     description = "Standard set of low-level interfaces, providing access to the CUDA host APIs from Python";
     homepage = "https://github.com/NVIDIA/cuda-python/tree/main/cuda_bindings";
     changelog = "https://nvidia.github.io/cuda-python/cuda-bindings/latest/release/${finalAttrs.version}-notes.html";
-    license = lib.licenses.unfreeRedistributable; # NVIDIA Proprietary Software
+    license =
+      # Relicensed from the NVIDIA Software License to Apache-2.0 in 13.4
+      if cudaAtLeast "13.4" then
+        lib.licenses.asl20
+      # NVIDIA Proprietary Software
+      else
+        lib.licenses.unfreeRedistributable;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
 })
diff --git a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_4.patch b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_4.patch
new file mode 100644
index 000000000000..6beba770d85c
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_4.patch
@@ -0,0 +1,207 @@
+diff --git a/cuda_bindings/cuda/bindings/_internal/cudla_linux.pyx b/cuda_bindings/cuda/bindings/_internal/cudla_linux.pyx
+index b9cbb73a32e..e46890c24ec 100644
+--- a/cuda_bindings/cuda/bindings/_internal/cudla_linux.pyx
++++ b/cuda_bindings/cuda/bindings/_internal/cudla_linux.pyx
+@@ -61,7 +61,7 @@ cdef object _cyb_symbol_lock = _cyb_threading.Lock()
+ from libc.stdint cimport uintptr_t
+ 
+ from .utils import FunctionNotFoundError, NotSupportedError
+-from cuda.pathfinder import load_nvidia_dynamic_lib
++from ctypes import CDLL
+ 
+ 
+ ###############################################################################
+@@ -248,7 +248,7 @@ cpdef _inspect_function_pointer(str name):
+ 
+ 
+ cdef void* load_library() except* with gil:
+-    cdef uintptr_t handle = load_nvidia_dynamic_lib("cudla")._handle_uint
++    cdef uintptr_t handle = CDLL("@libcudla@")._handle
+     return <void*>handle
+ 
+ 
+diff --git a/cuda_bindings/cuda/bindings/_internal/cufile_linux.pyx b/cuda_bindings/cuda/bindings/_internal/cufile_linux.pyx
+index 03864ddd836..4e2a705a2ae 100644
+--- a/cuda_bindings/cuda/bindings/_internal/cufile_linux.pyx
++++ b/cuda_bindings/cuda/bindings/_internal/cufile_linux.pyx
+@@ -59,7 +59,7 @@ cdef object _cyb_symbol_lock = _cyb_threading.Lock()
+ from libc.stdint cimport uintptr_t
+ 
+ from .utils import FunctionNotFoundError, NotSupportedError
+-from cuda.pathfinder import load_nvidia_dynamic_lib
++from ctypes import CDLL
+ 
+ 
+ ###############################################################################
+@@ -599,7 +599,7 @@ cpdef _inspect_function_pointer(str name):
+ 
+ 
+ cdef void* load_library() except* with gil:
+-    cdef uintptr_t handle = load_nvidia_dynamic_lib("cufile")._handle_uint
++    cdef uintptr_t handle = CDLL("@libcufile@/lib/libcufile.so")._handle
+     return <void*>handle
+ 
+ 
+diff --git a/cuda_bindings/cuda/bindings/_internal/driver_linux.pyx b/cuda_bindings/cuda/bindings/_internal/driver_linux.pyx
+index 6fc1ca20c77..2dde8001e9f 100644
+--- a/cuda_bindings/cuda/bindings/_internal/driver_linux.pyx
++++ b/cuda_bindings/cuda/bindings/_internal/driver_linux.pyx
+@@ -59,7 +59,7 @@ cdef object _cyb_symbol_lock = _cyb_threading.Lock()
+ from libc.stdint cimport uintptr_t
+ 
+ from .utils import FunctionNotFoundError, NotSupportedError
+-from cuda.pathfinder import load_nvidia_dynamic_lib
++from ctypes import CDLL
+ 
+ 
+ ###############################################################################
+@@ -3785,7 +3785,7 @@ cpdef _inspect_function_pointer(str name):
+ 
+ 
+ cdef void* load_library() except* with gil:
+-    cdef uintptr_t handle = load_nvidia_dynamic_lib("cuda")._handle_uint
++    cdef uintptr_t handle = CDLL("@libcuda@/lib/libcuda.so.1")._handle
+     return <void*>handle
+ 
+ 
+diff --git a/cuda_bindings/cuda/bindings/_internal/nvfatbin_linux.pyx b/cuda_bindings/cuda/bindings/_internal/nvfatbin_linux.pyx
+index 937878b5a15..78815032dc6 100644
+--- a/cuda_bindings/cuda/bindings/_internal/nvfatbin_linux.pyx
++++ b/cuda_bindings/cuda/bindings/_internal/nvfatbin_linux.pyx
+@@ -57,7 +57,7 @@ cdef object _cyb_symbol_lock = _cyb_threading.Lock()
+ from libc.stdint cimport uintptr_t
+ 
+ from .utils import FunctionNotFoundError, NotSupportedError
+-from cuda.pathfinder import load_nvidia_dynamic_lib
++from ctypes import CDLL
+ 
+ 
+ ###############################################################################
+@@ -233,7 +233,7 @@ cpdef _inspect_function_pointer(str name):
+ 
+ 
+ cdef void* load_library() except* with gil:
+-    cdef uintptr_t handle = load_nvidia_dynamic_lib("nvfatbin")._handle_uint
++    cdef uintptr_t handle = CDLL("@libnvfatbin@/lib/libnvfatbin.so")._handle
+     return <void*>handle
+ 
+ 
+diff --git a/cuda_bindings/cuda/bindings/_internal/nvjitlink_linux.pyx b/cuda_bindings/cuda/bindings/_internal/nvjitlink_linux.pyx
+index 4c21693caf7..72e9b920802 100644
+--- a/cuda_bindings/cuda/bindings/_internal/nvjitlink_linux.pyx
++++ b/cuda_bindings/cuda/bindings/_internal/nvjitlink_linux.pyx
+@@ -60,7 +60,7 @@ cdef object _cyb_symbol_lock = _cyb_threading.Lock()
+ from libc.stdint cimport uintptr_t
+ 
+ from .utils import FunctionNotFoundError, NotSupportedError
+-from cuda.pathfinder import load_nvidia_dynamic_lib
++from ctypes import CDLL
+ 
+ 
+ ###############################################################################
+@@ -280,7 +280,7 @@ cpdef _inspect_function_pointer(str name):
+ 
+ 
+ cdef void* load_library() except* with gil:
+-    cdef uintptr_t handle = load_nvidia_dynamic_lib("nvJitLink")._handle_uint
++    cdef uintptr_t handle = CDLL("@libnvjitlink@/lib/libnvJitLink.so")._handle
+     return <void*>handle
+ 
+ 
+diff --git a/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx b/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx
+index ab251a57fe1..ee16dc46525 100644
+--- a/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx
++++ b/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx
+@@ -57,7 +57,7 @@ cdef object _cyb_symbol_lock = _cyb_threading.Lock()
+ from libc.stdint cimport uintptr_t
+ 
+ from .utils import FunctionNotFoundError, NotSupportedError
+-from cuda.pathfinder import load_nvidia_dynamic_lib
++from ctypes import CDLL
+ 
+ 
+ ###############################################################################
+@@ -4171,7 +4171,7 @@ cpdef _inspect_function_pointer(str name):
+ 
+ 
+ cdef void* load_library() except* with gil:
+-    cdef uintptr_t handle = load_nvidia_dynamic_lib("nvml")._handle_uint
++    cdef uintptr_t handle = CDLL("@libnvml@/lib/libnvidia-ml.so")._handle
+     return <void*>handle
+ 
+ 
+diff --git a/cuda_bindings/cuda/bindings/_internal/nvrtc_linux.pyx b/cuda_bindings/cuda/bindings/_internal/nvrtc_linux.pyx
+index 861fc42e34b..c8ba57ce746 100644
+--- a/cuda_bindings/cuda/bindings/_internal/nvrtc_linux.pyx
++++ b/cuda_bindings/cuda/bindings/_internal/nvrtc_linux.pyx
+@@ -57,7 +57,7 @@ cdef object _cyb_symbol_lock = _cyb_threading.Lock()
+ from libc.stdint cimport uintptr_t
+ 
+ from .utils import FunctionNotFoundError, NotSupportedError
+-from cuda.pathfinder import load_nvidia_dynamic_lib
++from ctypes import CDLL
+ 
+ 
+ ###############################################################################
+@@ -420,7 +420,7 @@ cpdef _inspect_function_pointer(str name):
+ 
+ 
+ cdef void* load_library() except* with gil:
+-    cdef uintptr_t handle = load_nvidia_dynamic_lib("nvrtc")._handle_uint
++    cdef uintptr_t handle = CDLL("@libnvrtc@/lib/libnvrtc.so")._handle
+     return <void*>handle
+ 
+ 
+diff --git a/cuda_bindings/cuda/bindings/_internal/nvvm_linux.pyx b/cuda_bindings/cuda/bindings/_internal/nvvm_linux.pyx
+index 39329bc9b64..220577dbc4a 100644
+--- a/cuda_bindings/cuda/bindings/_internal/nvvm_linux.pyx
++++ b/cuda_bindings/cuda/bindings/_internal/nvvm_linux.pyx
+@@ -57,7 +57,7 @@ cdef object _cyb_symbol_lock = _cyb_threading.Lock()
+ from libc.stdint cimport uintptr_t
+ 
+ from .utils import FunctionNotFoundError, NotSupportedError
+-from cuda.pathfinder import load_nvidia_dynamic_lib
++from ctypes import CDLL
+ 
+ 
+ ###############################################################################
+@@ -255,7 +255,7 @@ cpdef _inspect_function_pointer(str name):
+ 
+ 
+ cdef void* load_library() except* with gil:
+-    cdef uintptr_t handle = load_nvidia_dynamic_lib("nvvm")._handle_uint
++    cdef uintptr_t handle = CDLL("@libnvvm@/lib/libnvvm.so")._handle
+     return <void*>handle
+ 
+ 
+diff --git a/cuda_bindings/cuda/bindings/_internal/runtime_linux.pyx b/cuda_bindings/cuda/bindings/_internal/runtime_linux.pyx
+index 1ae37127bd1..17e79e19041 100644
+--- a/cuda_bindings/cuda/bindings/_internal/runtime_linux.pyx
++++ b/cuda_bindings/cuda/bindings/_internal/runtime_linux.pyx
+@@ -9,7 +9,7 @@ import os
+ 
+ from libc.stdint cimport uintptr_t
+ 
+-from cuda.pathfinder import load_nvidia_dynamic_lib
++from ctypes import CDLL
+ cimport cuda.bindings._lib.dlfcn as dlfcn
+ cimport cuda.bindings._internal.runtime_ptds as ptds
+ cimport cython
+@@ -50,14 +50,14 @@ include "../_lib/cyruntime/cyruntime.pxi"
+ cdef cudaError_t _getLocalRuntimeVersion(int* runtimeVersion) except ?cudaErrorCallRequiresNewerDriver nogil:
+     # Load cudart dynamically to read its embedded version number.
+     with gil:
+-        loaded_dl = load_nvidia_dynamic_lib("cudart")
+-        handle = <void *><uintptr_t>loaded_dl._handle_uint
++        loaded_dl = CDLL("@libcudart@/lib/libcudart.so")
++        handle = <void *><uintptr_t>loaded_dl._handle
+ 
+     cdef void* __cudaRuntimeGetVersion = dlfcn.dlsym(handle, 'cudaRuntimeGetVersion')
+ 
+     if __cudaRuntimeGetVersion == NULL:
+         with gil:
+-            raise RuntimeError(f'Function "cudaRuntimeGetVersion" not found in {loaded_dl.abs_path}')
++            raise RuntimeError(f'Function "cudaRuntimeGetVersion" not found in {loaded_dl._name}')
+ 
+     # We explicitly do *NOT* cleanup the library handle here, acknowledging
+     # that, yes, the handle leaks. The reason is that there's a
