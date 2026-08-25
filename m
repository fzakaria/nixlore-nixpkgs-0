From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinygrad: 0.13.0 -> 0.14.0
Date: Tue, 25 Aug 2026 06:53:08 +0000
Message-ID: <556323.patch.48fbac6920ab@nixpkgs.nixlore.dev>
In-Reply-To: <556323@nixpkgs.nixlore.dev>
References: <556323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556323/commits/48fbac6920ab79b19317300a822ac82c9c891eca
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tinygrad/tinygrad/compare/v0.13.0...v0.14.0

Changelog: https://github.com/tinygrad/tinygrad/releases/tag/v0.14.0
---
 .../python-modules/tinygrad/default.nix       | 67 ++++++++-----
 .../tinygrad/patch-cuda-paths.patch           | 33 +++----
 .../tinygrad/patch-rocm-paths.patch           | 97 ++++++++++---------
 3 files changed, 106 insertions(+), 91 deletions(-)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index 19840b61cc9c..16557b917f80 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -60,7 +60,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tinygrad";
-  version = "0.13.0";
+  version = "0.14.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -68,7 +68,7 @@ buildPythonPackage (finalAttrs: {
     owner = "tinygrad";
     repo = "tinygrad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cGv+swFzaMjwz40/p9OyW3HpZts09kVax2T/xYKW8sE=";
+    hash = "sha256-oiLzxSc+gpECQMjteI9q/CBI+fRopsm67tqR2pwz18U=";
   };
 
   patches =
@@ -97,24 +97,33 @@ buildPythonPackage (finalAttrs: {
       (replaceVars ./patch-rocm-paths.patch {
         comgr = lib.getLib rocmPackages.rocm-comgr;
         clr = lib.getLib rocmPackages.clr;
-        rocm-runtime = lib.getLib rocmPackages.rocm-runtime;
         rocm-llvm-objdump = lib.getExe' rocmPackages.llvm.llvm "llvm-objdump";
         llvm-objdump = lib.getExe' llvmPackages.llvm "llvm-objdump";
         hipcc = lib.getExe' rocmPackages.hipcc "hipcc";
       })
     ];
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace tinygrad/runtime/autogen/opencl.py \
-      --replace-fail \
-        "dll = c.DLL('opencl', 'OpenCL')" \
-        "dll = c.DLL('opencl', '${lib.getLib ocl-icd}/lib/libOpenCL.so')"
-
-    substituteInPlace tinygrad/runtime/autogen/libc.py \
-      --replace-fail \
-        "dll = c.DLL('libc', 'c', use_errno=True)" \
-        "dll = c.DLL('libc', '${lib.getLib stdenv.cc.libc}/lib/libc.so.6', use_errno=True)"
-  '';
+  postPatch = lib.optionalString stdenv.hostPlatform.isLinux (
+    ''
+      substituteInPlace tinygrad/runtime/autogen/opencl.py \
+        --replace-fail \
+          "dll = c.DLL('opencl', 'OpenCL')" \
+          "dll = c.DLL('opencl', '${lib.getLib ocl-icd}/lib/libOpenCL.so')"
+
+      substituteInPlace tinygrad/runtime/autogen/libc.py \
+        --replace-fail \
+          "dll = c.DLL('libc', 'c', use_errno=True)" \
+          "dll = c.DLL('libc', '${lib.getLib stdenv.cc.libc}/lib/libc.so.6', use_errno=True)"
+    ''
+    # The CPU runtime links JIT-compiled kernels against `libm` (`DLL('m', 'm')`) and
+    # `libgcc_s` (`DLL('rt', 'gcc_s')`), which are only looked up in FHS directories.
+    + ''
+      substituteInPlace tinygrad/runtime/support/c.py \
+        --replace-fail \
+          "'linux': [\"/usr/lib/wsl/lib/\"" \
+          "'linux': [\"${lib.getLib stdenv.cc.libc}/lib\", \"${lib.getLib stdenv.cc.cc}/lib\", \"/usr/lib/wsl/lib/\""
+    ''
+  );
 
   __propagatedImpureHostDeps = lib.optional stdenv.hostPlatform.isDarwin "/usr/lib/libc.dylib";
 
@@ -183,13 +192,8 @@ buildPythonPackage (finalAttrs: {
     #   json.decoder.JSONDecodeError: Expecting ',' delimiter: line 1 column 235 (char 234)
     "test_load_supported_types"
 
-    # RuntimeError: Attempting to relocate against an undefined symbol 'fmaxf'
-    "test_backward_sum_acc_dtype"
-    "test_failure_27"
-
     # Fail on some CPUs
     #   RuntimeError: DNNL does not support bf16/f16 backward on the platform with avx2_vnni_2
-    "test_conv2d_fused_half"
     "test_conv2d_half"
 
     # Flaky:
@@ -197,18 +201,22 @@ buildPythonPackage (finalAttrs: {
     "test_recursive_pad"
     # AssertionError: 23476983700 not greater than 60457564575 (performance test)
     "test_flops"
-    # Assertion error: Itemes are not equal (actual: 127, desired: 126)
+    # Assertion error: Items are not equal (actual: 127, desired: 126)
     "test_float_to_fp8e4m3_extreme_values"
+    # Compares wall-clock scheduling times, fails on a loaded builder:
+    #   AssertionError: 9.885309216237726 not less than 8 : 48.9ms -> 483.3ms
+    "test_limit_bufs_linear_scaling"
+
+    # Fatal Python error: Aborted
+    "test_fuzz_allreduce"
 
     # Require internet access
     "testCopySHMtoDefault"
-    "test_benchmark_openpilot_model"
     "test_bn_alone"
     "test_bn_linear"
     "test_bn_mnist"
     "test_car"
     "test_chicken"
-    "test_chicken_bigbatch"
     "test_conv_mnist"
     "test_data_parallel_resnet"
     "test_dataset_is_realized"
@@ -221,6 +229,7 @@ buildPythonPackage (finalAttrs: {
     "test_linear_mnist"
     "test_llama_basic"
     "test_llama_bytes"
+    "test_llama_continued_conversation"
     "test_llama_control_char"
     "test_llama_early_tokenize"
     "test_llama_pat"
@@ -233,12 +242,11 @@ buildPythonPackage (finalAttrs: {
     "test_load_gpt2_q4_1"
     "test_load_llama2bfloat"
     "test_load_resnet"
-    "test_load_sample_mxfp4"
     "test_load_sample_q6_k"
     "test_load_tinyllama_q4_0"
     "test_load_tinyllama_q8_0"
+    "test_long_cached_prompt_matches_fresh_tokenization"
     "test_mnist_val"
-    "test_openpilot_model"
     "test_resnet"
     "test_shufflenet"
     "test_transcribe_batch12"
@@ -264,10 +272,18 @@ buildPythonPackage (finalAttrs: {
     "test_zero_copy_from_default_to_cpu"
 
     # RuntimeError: Failed to initialize cpuinfo!
-    "test_conv2d_fused_half"
     "test_conv2d_half"
     "test_gemm_fp16"
     "test_softmax_dtype"
+
+    # Cross-compiles for x86_64 and disassembles with the host `objdump`, which only
+    # knows about aarch64:
+    #   objdump: can't disassemble for architecture UNKNOWN!
+    "test_arch_feats"
+
+    # NaN payload propagation differs from x86:
+    #   AssertionError: 2143289347 != 2143289345 : mul(0x7fc00001, 0x7f800003)
+    "test_mul_nan_priority"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Flaky (pass when running a smaller set of tests: tests/unit/*, but not within the full test suite)
@@ -294,6 +310,7 @@ buildPythonPackage (finalAttrs: {
     "test/amd/test_llvm.py"
     "test/amd/test_pdf.py"
     "test/models/test_mnist.py"
+    "test/models/test_whisper.py"
     "test/testextra/test_lr_scheduler.py"
 
     # Files under this directory are not considered as tests by upstream and should be skipped
diff --git a/pkgs/development/python-modules/tinygrad/patch-cuda-paths.patch b/pkgs/development/python-modules/tinygrad/patch-cuda-paths.patch
index ead63a624695..4b7aa8b37200 100644
--- a/pkgs/development/python-modules/tinygrad/patch-cuda-paths.patch
+++ b/pkgs/development/python-modules/tinygrad/patch-cuda-paths.patch
@@ -1,18 +1,18 @@
 diff --git a/tinygrad/runtime/autogen/cuda.py b/tinygrad/runtime/autogen/cuda.py
-index 07b0abd2e..1308edce3 100644
+index c6c805369..30891a3f0 100644
 --- a/tinygrad/runtime/autogen/cuda.py
 +++ b/tinygrad/runtime/autogen/cuda.py
-@@ -4,7 +4,7 @@ import ctypes
- from typing import Literal, TypeAlias
+@@ -5,7 +5,7 @@ from typing import Literal, TypeAlias
  from tinygrad.runtime.support.c import _IO, _IOW, _IOR, _IOWR
  from tinygrad.runtime.support import c
--dll = c.DLL('cuda', 'cuda')
+ from tinygrad.helpers import WIN
+-dll = c.DLL('cuda', 'nvcuda' if WIN else 'cuda')
 +dll = c.DLL('cuda', '@driverLink@/lib/libcuda.so')
  cuuint32_t: TypeAlias = ctypes.c_uint32
  cuuint64_t: TypeAlias = ctypes.c_uint64
  CUdeviceptr_v2: TypeAlias = ctypes.c_uint64
 diff --git a/tinygrad/runtime/autogen/nvrtc.py b/tinygrad/runtime/autogen/nvrtc.py
-index b8e50c9fb..512d10a31 100644
+index b8e50c9fb..fb18074c6 100644
 --- a/tinygrad/runtime/autogen/nvrtc.py
 +++ b/tinygrad/runtime/autogen/nvrtc.py
 @@ -5,7 +5,7 @@ from typing import Literal, TypeAlias
@@ -24,23 +24,16 @@ index b8e50c9fb..512d10a31 100644
  nvrtcResult: dict[int, str] = {(NVRTC_SUCCESS:=0): 'NVRTC_SUCCESS', (NVRTC_ERROR_OUT_OF_MEMORY:=1): 'NVRTC_ERROR_OUT_OF_MEMORY', (NVRTC_ERROR_PROGRAM_CREATION_FAILURE:=2): 'NVRTC_ERROR_PROGRAM_CREATION_FAILURE', (NVRTC_ERROR_INVALID_INPUT:=3): 'NVRTC_ERROR_INVALID_INPUT', (NVRTC_ERROR_INVALID_PROGRAM:=4): 'NVRTC_ERROR_INVALID_PROGRAM', (NVRTC_ERROR_INVALID_OPTION:=5): 'NVRTC_ERROR_INVALID_OPTION', (NVRTC_ERROR_COMPILATION:=6): 'NVRTC_ERROR_COMPILATION', (NVRTC_ERROR_BUILTIN_OPERATION_FAILURE:=7): 'NVRTC_ERROR_BUILTIN_OPERATION_FAILURE', (NVRTC_ERROR_NO_NAME_EXPRESSIONS_AFTER_COMPILATION:=8): 'NVRTC_ERROR_NO_NAME_EXPRESSIONS_AFTER_COMPILATION', (NVRTC_ERROR_NO_LOWERED_NAMES_BEFORE_COMPILATION:=9): 'NVRTC_ERROR_NO_LOWERED_NAMES_BEFORE_COMPILATION', (NVRTC_ERROR_NAME_EXPRESSION_NOT_VALID:=10): 'NVRTC_ERROR_NAME_EXPRESSION_NOT_VALID', (NVRTC_ERROR_INTERNAL_ERROR:=11): 'NVRTC_ERROR_INTERNAL_ERROR'}
  @dll.bind(c.POINTER[ctypes.c_char], ctypes.c_uint32)
  def nvrtcGetErrorString(result:ctypes.c_uint32) -> c.POINTER[ctypes.c_char]: ...
-@@ -52,4 +52,4 @@ def nvrtcGetProgramLog(prog:nvrtcProgram, log:c.POINTER[ctypes.c_char]) -> ctype
- def nvrtcAddNameExpression(prog:nvrtcProgram, name_expression:c.POINTER[ctypes.c_char]) -> ctypes.c_uint32: ...
- @dll.bind(ctypes.c_uint32, nvrtcProgram, c.POINTER[ctypes.c_char], c.POINTER[c.POINTER[ctypes.c_char]])
- def nvrtcGetLoweredName(prog:nvrtcProgram, name_expression:c.POINTER[ctypes.c_char], lowered_name:c.POINTER[c.POINTER[ctypes.c_char]]) -> ctypes.c_uint32: ...
--__DEPRECATED__ = lambda msg: __attribute__((deprecated(msg))) # type: ignore
-\ No newline at end of file
-+__DEPRECATED__ = lambda msg: __attribute__((deprecated(msg))) # type: ignore
 diff --git a/tinygrad/runtime/support/compiler_cuda.py b/tinygrad/runtime/support/compiler_cuda.py
-index 57c40a447..b95e7f91c 100644
+index 81124b116..da693b6e7 100644
 --- a/tinygrad/runtime/support/compiler_cuda.py
 +++ b/tinygrad/runtime/support/compiler_cuda.py
-@@ -44,7 +44,7 @@ def cuda_disassemble(lib:bytes, arch:str, ptx=False):
- class NVRTCCompiler(Compiler):
-   def __init__(self, arch:str, ptx=True, cache_key:str="cuda"):
+@@ -48,7 +48,7 @@ class NVRTCCompiler(Compiler):
      self.ptx, self.arch, self.compile_options = ptx, arch, [f'--gpu-architecture={arch}']
--    self.compile_options += [f"-I{CUDA_PATH}/include"] if CUDA_PATH else ["-I/usr/local/cuda/include", "-I/usr/include", "-I/opt/cuda/include"]
-+    self.compile_options += ["-I@cuda_cudart@/include"]
-     nvrtc_check(nvrtc.nvrtcVersion((nvrtcMajor := ctypes.c_int()), (nvrtcMinor := ctypes.c_int())))
-     if (nvrtcMajor.value, nvrtcMinor.value) >= (12, 4): self.compile_options.append("--minimal")
+     if OSX: self.compiler_process = self.server(osx_docker_cmd, arch, ptx)
+     else:
+-      self.compile_options += [f"-I{CUDA_PATH}/include"] if CUDA_PATH else ["-I/usr/local/cuda/include", "-I/usr/include", "-I/opt/cuda/include"]
++      self.compile_options += ["-I@cuda_cudart@/include"]
+       nvrtc_check(nvrtc.nvrtcVersion((nvrtcMajor := ctypes.c_int()), (nvrtcMinor := ctypes.c_int())))
+       if (nvrtcMajor.value, nvrtcMinor.value) >= (12, 4): self.compile_options.append("--minimal")
      super().__init__(f"compile_{cache_key}_{self.arch}")
diff --git a/pkgs/development/python-modules/tinygrad/patch-rocm-paths.patch b/pkgs/development/python-modules/tinygrad/patch-rocm-paths.patch
index 5b96c6e906f1..696018557787 100644
--- a/pkgs/development/python-modules/tinygrad/patch-rocm-paths.patch
+++ b/pkgs/development/python-modules/tinygrad/patch-rocm-paths.patch
@@ -1,64 +1,69 @@
+diff --git a/tinygrad/helpers.py b/tinygrad/helpers.py
+index 7390709b0..4ce90a174 100644
+--- a/tinygrad/helpers.py
++++ b/tinygrad/helpers.py
+@@ -542,9 +542,8 @@ def capstone_flatdump(lib: bytes, arch:str):
+   sys.stdout.flush()
+ 
+ def _find_llvm_objdump():
+-  if OSX: return '/opt/homebrew/opt/llvm/bin/llvm-objdump'
+-  # Try ROCm path first, then versioned, then unversioned
+-  for p in ['/opt/rocm/llvm/bin/llvm-objdump', 'llvm-objdump-21', 'llvm-objdump-20', 'llvm-objdump']:
++  if OSX: return '@llvm-objdump@'
++  for p in ['@rocm-llvm-objdump@', '@llvm-objdump@']:
+     if shutil.which(p): return p
+   raise FileNotFoundError("llvm-objdump not found")
+ 
 diff --git a/tinygrad/runtime/autogen/comgr.py b/tinygrad/runtime/autogen/comgr.py
-index 9c642cef2..b42c7c9c8 100644
+index adcf0ef28..719a1786f 100644
 --- a/tinygrad/runtime/autogen/comgr.py
 +++ b/tinygrad/runtime/autogen/comgr.py
-@@ -2,7 +2,7 @@
- import ctypes
- from tinygrad.runtime.support.c import DLL, Struct, CEnum, _IO, _IOW, _IOR, _IOWR
+@@ -5,7 +5,7 @@ from typing import Literal, TypeAlias
+ from tinygrad.runtime.support.c import _IO, _IOW, _IOR, _IOWR
+ from tinygrad.runtime.support import c
+ import os
+-dll = c.DLL('comgr', [os.getenv('ROCM_PATH', '/opt/rocm')+'/lib/libamd_comgr.so', 'amd_comgr'])
++dll = c.DLL('comgr', '@comgr@/lib/libamd_comgr.so')
+ amd_comgr_status_s: dict[int, str] = {(AMD_COMGR_STATUS_SUCCESS:=0): 'AMD_COMGR_STATUS_SUCCESS', (AMD_COMGR_STATUS_ERROR:=1): 'AMD_COMGR_STATUS_ERROR', (AMD_COMGR_STATUS_ERROR_INVALID_ARGUMENT:=2): 'AMD_COMGR_STATUS_ERROR_INVALID_ARGUMENT', (AMD_COMGR_STATUS_ERROR_OUT_OF_RESOURCES:=3): 'AMD_COMGR_STATUS_ERROR_OUT_OF_RESOURCES'}
+ amd_comgr_status_t: TypeAlias = ctypes.c_uint32
+ amd_comgr_language_s: dict[int, str] = {(AMD_COMGR_LANGUAGE_NONE:=0): 'AMD_COMGR_LANGUAGE_NONE', (AMD_COMGR_LANGUAGE_OPENCL_1_2:=1): 'AMD_COMGR_LANGUAGE_OPENCL_1_2', (AMD_COMGR_LANGUAGE_OPENCL_2_0:=2): 'AMD_COMGR_LANGUAGE_OPENCL_2_0', (AMD_COMGR_LANGUAGE_HC:=3): 'AMD_COMGR_LANGUAGE_HC', (AMD_COMGR_LANGUAGE_HIP:=4): 'AMD_COMGR_LANGUAGE_HIP', (AMD_COMGR_LANGUAGE_LLVM_IR:=5): 'AMD_COMGR_LANGUAGE_LLVM_IR', (AMD_COMGR_LANGUAGE_LAST:=5): 'AMD_COMGR_LANGUAGE_LAST'}
+diff --git a/tinygrad/runtime/autogen/comgr_3.py b/tinygrad/runtime/autogen/comgr_3.py
+index d8c608d13..d53d00487 100644
+--- a/tinygrad/runtime/autogen/comgr_3.py
++++ b/tinygrad/runtime/autogen/comgr_3.py
+@@ -5,7 +5,7 @@ from typing import Literal, TypeAlias
+ from tinygrad.runtime.support.c import _IO, _IOW, _IOR, _IOWR
+ from tinygrad.runtime.support import c
  import os
--dll = DLL('comgr', [os.getenv('ROCM_PATH', '/opt/rocm')+'/lib/libamd_comgr.so', 'amd_comgr'])
-+dll = DLL('comgr', '@comgr@/lib/libamd_comgr.so')
- amd_comgr_status_s = CEnum(ctypes.c_uint32)
- AMD_COMGR_STATUS_SUCCESS = amd_comgr_status_s.define('AMD_COMGR_STATUS_SUCCESS', 0)
- AMD_COMGR_STATUS_ERROR = amd_comgr_status_s.define('AMD_COMGR_STATUS_ERROR', 1)
+-dll = c.DLL('comgr_3', [os.getenv('ROCM_PATH', '/opt/rocm')+'/lib/libamd_comgr.so', 'amd_comgr'])
++dll = c.DLL('comgr_3', '@comgr@/lib/libamd_comgr.so')
+ amd_comgr_status_s: dict[int, str] = {(AMD_COMGR_STATUS_SUCCESS:=0): 'AMD_COMGR_STATUS_SUCCESS', (AMD_COMGR_STATUS_ERROR:=1): 'AMD_COMGR_STATUS_ERROR', (AMD_COMGR_STATUS_ERROR_INVALID_ARGUMENT:=2): 'AMD_COMGR_STATUS_ERROR_INVALID_ARGUMENT', (AMD_COMGR_STATUS_ERROR_OUT_OF_RESOURCES:=3): 'AMD_COMGR_STATUS_ERROR_OUT_OF_RESOURCES'}
+ amd_comgr_status_t: TypeAlias = ctypes.c_uint32
+ amd_comgr_language_s: dict[int, str] = {(AMD_COMGR_LANGUAGE_NONE:=0): 'AMD_COMGR_LANGUAGE_NONE', (AMD_COMGR_LANGUAGE_OPENCL_1_2:=1): 'AMD_COMGR_LANGUAGE_OPENCL_1_2', (AMD_COMGR_LANGUAGE_OPENCL_2_0:=2): 'AMD_COMGR_LANGUAGE_OPENCL_2_0', (AMD_COMGR_LANGUAGE_HIP:=3): 'AMD_COMGR_LANGUAGE_HIP', (AMD_COMGR_LANGUAGE_LLVM_IR:=4): 'AMD_COMGR_LANGUAGE_LLVM_IR', (AMD_COMGR_LANGUAGE_LAST:=4): 'AMD_COMGR_LANGUAGE_LAST'}
 diff --git a/tinygrad/runtime/autogen/hip.py b/tinygrad/runtime/autogen/hip.py
-index 1cccb1e1f..d57a4d90a 100644
+index bc4d6324c..340b851af 100644
 --- a/tinygrad/runtime/autogen/hip.py
 +++ b/tinygrad/runtime/autogen/hip.py
-@@ -2,7 +2,7 @@
- import ctypes
- from tinygrad.runtime.support.c import DLL, Struct, CEnum, _IO, _IOW, _IOR, _IOWR
+@@ -5,7 +5,7 @@ from typing import Literal, TypeAlias
+ from tinygrad.runtime.support.c import _IO, _IOW, _IOR, _IOWR
+ from tinygrad.runtime.support import c
  import os
--dll = DLL('hip', os.getenv('ROCM_PATH', '/opt/rocm')+'/lib/libamdhip64.so')
-+dll = DLL('hip', '@clr@/lib/libamdhip64.so')
- hipError_t = CEnum(ctypes.c_uint32)
- hipSuccess = hipError_t.define('hipSuccess', 0)
- hipErrorInvalidValue = hipError_t.define('hipErrorInvalidValue', 1)
-diff --git a/tinygrad/runtime/autogen/hsa.py b/tinygrad/runtime/autogen/hsa.py
-index 16e568e21..9788d3705 100644
---- a/tinygrad/runtime/autogen/hsa.py
-+++ b/tinygrad/runtime/autogen/hsa.py
-@@ -2,7 +2,7 @@
- import ctypes
- from tinygrad.runtime.support.c import DLL, Struct, CEnum, _IO, _IOW, _IOR, _IOWR
- import os
--dll = DLL('hsa', [os.getenv('ROCM_PATH', '/opt/rocm')+'/lib/libhsa-runtime64.so', 'hsa-runtime64'])
-+dll = DLL('hsa', '@rocm-runtime@/lib/libhsa-runtime64.so')
- enum_SQ_RSRC_BUF_TYPE = CEnum(ctypes.c_uint32)
- SQ_RSRC_BUF = enum_SQ_RSRC_BUF_TYPE.define('SQ_RSRC_BUF', 0)
- SQ_RSRC_BUF_RSVD_1 = enum_SQ_RSRC_BUF_TYPE.define('SQ_RSRC_BUF_RSVD_1', 1)
+-dll = c.DLL('hip', os.getenv('ROCM_PATH', '/opt/rocm')+'/lib/libamdhip64.so')
++dll = c.DLL('hip', '@clr@/lib/libamdhip64.so')
+ hipError_t: dict[int, str] = {(hipSuccess:=0): 'hipSuccess', (hipErrorInvalidValue:=1): 'hipErrorInvalidValue', (hipErrorOutOfMemory:=2): 'hipErrorOutOfMemory', (hipErrorMemoryAllocation:=2): 'hipErrorMemoryAllocation', (hipErrorNotInitialized:=3): 'hipErrorNotInitialized', (hipErrorInitializationError:=3): 'hipErrorInitializationError', (hipErrorDeinitialized:=4): 'hipErrorDeinitialized', (hipErrorProfilerDisabled:=5): 'hipErrorProfilerDisabled', (hipErrorProfilerNotInitialized:=6): 'hipErrorProfilerNotInitialized', (hipErrorProfilerAlreadyStarted:=7): 'hipErrorProfilerAlreadyStarted', (hipErrorProfilerAlreadyStopped:=8): 'hipErrorProfilerAlreadyStopped', (hipErrorInvalidConfiguration:=9): 'hipErrorInvalidConfiguration', (hipErrorInvalidPitchValue:=12): 'hipErrorInvalidPitchValue', (hipErrorInvalidSymbol:=13): 'hipErrorInvalidSymbol', (hipErrorInvalidDevicePointer:=17): 'hipErrorInvalidDevicePointer', (hipErrorInvalidMemcpyDirection:=21): 'hipErrorInvalidMemcpyDirection', (hipErrorInsufficientDriver:=35): 'hipErrorInsufficientDriver', (hipErrorMissingConfiguration:=52): 'hipErrorMissingConfiguration', (hipErrorPriorLaunchFailure:=53): 'hipErrorPriorLaunchFailure', (hipErrorInvalidDeviceFunction:=98): 'hipErrorInvalidDeviceFunction', (hipErrorNoDevice:=100): 'hipErrorNoDevice', (hipErrorInvalidDevice:=101): 'hipErrorInvalidDevice', (hipErrorInvalidImage:=200): 'hipErrorInvalidImage', (hipErrorInvalidContext:=201): 'hipErrorInvalidContext', (hipErrorContextAlreadyCurrent:=202): 'hipErrorContextAlreadyCurrent', (hipErrorMapFailed:=205): 'hipErrorMapFailed', (hipErrorMapBufferObjectFailed:=205): 'hipErrorMapBufferObjectFailed', (hipErrorUnmapFailed:=206): 'hipErrorUnmapFailed', (hipErrorArrayIsMapped:=207): 'hipErrorArrayIsMapped', (hipErrorAlreadyMapped:=208): 'hipErrorAlreadyMapped', (hipErrorNoBinaryForGpu:=209): 'hipErrorNoBinaryForGpu', (hipErrorAlreadyAcquired:=210): 'hipErrorAlreadyAcquired', (hipErrorNotMapped:=211): 'hipErrorNotMapped', (hipErrorNotMappedAsArray:=212): 'hipErrorNotMappedAsArray', (hipErrorNotMappedAsPointer:=213): 'hipErrorNotMappedAsPointer', (hipErrorECCNotCorrectable:=214): 'hipErrorECCNotCorrectable', (hipErrorUnsupportedLimit:=215): 'hipErrorUnsupportedLimit', (hipErrorContextAlreadyInUse:=216): 'hipErrorContextAlreadyInUse', (hipErrorPeerAccessUnsupported:=217): 'hipErrorPeerAccessUnsupported', (hipErrorInvalidKernelFile:=218): 'hipErrorInvalidKernelFile', (hipErrorInvalidGraphicsContext:=219): 'hipErrorInvalidGraphicsContext', (hipErrorInvalidSource:=300): 'hipErrorInvalidSource', (hipErrorFileNotFound:=301): 'hipErrorFileNotFound', (hipErrorSharedObjectSymbolNotFound:=302): 'hipErrorSharedObjectSymbolNotFound', (hipErrorSharedObjectInitFailed:=303): 'hipErrorSharedObjectInitFailed', (hipErrorOperatingSystem:=304): 'hipErrorOperatingSystem', (hipErrorInvalidHandle:=400): 'hipErrorInvalidHandle', (hipErrorInvalidResourceHandle:=400): 'hipErrorInvalidResourceHandle', (hipErrorIllegalState:=401): 'hipErrorIllegalState', (hipErrorNotFound:=500): 'hipErrorNotFound', (hipErrorNotReady:=600): 'hipErrorNotReady', (hipErrorIllegalAddress:=700): 'hipErrorIllegalAddress', (hipErrorLaunchOutOfResources:=701): 'hipErrorLaunchOutOfResources', (hipErrorLaunchTimeOut:=702): 'hipErrorLaunchTimeOut', (hipErrorPeerAccessAlreadyEnabled:=704): 'hipErrorPeerAccessAlreadyEnabled', (hipErrorPeerAccessNotEnabled:=705): 'hipErrorPeerAccessNotEnabled', (hipErrorSetOnActiveProcess:=708): 'hipErrorSetOnActiveProcess', (hipErrorContextIsDestroyed:=709): 'hipErrorContextIsDestroyed', (hipErrorAssert:=710): 'hipErrorAssert', (hipErrorHostMemoryAlreadyRegistered:=712): 'hipErrorHostMemoryAlreadyRegistered', (hipErrorHostMemoryNotRegistered:=713): 'hipErrorHostMemoryNotRegistered', (hipErrorLaunchFailure:=719): 'hipErrorLaunchFailure', (hipErrorCooperativeLaunchTooLarge:=720): 'hipErrorCooperativeLaunchTooLarge', (hipErrorNotSupported:=801): 'hipErrorNotSupported', (hipErrorStreamCaptureUnsupported:=900): 'hipErrorStreamCaptureUnsupported', (hipErrorStreamCaptureInvalidated:=901): 'hipErrorStreamCaptureInvalidated', (hipErrorStreamCaptureMerge:=902): 'hipErrorStreamCaptureMerge', (hipErrorStreamCaptureUnmatched:=903): 'hipErrorStreamCaptureUnmatched', (hipErrorStreamCaptureUnjoined:=904): 'hipErrorStreamCaptureUnjoined', (hipErrorStreamCaptureIsolation:=905): 'hipErrorStreamCaptureIsolation', (hipErrorStreamCaptureImplicit:=906): 'hipErrorStreamCaptureImplicit', (hipErrorCapturedEvent:=907): 'hipErrorCapturedEvent', (hipErrorStreamCaptureWrongThread:=908): 'hipErrorStreamCaptureWrongThread', (hipErrorGraphExecUpdateFailure:=910): 'hipErrorGraphExecUpdateFailure', (hipErrorInvalidChannelDescriptor:=911): 'hipErrorInvalidChannelDescriptor', (hipErrorInvalidTexture:=912): 'hipErrorInvalidTexture', (hipErrorUnknown:=999): 'hipErrorUnknown', (hipErrorRuntimeMemory:=1052): 'hipErrorRuntimeMemory', (hipErrorRuntimeOther:=1053): 'hipErrorRuntimeOther', (hipErrorTbd:=1054): 'hipErrorTbd'}
+ class ihipModuleSymbol_t(c.Struct): pass
+ hipFunction_t: TypeAlias = c.POINTER[ihipModuleSymbol_t]
 diff --git a/tinygrad/runtime/support/compiler_amd.py b/tinygrad/runtime/support/compiler_amd.py
-index e97aaefcd..ef55838a3 100644
+index eef5e07f8..f3f0d5e0c 100644
 --- a/tinygrad/runtime/support/compiler_amd.py
 +++ b/tinygrad/runtime/support/compiler_amd.py
-@@ -13,9 +13,9 @@ from tinygrad.runtime.support.compiler_cpu import LLVMCompiler
- from tinygrad.helpers import OSX, to_char_p_p
- 
- def _find_llvm_objdump():
--  if OSX: return '/opt/homebrew/opt/llvm/bin/llvm-objdump'
-+  if OSX: return '@llvm-objdump@'
-   # Try ROCm path first, then versioned, then unversioned
--  for p in ['/opt/rocm/llvm/bin/llvm-objdump', 'llvm-objdump-21', 'llvm-objdump-20', 'llvm-objdump']:
-+  for p in ['@rocm-llvm-objdump@', '@llvm-objdump@']:
-     if shutil.which(p): return p
-   raise FileNotFoundError("llvm-objdump not found")
- 
-@@ -107,9 +107,9 @@ class HIPCCCompiler(Compiler):
+@@ -99,10 +99,9 @@ class HIPCCCompiler(Compiler):
          srcf.write(src.encode())
          srcf.flush()
  
+-        rocm_path = getenv("ROCM_PATH", "/opt/rocm")
 -        subprocess.run(["hipcc", "-c", "-emit-llvm", "--cuda-device-only", "-O3", "-mcumode",
--                        f"--offload-arch={self.arch}", "-I/opt/rocm/include/hip", "-o", bcf.name, srcf.name] + self.extra_options, check=True)
+-                        f"--offload-arch={self.arch}", f"-I{rocm_path}/include/hip", "-o", bcf.name, srcf.name] + self.extra_options, check=True)
 -        subprocess.run(["hipcc", "-target", "amdgcn-amd-amdhsa", f"-mcpu={self.arch}",
 +        subprocess.run(["@hipcc@", "-c", "-emit-llvm", "--cuda-device-only", "-O3", "-mcumode",
 +                        f"--offload-arch={self.arch}", "-I@clr@/include/hip", "-o", bcf.name, srcf.name] + self.extra_options, check=True)
