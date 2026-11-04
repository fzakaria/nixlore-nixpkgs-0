From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.cuda-bindings: add CUDA 13.5 support
Date: Wed, 04 Nov 2026 17:06:55 +0000
Message-ID: <583239.patch.e52cd02d97f0@nixpkgs.nixlore.dev>
In-Reply-To: <583239@nixpkgs.nixlore.dev>
References: <583239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583239/commits/e52cd02d97f0651ea4d4ab8e9fe9258a3b29621a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No 13.5 release yet
---
 .../python-modules/cuda-bindings/13_5.nix     |  71 ++++++
 .../python-modules/cuda-bindings/default.nix  |  17 +-
 .../patch-nvidia-libs-paths_13_5.patch        | 231 ++++++++++++++++++
 3 files changed, 312 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/python-modules/cuda-bindings/13_5.nix
 create mode 100644 pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_5.patch

diff --git a/pkgs/development/python-modules/cuda-bindings/13_5.nix b/pkgs/development/python-modules/cuda-bindings/13_5.nix
new file mode 100644
index 000000000000..2923c76016bd
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-bindings/13_5.nix
@@ -0,0 +1,71 @@
+{
+  replaceVars,
+  cudaLibPaths,
+}:
+{
+  version = "13.5.0";
+  # The CUDA 13 bindings moved to their own source root in 13.5
+  # https://github.com/NVIDIA/cuda-python/pull/3147
+  sourceDir = "cuda_bindings_13";
+  sourceHash = "sha256-9cQS4WFXkR4BynrfdPaeG3+oFd4DPMJt3E+zPyTixJQ=";
+
+  nvidiaLibsPatch = replaceVars ./patch-nvidia-libs-paths_13_5.patch {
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
+  disabledTestPaths = [
+    # Tests the build backend from the source tree, which preCheck removes, causing:
+    #   FileNotFoundError: [Errno 2] No such file or directory: '.../cuda/bindings/cydriver.pxd'
+    # Its Cython cache tests also fail in the sandbox (AssertionError: warm run should hit cache)
+    "tests/test_build_hooks.py"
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
index b74e686f16d7..f3f449d0155e 100644
--- a/pkgs/development/python-modules/cuda-bindings/default.nix
+++ b/pkgs/development/python-modules/cuda-bindings/default.nix
@@ -69,6 +69,7 @@ let
       "13.2" = import ./13_2.nix args;
       "13.3" = import ./13_3.nix args;
       "13.4" = import ./13_4.nix args;
+      "13.5" = import ./13_5.nix args;
     }
     .${cudaVersion} or (throw "Unsupported cuda-bindings version: ${cudaVersion}");
 
@@ -103,7 +104,7 @@ buildPythonPackage (finalAttrs: {
     versionSpecificAttrs.nvidiaLibsPatch
   ];
 
-  sourceRoot = "${finalAttrs.src.name}/cuda_bindings";
+  sourceRoot = "${finalAttrs.src.name}/${versionSpecificAttrs.sourceDir or "cuda_bindings"}";
 
   postPatch =
     # Since 13.4, libcuda is loaded from driver_linux.pyx, handled by nvidiaLibsPatch
@@ -211,12 +212,14 @@ buildPythonPackage (finalAttrs: {
     "tests/"
   ];
 
-  disabledTestPaths = lib.optionals (cudaOlder "13.0") [
-    # The current driver shipped in NixOS (590.48.01) advertises CUDA 13.1, causing the following
-    # error:
-    # cuda.bindings._internal.utils.NotSupportedError: only CUDA 12 driver is supported
-    "tests/test_nvjitlink.py"
-  ];
+  disabledTestPaths =
+    lib.optionals (cudaOlder "13.0") [
+      # The current driver shipped in NixOS (590.48.01) advertises CUDA 13.1, causing the following
+      # error:
+      # cuda.bindings._internal.utils.NotSupportedError: only CUDA 12 driver is supported
+      "tests/test_nvjitlink.py"
+    ]
+    ++ (versionSpecificAttrs.disabledTestPaths or [ ]);
 
   disabledTests = versionSpecificAttrs.disabledTests or [ ];
 
diff --git a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_5.patch b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_5.patch
new file mode 100644
index 000000000000..add4eda3eb02
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_5.patch
@@ -0,0 +1,231 @@
+diff --git a/cuda_bindings_13/cuda/bindings/_internal/cudla_linux.pyx b/cuda_bindings_13/cuda/bindings/_internal/cudla_linux.pyx
+index 461464febfd..9504b5edb2a 100644
+--- a/cuda_bindings_13/cuda/bindings/_internal/cudla_linux.pyx
++++ b/cuda_bindings_13/cuda/bindings/_internal/cudla_linux.pyx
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
+diff --git a/cuda_bindings_13/cuda/bindings/_internal/cufile_linux.pyx b/cuda_bindings_13/cuda/bindings/_internal/cufile_linux.pyx
+index 6f5f8835407..d757fbd566c 100644
+--- a/cuda_bindings_13/cuda/bindings/_internal/cufile_linux.pyx
++++ b/cuda_bindings_13/cuda/bindings/_internal/cufile_linux.pyx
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
+diff --git a/cuda_bindings_13/cuda/bindings/_internal/driver_linux.pyx b/cuda_bindings_13/cuda/bindings/_internal/driver_linux.pyx
+index a1a4472fe91..965d1bae5da 100644
+--- a/cuda_bindings_13/cuda/bindings/_internal/driver_linux.pyx
++++ b/cuda_bindings_13/cuda/bindings/_internal/driver_linux.pyx
+@@ -59,7 +59,7 @@ cdef object _cyb_symbol_lock = _cyb_threading.Lock()
+ from libc.stdint cimport uintptr_t
+ 
+ from .utils import FunctionNotFoundError, NotSupportedError
+-from cuda.pathfinder import load_nvidia_dynamic_lib
++from ctypes import CDLL
+ 
+ 
+ ###############################################################################
+@@ -3799,7 +3799,13 @@ cpdef _inspect_function_pointer(str name):
+ 
+ 
+ cdef void* load_library() except* with gil:
+-    cdef uintptr_t handle = load_nvidia_dynamic_lib("cuda")._handle_uint
++    # Search like the dynamic linker would for a library with the driver link in its RUNPATH: LD_LIBRARY_PATH
++    # first (e.g. a host driver exposed by nixglhost or a container runtime), then the configured path.
++    cdef uintptr_t handle
++    try:
++        handle = CDLL("libcuda.so.1")._handle
++    except OSError:
++        handle = CDLL("@libcuda@/libcuda.so.1")._handle
+     return <void*>handle
+ 
+ 
+diff --git a/cuda_bindings_13/cuda/bindings/_internal/nvfatbin_linux.pyx b/cuda_bindings_13/cuda/bindings/_internal/nvfatbin_linux.pyx
+index b8bfa45c994..e2f3855689b 100644
+--- a/cuda_bindings_13/cuda/bindings/_internal/nvfatbin_linux.pyx
++++ b/cuda_bindings_13/cuda/bindings/_internal/nvfatbin_linux.pyx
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
+diff --git a/cuda_bindings_13/cuda/bindings/_internal/nvjitlink_linux.pyx b/cuda_bindings_13/cuda/bindings/_internal/nvjitlink_linux.pyx
+index e111a388264..a0cf60ec055 100644
+--- a/cuda_bindings_13/cuda/bindings/_internal/nvjitlink_linux.pyx
++++ b/cuda_bindings_13/cuda/bindings/_internal/nvjitlink_linux.pyx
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
+diff --git a/cuda_bindings_13/cuda/bindings/_internal/nvml_linux.pyx b/cuda_bindings_13/cuda/bindings/_internal/nvml_linux.pyx
+index 2bf77971953..0c9d2d98d99 100644
+--- a/cuda_bindings_13/cuda/bindings/_internal/nvml_linux.pyx
++++ b/cuda_bindings_13/cuda/bindings/_internal/nvml_linux.pyx
+@@ -57,7 +57,7 @@ cdef object _cyb_symbol_lock = _cyb_threading.Lock()
+ from libc.stdint cimport uintptr_t
+ 
+ from .utils import FunctionNotFoundError, NotSupportedError
+-from cuda.pathfinder import load_nvidia_dynamic_lib
++from ctypes import CDLL
+ 
+ 
+ ###############################################################################
+@@ -4259,7 +4259,13 @@ cpdef _inspect_function_pointer(str name):
+ 
+ 
+ cdef void* load_library() except* with gil:
+-    cdef uintptr_t handle = load_nvidia_dynamic_lib("nvml")._handle_uint
++    # Search like the dynamic linker would for a library with the driver link in its RUNPATH: LD_LIBRARY_PATH
++    # first (e.g. a host driver exposed by nixglhost or a container runtime), then the configured path.
++    cdef uintptr_t handle
++    try:
++        handle = CDLL("libnvidia-ml.so.1")._handle
++    except OSError:
++        handle = CDLL("@libnvml@/lib/libnvidia-ml.so")._handle
+     return <void*>handle
+ 
+ 
+diff --git a/cuda_bindings_13/cuda/bindings/_internal/nvrtc_linux.pyx b/cuda_bindings_13/cuda/bindings/_internal/nvrtc_linux.pyx
+index 76605168771..76acdb48eb0 100644
+--- a/cuda_bindings_13/cuda/bindings/_internal/nvrtc_linux.pyx
++++ b/cuda_bindings_13/cuda/bindings/_internal/nvrtc_linux.pyx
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
+diff --git a/cuda_bindings_13/cuda/bindings/_internal/nvvm_linux.pyx b/cuda_bindings_13/cuda/bindings/_internal/nvvm_linux.pyx
+index 0e410e0618d..3773a20308f 100644
+--- a/cuda_bindings_13/cuda/bindings/_internal/nvvm_linux.pyx
++++ b/cuda_bindings_13/cuda/bindings/_internal/nvvm_linux.pyx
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
+diff --git a/cuda_bindings_13/cuda/bindings/_internal/runtime_linux.pyx b/cuda_bindings_13/cuda/bindings/_internal/runtime_linux.pyx
+index 0cbc3454ba2..6be8b7961e9 100644
+--- a/cuda_bindings_13/cuda/bindings/_internal/runtime_linux.pyx
++++ b/cuda_bindings_13/cuda/bindings/_internal/runtime_linux.pyx
+@@ -9,11 +9,19 @@ import os
+ 
+ from libc.stdint cimport uintptr_t
+ 
+-from cuda.pathfinder import load_nvidia_dynamic_lib
++from ctypes import CDLL
+ cimport cuda.bindings._lib.dlfcn as dlfcn
+ cimport cuda.bindings._internal.runtime_ptds as ptds
+ cimport cython
+ 
++try:
++    CDLL("libcuda.so.1")
++except OSError:
++    try:
++        CDLL("@libcuda@/libcuda.so.1")
++    except OSError:
++        pass
++
+ 
+ ###############################################################################
+ # Per-thread default stream dispatch
+@@ -50,14 +58,14 @@ include "../_lib/cyruntime/cyruntime.pxi"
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
