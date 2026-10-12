From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cuda-bindings: search LD_LIBRARY_PATH before the driver link
Date: Mon, 12 Oct 2026 20:10:03 +0000
Message-ID: <573342.patch.6254244afd87@nixpkgs.nixlore.dev>
In-Reply-To: <573342@nixpkgs.nixlore.dev>
References: <573342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573342/commits/6254244afd87957562791c07232f4b5fc201b6e2
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cuda-bindings loads libcuda and libnvidia-ml by absolute path from the
NixOS driver link. Unlike libraries that carry the driver link in their
RUNPATH, that ignores LD_LIBRARY_PATH, so on non-NixOS hosts where the
driver is exposed that way (nixglhost, container runtimes) every
cuda.bindings driver and NVML call fails. Packages that probe the GPU
through cuda.bindings then silently fall back: CUTLASS DSL, for one,
compiles for its default sm_100a and the kernels fail to launch with
cudaErrorNoKernelImageForDevice.

Try the soname first and fall back to the configured path, matching the
dynamic linker's order for RUNPATH-linked libraries. On NixOS the soname
lookup finds nothing and the driver link is used as before.

This affects NVML in the 12.9 and 13.1 through 13.4 patches, and libcuda
in the 13.4 patch only; earlier versions load libcuda by soname, which
the patches leave alone. 13.0 has no NVML module.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 .../patch-nvidia-libs-paths_12_9.patch        | 12 ++++--
 .../patch-nvidia-libs-paths_13_1.patch        | 11 ++++--
 .../patch-nvidia-libs-paths_13_2.patch        | 12 ++++--
 .../patch-nvidia-libs-paths_13_3.patch        | 12 ++++--
 .../patch-nvidia-libs-paths_13_4.patch        | 37 +++++++++++++------
 5 files changed, 61 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_12_9.patch b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_12_9.patch
index c16faa0305e7..708fc169f13c 100644
--- a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_12_9.patch
+++ b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_12_9.patch
@@ -65,7 +65,7 @@ index d676aac372..ed3c000566 100644
  
  
 diff --git a/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx b/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx
-index 51f6e8205b..233160cc24 100644
+index 51f6e8205b..1dd64a6d5e 100644
 --- a/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx
 +++ b/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx
 @@ -10,7 +10,7 @@ import threading
@@ -77,12 +77,18 @@ index 51f6e8205b..233160cc24 100644
  
  
  ###############################################################################
-@@ -414,7 +414,7 @@ cdef void* __nvmlGpuInstanceSetVgpuSchedulerState_v2 = NULL
+@@ -414,7 +414,13 @@ cdef void* __nvmlGpuInstanceSetVgpuSchedulerState_v2 = NULL
  
  
  cdef void* load_library() except* with gil:
 -    cdef uintptr_t handle = load_nvidia_dynamic_lib("nvml")._handle_uint
-+    cdef uintptr_t handle = CDLL("@libnvml@/lib/libnvidia-ml.so")._handle
++    # Search like the dynamic linker would for a library with the driver link in its RUNPATH: LD_LIBRARY_PATH
++    # first (e.g. a host driver exposed by nixglhost or a container runtime), then the configured path.
++    cdef uintptr_t handle
++    try:
++        handle = CDLL("libnvidia-ml.so.1")._handle
++    except OSError:
++        handle = CDLL("@libnvml@/lib/libnvidia-ml.so")._handle
      return <void*>handle
  
  
diff --git a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_1.patch b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_1.patch
index 0585ca7500ae..55d84df23405 100644
--- a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_1.patch
+++ b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_1.patch
@@ -30,7 +30,7 @@ index 608aebd1af..7f60917f71 100644
          # Load function
          {{if 'nvrtcGetErrorString' in found_functions}}
 diff --git a/cuda_bindings/cuda/bindings/_internal/_nvml_linux.pyx b/cuda_bindings/cuda/bindings/_internal/_nvml_linux.pyx
-index 1622cc82aa..ddff5dad75 100644
+index 1622cc82aa..36eba31d32 100644
 --- a/cuda_bindings/cuda/bindings/_internal/_nvml_linux.pyx
 +++ b/cuda_bindings/cuda/bindings/_internal/_nvml_linux.pyx
 @@ -10,7 +10,7 @@ import threading
@@ -42,12 +42,17 @@ index 1622cc82aa..ddff5dad75 100644
  
  
  ###############################################################################
-@@ -410,7 +410,7 @@ cdef void* __nvmlDeviceGetSramUniqueUncorrectedEccErrorCounts = NULL
+@@ -410,7 +410,12 @@ cdef void* __nvmlDeviceGetSramUniqueUncorrectedEccErrorCounts = NULL
  
  
  cdef void* load_library() except* with gil:
 -    return dlopen("libnvidia-ml.so.1", RTLD_NOW | RTLD_GLOBAL)
-+    return dlopen("@libnvml@/lib/libnvidia-ml.so.1", RTLD_NOW | RTLD_GLOBAL)
++    # Search like the dynamic linker would for a library with the driver link in its RUNPATH: LD_LIBRARY_PATH
++    # first (e.g. a host driver exposed by nixglhost or a container runtime), then the configured path.
++    cdef void* handle = dlopen("libnvidia-ml.so.1", RTLD_NOW | RTLD_GLOBAL)
++    if handle == NULL:
++        handle = dlopen("@libnvml@/lib/libnvidia-ml.so.1", RTLD_NOW | RTLD_GLOBAL)
++    return handle
  
  
  cdef int _init_nvml() except -1 nogil:
diff --git a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_2.patch b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_2.patch
index f0cabbad67d5..6e024bb87b06 100644
--- a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_2.patch
+++ b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_2.patch
@@ -96,7 +96,7 @@ index d676aac372..ed3c000566 100644
  
  
 diff --git a/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx b/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx
-index 28f0919423..852f75e46d 100644
+index 28f0919423..e53f359ca7 100644
 --- a/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx
 +++ b/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx
 @@ -10,7 +10,7 @@ import threading
@@ -108,12 +108,18 @@ index 28f0919423..852f75e46d 100644
  
  
  ###############################################################################
-@@ -406,7 +406,7 @@ cdef void* __nvmlDeviceSetRusdSettings_v1 = NULL
+@@ -406,7 +406,13 @@ cdef void* __nvmlDeviceSetRusdSettings_v1 = NULL
  
  
  cdef void* load_library() except* with gil:
 -    cdef uintptr_t handle = load_nvidia_dynamic_lib("nvml")._handle_uint
-+    cdef uintptr_t handle = CDLL("@libnvml@/lib/libnvidia-ml.so")._handle
++    # Search like the dynamic linker would for a library with the driver link in its RUNPATH: LD_LIBRARY_PATH
++    # first (e.g. a host driver exposed by nixglhost or a container runtime), then the configured path.
++    cdef uintptr_t handle
++    try:
++        handle = CDLL("libnvidia-ml.so.1")._handle
++    except OSError:
++        handle = CDLL("@libnvml@/lib/libnvidia-ml.so")._handle
      return <void*>handle
  
  
diff --git a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_3.patch b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_3.patch
index ed818e9f8da2..e336da2864be 100644
--- a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_3.patch
+++ b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_3.patch
@@ -65,7 +65,7 @@ index 34ad6b5f0c..dc20de43a7 100644
  
  
 diff --git a/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx b/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx
-index 825931d756..77004f360c 100644
+index 825931d756..3bb4459c0b 100644
 --- a/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx
 +++ b/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx
 @@ -10,7 +10,7 @@ import threading
@@ -77,12 +77,18 @@ index 825931d756..77004f360c 100644
  
  
  ###############################################################################
-@@ -414,7 +414,7 @@ cdef void* __nvmlGpuInstanceSetVgpuSchedulerState_v2 = NULL
+@@ -414,7 +414,13 @@ cdef void* __nvmlGpuInstanceSetVgpuSchedulerState_v2 = NULL
  
  
  cdef void* load_library() except* with gil:
 -    cdef uintptr_t handle = load_nvidia_dynamic_lib("nvml")._handle_uint
-+    cdef uintptr_t handle = CDLL("@libnvml@/lib/libnvidia-ml.so")._handle
++    # Search like the dynamic linker would for a library with the driver link in its RUNPATH: LD_LIBRARY_PATH
++    # first (e.g. a host driver exposed by nixglhost or a container runtime), then the configured path.
++    cdef uintptr_t handle
++    try:
++        handle = CDLL("libnvidia-ml.so.1")._handle
++    except OSError:
++        handle = CDLL("@libnvml@/lib/libnvidia-ml.so")._handle
      return <void*>handle
  
  
diff --git a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_4.patch b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_4.patch
index 98f26a5fba8b..311795df39c3 100644
--- a/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_4.patch
+++ b/pkgs/development/python-modules/cuda-bindings/patch-nvidia-libs-paths_13_4.patch
@@ -43,7 +43,7 @@ index 03864ddd836..4e2a705a2ae 100644
  
  
 diff --git a/cuda_bindings/cuda/bindings/_internal/driver_linux.pyx b/cuda_bindings/cuda/bindings/_internal/driver_linux.pyx
-index 6fc1ca20c77..2dde8001e9f 100644
+index 6fc1ca20c77..6090745eb4e 100644
 --- a/cuda_bindings/cuda/bindings/_internal/driver_linux.pyx
 +++ b/cuda_bindings/cuda/bindings/_internal/driver_linux.pyx
 @@ -59,7 +59,7 @@ cdef object _cyb_symbol_lock = _cyb_threading.Lock()
@@ -55,12 +55,18 @@ index 6fc1ca20c77..2dde8001e9f 100644
  
  
  ###############################################################################
-@@ -3785,7 +3785,7 @@ cpdef _inspect_function_pointer(str name):
+@@ -3785,7 +3785,13 @@ cpdef _inspect_function_pointer(str name):
  
  
  cdef void* load_library() except* with gil:
 -    cdef uintptr_t handle = load_nvidia_dynamic_lib("cuda")._handle_uint
-+    cdef uintptr_t handle = CDLL("@libcuda@/lib/libcuda.so.1")._handle
++    # Search like the dynamic linker would for a library with the driver link in its RUNPATH: LD_LIBRARY_PATH
++    # first (e.g. a host driver exposed by nixglhost or a container runtime), then the configured path.
++    cdef uintptr_t handle
++    try:
++        handle = CDLL("libcuda.so.1")._handle
++    except OSError:
++        handle = CDLL("@libcuda@/lib/libcuda.so.1")._handle
      return <void*>handle
  
  
@@ -109,7 +115,7 @@ index 4c21693caf7..72e9b920802 100644
  
  
 diff --git a/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx b/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx
-index ab251a57fe1..ee16dc46525 100644
+index ab251a57fe1..a5e95f1348f 100644
 --- a/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx
 +++ b/cuda_bindings/cuda/bindings/_internal/nvml_linux.pyx
 @@ -57,7 +57,7 @@ cdef object _cyb_symbol_lock = _cyb_threading.Lock()
@@ -121,12 +127,18 @@ index ab251a57fe1..ee16dc46525 100644
  
  
  ###############################################################################
-@@ -4171,7 +4171,7 @@ cpdef _inspect_function_pointer(str name):
+@@ -4171,7 +4171,13 @@ cpdef _inspect_function_pointer(str name):
  
  
  cdef void* load_library() except* with gil:
 -    cdef uintptr_t handle = load_nvidia_dynamic_lib("nvml")._handle_uint
-+    cdef uintptr_t handle = CDLL("@libnvml@/lib/libnvidia-ml.so")._handle
++    # Search like the dynamic linker would for a library with the driver link in its RUNPATH: LD_LIBRARY_PATH
++    # first (e.g. a host driver exposed by nixglhost or a container runtime), then the configured path.
++    cdef uintptr_t handle
++    try:
++        handle = CDLL("libnvidia-ml.so.1")._handle
++    except OSError:
++        handle = CDLL("@libnvml@/lib/libnvidia-ml.so")._handle
      return <void*>handle
  
  
@@ -175,10 +187,10 @@ index 39329bc9b64..220577dbc4a 100644
  
  
 diff --git a/cuda_bindings/cuda/bindings/_internal/runtime_linux.pyx b/cuda_bindings/cuda/bindings/_internal/runtime_linux.pyx
-index 1ae37127bd1..9d012257a2f 100644
+index 1ae37127bd1..eb7b9054cf1 100644
 --- a/cuda_bindings/cuda/bindings/_internal/runtime_linux.pyx
 +++ b/cuda_bindings/cuda/bindings/_internal/runtime_linux.pyx
-@@ -9,11 +9,16 @@ import os
+@@ -9,11 +9,19 @@ import os
  
  from libc.stdint cimport uintptr_t
  
@@ -189,14 +201,17 @@ index 1ae37127bd1..9d012257a2f 100644
  cimport cython
  
 +try:
-+    CDLL("@libcuda@/lib/libcuda.so.1")
++    CDLL("libcuda.so.1")
 +except OSError:
-+    pass
++    try:
++        CDLL("@libcuda@/lib/libcuda.so.1")
++    except OSError:
++        pass
 +
  
  ###############################################################################
  # Per-thread default stream dispatch
-@@ -50,14 +55,14 @@ include "../_lib/cyruntime/cyruntime.pxi"
+@@ -50,14 +58,14 @@ include "../_lib/cyruntime/cyruntime.pxi"
  cdef cudaError_t _getLocalRuntimeVersion(int* runtimeVersion) except ?cudaErrorCallRequiresNewerDriver nogil:
      # Load cudart dynamically to read its embedded version number.
      with gil:
