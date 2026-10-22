From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apex: 25.09 -> 26.09
Date: Thu, 22 Oct 2026 06:22:20 +0000
Message-ID: <577202.patch.7939de247bdf@nixpkgs.nixlore.dev>
In-Reply-To: <577202@nixpkgs.nixlore.dev>
References: <577202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577202/commits/7939de247bdf532827321f250e40bbc9b6813d1b
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/apex/compare/25.09...26.09

- Drop fix-cuda-capabilities-selection.patch: upstream removed the hard-coded
  -gencode lists (NVIDIA/apex#1918) and the fmha/multihead_attn extensions
  (NVIDIA/apex#2016); every extension except group_norm_v2 (untouched by the
  patch before, too) now follows TORCH_CUDA_ARCH_LIST.
- Replace fix-cudnn-frontend-compat.patch, which needed regenerating for the
  reformatted sources, with a substituteInPlace of the one line it changed
  (21 identical occurrences in three files).
- Drop the lerp substitution, fixed upstream (NVIDIA/apex#1985).
- Only the cudnn-frontend submodule remains; neutralise its git calls.
- Drop cutlass and libcufile, used only by the removed multihead_attn and
  gpu_direct_storage extensions, and their import checks.
- tests/L0/run_transformer is gone with apex.transformer (NVIDIA/apex#1968).
- Bound build parallelism by NIX_BUILD_CORES: APEX_PARALLEL_BUILD extensions
  were built at once, each with ninja's default of one job per CPU of the
  machine (MAX_JOBS unset), times nvcc --threads 2. Build NIX_BUILD_CORES / 2
  extensions at once with MAX_JOBS=2, and drop --threads.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/apex/default.nix           |  67 +++---
 .../fix-cuda-capabilities-selection.patch     | 164 --------------
 .../apex/fix-cudnn-frontend-compat.patch      | 201 ------------------
 3 files changed, 27 insertions(+), 405 deletions(-)
 delete mode 100644 pkgs/development/python-modules/apex/fix-cuda-capabilities-selection.patch
 delete mode 100644 pkgs/development/python-modules/apex/fix-cudnn-frontend-compat.patch

diff --git a/pkgs/development/python-modules/apex/default.nix b/pkgs/development/python-modules/apex/default.nix
index d5a848739967..53600233cc64 100644
--- a/pkgs/development/python-modules/apex/default.nix
+++ b/pkgs/development/python-modules/apex/default.nix
@@ -23,6 +23,7 @@
   tqdm,
 
   # tests
+  expecttest,
   onnxscript,
   pytestCheckHook,
   torchvision,
@@ -35,7 +36,7 @@
 
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "apex";
-  version = "25.09";
+  version = "26.09";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -43,38 +44,29 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     owner = "nvidia";
     repo = "apex";
     tag = finalAttrs.version;
-    hash = "sha256-/WcFCDjNXWbCnWoprYYAUcLt9p1CqJLzPXcBkPn+ics=";
+    hash = "sha256-JGyPm25GuKYYv04yUYCeBg73rPdd7kmVRiIR8PU4n5s=";
   };
 
-  patches = [
-    # Fix incompatibility with more recent versions of cudnn to de-vendor it:
-    #   error: ‘throw_if’ is not a member of ‘cudnn_frontend’
-    ./fix-cudnn-frontend-compat.patch
-
-    # By default apex's setup.py will target all capabilities instead of using TORCH_CUDA_ARCH_LIST
-    # This result in the build failing on recent versions of CUDA.
-    # Instead, use TORCH_CUDA_ARCH_LIST as the source of truth for selecting capabilities
-    ./fix-cuda-capabilities-selection.patch
-  ];
-
   postPatch =
-    # Don't use git submodules for cuda dependencies
+    # Fix incompatibility with more recent versions of cudnn-frontend to de-vendor it:
+    #   error: ‘throw_if’ is not a member of ‘cudnn_frontend’
     ''
-      substituteInPlace setup.py \
-        --replace-fail \
-          'subprocess.run(["git", "submodule", "update", "--init", "apex/contrib/csrc/multihead_attn/cutlass"])' \
-          "" \
+      substituteInPlace \
+        apex/contrib/csrc/bottleneck/bottleneck.cpp \
+        apex/contrib/csrc/conv_bias_relu/conv_bias_relu.cpp \
+        apex/contrib/csrc/cudnn_gbn/norm_sample.cpp \
         --replace-fail \
-          'subprocess.run(["git", "submodule", "update", "--init", "apex/contrib/csrc/cudnn-frontend/"])' \
-          ""
+          'cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);' \
+          'if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }'
     ''
-    # Disambiguate apex's local `lerp` from `std::lerp`, which is now reachable through ATen/torch
-    # headers with CUDA 13's C++20 standard and gcc 15's <cmath>.
+    # Don't fetch the cudnn-frontend git submodule (cudnn-frontend comes from buildInputs): its only uses of git are
+    # `subprocess.run(["git", "submodule", "update", "--init", "apex/contrib/csrc/cudnn-frontend/"])`, which would
+    # raise FileNotFoundError without git. Run `true` instead.
     + ''
-      substituteInPlace apex/contrib/csrc/optimizers/multi_tensor_distopt_adam_kernel.cu \
+      substituteInPlace setup.py \
         --replace-fail \
-          "lerp(" \
-          "apex_lerp("
+          '"git",' \
+          '"true",'
     ''
     # Upstream hardcodes `version="0.1"` in setup.py, which fails the metadata check
     + ''
@@ -95,17 +87,19 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     APEX_CUDA_EXT = 1;
 
     # Enable all contrib extensions at once
-    # https://github.com/NVIDIA/apex/tree/25.09#custom-ccuda-extensions-and-install-options
+    # https://github.com/NVIDIA/apex/tree/26.09#custom-ccuda-extensions-and-install-options
     APEX_ALL_CONTRIB_EXT = 1;
-
-    NVCC_APPEND_FLAGS = lib.toString [
-      # Make kernel compilation slightly more parallel
-      "--threads 2"
-    ];
   };
 
+  # Keep the number of concurrent compiler processes within NIX_BUILD_CORES. Parallelism multiplies across two levels:
+  # setup.py builds APEX_PARALLEL_BUILD extensions at once (a build_ext thread pool), and torch's cpp_extension builds
+  # each extension with ninja, running MAX_JOBS jobs (when unset, ninja's default: every CPU of the machine). Each job
+  # (cc1plus, cicc, cudafe++) can take ~2 GB, so APEX_PARALLEL_BUILD=$NIX_BUILD_CORES without MAX_JOBS ran
+  # cores x CPUs jobs and exhausted the builder's memory. Most extensions have only a few sources, so favour building
+  # extensions in parallel, with two ninja jobs each. nvcc's --threads is not used, as it would multiply this again.
   preBuild = ''
-    export APEX_PARALLEL_BUILD=$NIX_BUILD_CORES
+    export MAX_JOBS=2
+    export APEX_PARALLEL_BUILD=$(( NIX_BUILD_CORES > 2 ? NIX_BUILD_CORES / 2 : 1 ))
   '';
 
   build-system = [
@@ -124,9 +118,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
       cuda_profiler_api # cuda_profiler_api.h
       cudnn # cudnn.h
       cudnn-frontend # cudnn_frontend.h
-      cutlass # cutlass/cutlass.h
       libcublas # cublas_v2.h
-      libcufile # cufile.h
       libcurand # curand_kernel.h
       libcusolver # cusolverDn.h
       libcusparse # cusparse.h
@@ -152,18 +144,17 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     "apex_C"
   ]
   ++ lib.optionals cudaSupport [
-    "_apex_gpu_direct_storage"
     "_apex_nccl_allocator"
     "amp_C"
     "apex_C"
     "bnp"
-    "fmhalib"
     "fused_layer_norm_cuda"
     "nccl_p2p_cuda"
     "syncbn"
   ];
 
   nativeCheckInputs = [
+    expecttest # torch.testing._internal.common_utils
     onnxscript
     pytestCheckHook
     torchvision
@@ -178,10 +169,6 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   '';
   doCheck = false;
   disabledTestPaths = [
-    # Try to read the driver version from nvidia-smi (failing in the sandbox)
-    #   TypeError: expected string or bytes-like object, got 'NoneType'
-    "tests/L0/run_transformer/"
-
     # apex.parallel was removed in https://github.com/NVIDIA/apex/pull/1896, but some tests still
     # try to import it
     "tests/distributed/DDP/ddp_race_condition_test.py"
diff --git a/pkgs/development/python-modules/apex/fix-cuda-capabilities-selection.patch b/pkgs/development/python-modules/apex/fix-cuda-capabilities-selection.patch
deleted file mode 100644
index 84fa82194bcc..000000000000
--- a/pkgs/development/python-modules/apex/fix-cuda-capabilities-selection.patch
+++ /dev/null
@@ -1,164 +0,0 @@
-diff --git a/setup.py b/setup.py
-index fa61b72..c31d1e0 100644
---- a/setup.py
-+++ b/setup.py
-@@ -405,24 +405,8 @@ if has_flag("--cuda_ext", "APEX_CUDA_EXT"):
-     )
- 
-     if bare_metal_version >= Version("11.0"):
--
--        cc_flag = []
--        cc_flag.append("-gencode")
--        cc_flag.append("arch=compute_70,code=sm_70")
--        cc_flag.append("-gencode")
--        cc_flag.append("arch=compute_80,code=sm_80")
--        if bare_metal_version >= Version("11.1"):
--            cc_flag.append("-gencode")
--            cc_flag.append("arch=compute_86,code=sm_86")
--        if bare_metal_version >= Version("11.8"):
--            cc_flag.append("-gencode")
--            cc_flag.append("arch=compute_90,code=sm_90")
--        if bare_metal_version >= Version("12.8"):
--            cc_flag.append("-gencode")
--            cc_flag.append("arch=compute_100,code=sm_100")
--            cc_flag.append("-gencode")
--            cc_flag.append("arch=compute_120,code=sm_120")
--
-+        # Architectures are selected via TORCH_CUDA_ARCH_LIST (torch appends the
-+        # matching -gencode flags) instead of a hard-coded list.
-         ext_modules.append(
-             CUDAExtension(
-                 name="fused_weight_gradient_mlp_cuda",
-@@ -441,7 +425,7 @@ if has_flag("--cuda_ext", "APEX_CUDA_EXT"):
-                         "--expt-relaxed-constexpr",
-                         "--expt-extended-lambda",
-                         "--use_fast_math",
--                    ] + version_dependent_macros + cc_flag,
-+                    ] + version_dependent_macros,
-                 },
-             )
-         )
-@@ -530,14 +514,7 @@ if has_flag("--group_norm", "APEX_GROUP_NORM"):
-         sys.argv.remove("--group_norm")
-     raise_if_cuda_home_none("--group_norm")
- 
--    # CUDA group norm supports from SM70
--    arch_flags = []
--    # FIXME: this needs to be done more cleanly
--    for arch in [70, 75, 80, 86, 90, 100, 120]:
--        arch_flag = f"-gencode=arch=compute_{arch},code=sm_{arch}"
--        arch_flags.append(arch_flag)
--    arch_flags.append(arch_flag)
--
-+    # Architectures are selected via TORCH_CUDA_ARCH_LIST instead of a hard-coded list.
-     ext_modules.append(
-         CUDAExtension(
-             name="group_norm_cuda",
-@@ -549,7 +526,7 @@ if has_flag("--group_norm", "APEX_GROUP_NORM"):
-                 "cxx": ["-O3", "-std=c++17"] + version_dependent_macros,
-                 "nvcc": [
-                     "-O3", "-std=c++17", "--use_fast_math", "--ftz=false",
--                ] + arch_flags + version_dependent_macros,
-+                ] + version_dependent_macros,
-             },
-         )
-     )
-@@ -651,22 +628,7 @@ if has_flag("--fast_layer_norm", "APEX_FAST_LAYER_NORM"):
-         sys.argv.remove("--fast_layer_norm")
-     raise_if_cuda_home_none("--fast_layer_norm")
- 
--    cc_flag = []
--    cc_flag.append("-gencode")
--    cc_flag.append("arch=compute_70,code=sm_70")
--
--    if bare_metal_version >= Version("11.0"):
--        cc_flag.append("-gencode")
--        cc_flag.append("arch=compute_80,code=sm_80")
--    if bare_metal_version >= Version("11.8"):
--        cc_flag.append("-gencode")
--        cc_flag.append("arch=compute_90,code=sm_90")
--    if bare_metal_version >= Version("12.8"):
--        cc_flag.append("-gencode")
--        cc_flag.append("arch=compute_100,code=sm_100")
--        cc_flag.append("-gencode")
--        cc_flag.append("arch=compute_120,code=sm_120")
--
-+    # Architectures are selected via TORCH_CUDA_ARCH_LIST instead of a hard-coded list.
-     ext_modules.append(
-         CUDAExtension(
-             name="fast_layer_norm",
-@@ -689,7 +651,7 @@ if has_flag("--fast_layer_norm", "APEX_FAST_LAYER_NORM"):
-                     "--expt-relaxed-constexpr",
-                     "--expt-extended-lambda",
-                     "--use_fast_math",
--                ] + version_dependent_macros + generator_flag + cc_flag,
-+                ] + version_dependent_macros + generator_flag,
-             },
-             include_dirs=[os.path.join(this_dir, "apex/contrib/csrc/layer_norm")],
-         )
-@@ -703,17 +665,18 @@ if has_flag("--fmha", "APEX_FMHA"):
-     if bare_metal_version < Version("11.0"):
-         raise RuntimeError("--fmha only supported on sm_80 and sm_90 GPUs")
- 
-+    # The fmha kernels use sm_80 MMA instructions, so select architectures from
-+    # TORCH_CUDA_ARCH_LIST but drop anything below 8.0 (torch would otherwise also
-+    # try to build the unsupported sm_75 target).
-     cc_flag = []
--    cc_flag.append("-gencode")
--    cc_flag.append("arch=compute_80,code=sm_80")
--    if bare_metal_version >= Version("11.8"):
--        cc_flag.append("-gencode")
--        cc_flag.append("arch=compute_90,code=sm_90")
--    if bare_metal_version >= Version("12.8"):
--        cc_flag.append("-gencode")
--        cc_flag.append("arch=compute_100,code=sm_100")
--        cc_flag.append("-gencode")
--        cc_flag.append("arch=compute_120,code=sm_120")
-+    for arch in os.environ["TORCH_CUDA_ARCH_LIST"].replace(" ", ";").split(";"):
-+        capability = arch.removesuffix("+PTX")
-+        if not capability or Version(capability) < Version("8.0"):
-+            continue
-+        num = capability.replace(".", "")
-+        cc_flag += ["-gencode", f"arch=compute_{num},code=sm_{num}"]
-+        if arch.endswith("+PTX"):
-+            cc_flag += ["-gencode", f"arch=compute_{num},code=compute_{num}"]
- 
-     ext_modules.append(
-         CUDAExtension(
-@@ -755,25 +718,7 @@ if has_flag("--fast_multihead_attn", "APEX_FAST_MULTIHEAD_ATTN"):
-         sys.argv.remove("--fast_multihead_attn")
-     raise_if_cuda_home_none("--fast_multihead_attn")
- 
--    cc_flag = []
--    cc_flag.append("-gencode")
--    cc_flag.append("arch=compute_70,code=sm_70")
--
--    if bare_metal_version >= Version("11.0"):
--        cc_flag.append("-gencode")
--        cc_flag.append("arch=compute_80,code=sm_80")
--    if bare_metal_version >= Version("11.1"):
--        cc_flag.append("-gencode")
--        cc_flag.append("arch=compute_86,code=sm_86")
--    if bare_metal_version >= Version("11.8"):
--        cc_flag.append("-gencode")
--        cc_flag.append("arch=compute_90,code=sm_90")
--    if bare_metal_version >= Version("12.8"):
--        cc_flag.append("-gencode")
--        cc_flag.append("arch=compute_100,code=sm_100")
--        cc_flag.append("-gencode")
--        cc_flag.append("arch=compute_120,code=sm_120")
--
-+    # Architectures are selected via TORCH_CUDA_ARCH_LIST instead of a hard-coded list.
-     subprocess.run(["git", "submodule", "update", "--init", "apex/contrib/csrc/multihead_attn/cutlass"])
-     ext_modules.append(
-         CUDAExtension(
-@@ -800,8 +745,7 @@ if has_flag("--fast_multihead_attn", "APEX_FAST_MULTIHEAD_ATTN"):
-                     "--use_fast_math",
-                 ]
-                 + version_dependent_macros
--                + generator_flag
--                + cc_flag,
-+                + generator_flag,
-             },
-             include_dirs=[
-                 os.path.join(this_dir, "apex/contrib/csrc/multihead_attn/cutlass/include/"),
diff --git a/pkgs/development/python-modules/apex/fix-cudnn-frontend-compat.patch b/pkgs/development/python-modules/apex/fix-cudnn-frontend-compat.patch
deleted file mode 100644
index a9b6fdb050ee..000000000000
--- a/pkgs/development/python-modules/apex/fix-cudnn-frontend-compat.patch
+++ /dev/null
@@ -1,201 +0,0 @@
-diff --git a/apex/contrib/csrc/bottleneck/bottleneck.cpp b/apex/contrib/csrc/bottleneck/bottleneck.cpp
-index e80607c..b85e3fe 100644
---- a/apex/contrib/csrc/bottleneck/bottleneck.cpp
-+++ b/apex/contrib/csrc/bottleneck/bottleneck.cpp
-@@ -621,7 +621,7 @@ run_conv_scale_bias_add_activation(int64_t* x_dim_padded,
-         DEBUG_CUDNN_MSG(log_buf, "variantPack " << variantPack.describe());
-         cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
-         checkCudnnErr(status);
--        cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+        if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
-     } catch (cudnn_frontend::cudnnException e) {
-       std::cout << log_buf.str() << "[ERROR] Exception " << e.what() << std::endl;
-     }
-@@ -749,7 +749,7 @@ run_conv_scale_bias(int64_t* x_dim_padded,
-         DEBUG_CUDNN_MSG(log_buf, "variantPack " << variantPack.describe());
-         cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
-         checkCudnnErr(status);
--        cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+        if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
-     } catch (cudnn_frontend::cudnnException e) {
-       std::cout << log_buf.str() << "[ERROR] Exception " << e.what() << std::endl;
-     }
-@@ -877,7 +877,7 @@ run_dconv_drelu_dscale(int64_t* x_dim_padded,
-         DEBUG_CUDNN_MSG(log_buf, "variantPack " << variantPack.describe());
-         cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
-         checkCudnnErr(status);
--        cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+        if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
-     } catch (cudnn_frontend::cudnnException e) {
-       std::cout << log_buf.str() << "[ERROR] Exception " << e.what() << std::endl;
-     }
-@@ -983,7 +983,7 @@ run_dconv(int64_t* x_dim_padded,
-         DEBUG_CUDNN_MSG(log_buf, "variantPack " << variantPack.describe());
-         cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
-         checkCudnnErr(status);
--        cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+        if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
-     } catch (cudnn_frontend::cudnnException e) {
-       std::cout << log_buf.str() << "[ERROR] Exception " << e.what() << std::endl;
-     }
-@@ -1093,7 +1093,7 @@ run_dconv_add(int64_t* x_dim_padded,
-         DEBUG_CUDNN_MSG(log_buf, "variantPack " << variantPack.describe());
-         cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
-         checkCudnnErr(status);
--        cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+        if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
-     } catch (cudnn_frontend::cudnnException e) {
-       std::cout << log_buf.str() << "[ERROR] Exception " << e.what() << std::endl;
-     }
-@@ -2242,7 +2242,7 @@ run_conv_add_scale_bias_activation(int64_t* x_dim_padded,
-         DEBUG_CUDNN_MSG(log_buf, "variantPack " << variantPack.describe());
-         cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
-         checkCudnnErr(status);
--        cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+        if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
-     } catch (cudnn_frontend::cudnnException e) {
-       std::cout << log_buf.str() << "[ERROR] Exception " << e.what() << std::endl;
-     }
-@@ -2497,7 +2497,7 @@ run_conv_scale_bias_add_activation_mask(int64_t* x_dim_padded,
- 	  DEBUG_CUDNN_MSG(log_buf, "variantPack " << variantPack.describe());
- 	  cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
- 	  checkCudnnErr(status);
--	  cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+	  if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
- 	} else {
- 
- 	  std::array<cudnn_frontend::Operation const*, 9> ops = {&conv_op, &scale_op, &bias_op, &act_op, &genIndex_op, &lessThan_op, &greaterThan_op, &logicalOr_op, &selection_op};
-@@ -2532,7 +2532,7 @@ run_conv_scale_bias_add_activation_mask(int64_t* x_dim_padded,
- 	  DEBUG_CUDNN_MSG(log_buf, "variantPack " << variantPack.describe());
- 	  cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
- 	  checkCudnnErr(status);
--	  cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+	  if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
- 	}
-     } catch (cudnn_frontend::cudnnException e) {
-       std::cout << log_buf.str() << "[ERROR] Exception " << e.what() << std::endl;
-@@ -2679,7 +2679,7 @@ run_dconv_add_drelu_dscale(int64_t* x_dim_padded,
-         DEBUG_CUDNN_MSG(log_buf, "variantPack " << variantPack.describe());
-         cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
-         checkCudnnErr(status);
--        cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+        if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
-     } catch (cudnn_frontend::cudnnException e) {
-       std::cout << log_buf.str() << "[ERROR] Exception " << e.what() << std::endl;
-     }
-@@ -2898,7 +2898,7 @@ run_dconv_drelu_dscale_mask(int64_t* x_dim_padded,
-         DEBUG_CUDNN_MSG(log_buf, "variantPack " << variantPack.describe());
-         cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
-         checkCudnnErr(status);
--        cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+        if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
-     } catch (cudnn_frontend::cudnnException e) {
-       std::cout << log_buf.str() << "[ERROR] Exception " << e.what() << std::endl;
-     }
-diff --git a/apex/contrib/csrc/conv_bias_relu/conv_bias_relu.cpp b/apex/contrib/csrc/conv_bias_relu/conv_bias_relu.cpp
-index 5fbe537..14be67b 100644
---- a/apex/contrib/csrc/conv_bias_relu/conv_bias_relu.cpp
-+++ b/apex/contrib/csrc/conv_bias_relu/conv_bias_relu.cpp
-@@ -345,7 +345,7 @@ run_conv_bias(int64_t* x_dim,
-         DEBUG_CUDNN_MSG(log_buf, "variantPack " << variantPack.describe());
-         cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
-         checkCudnnErr(status);
--        cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+        if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
-     } catch (cudnn_frontend::cudnnException e) {
-       std::cout << log_buf.str() << "[ERROR] Exception " << e.what() << std::endl;
-     }
-@@ -562,7 +562,7 @@ run_conv_bias_mask_relu(int64_t* x_dim,
-         DEBUG_CUDNN_MSG(log_buf, "variantPack " << variantPack.describe());
-         cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
-         checkCudnnErr(status);
--        cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+        if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
-     } catch (cudnn_frontend::cudnnException e) {
-       std::cout << log_buf.str() << "[ERROR] Exception " << e.what() << std::endl;
-     }
-@@ -781,7 +781,7 @@ run_conv_cscale_cbias_relu(int64_t* x_dim,
-         DEBUG_CUDNN_MSG(log_buf, "variantPack " << variantPack.describe());
-         cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
-         checkCudnnErr(status);
--        cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+        if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
-     } catch (cudnn_frontend::cudnnException e) {
-       std::cout << log_buf.str() << "[ERROR] Exception " << e.what() << std::endl;
-     }
-@@ -961,7 +961,7 @@ run_conv_bias_relu(int64_t* x_dim,
-         DEBUG_CUDNN_MSG(log_buf, "variantPack " << variantPack.describe());
-         cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
-         checkCudnnErr(status);
--        cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+        if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
-     } catch (cudnn_frontend::cudnnException e) {
-       std::cout << log_buf.str() << "[ERROR] Exception " << e.what() << std::endl;
-     }
-@@ -1107,7 +1107,7 @@ run_drelu_dscale(int64_t* dy_dim,
-         DEBUG_CUDNN_MSG(log_buf, "variantPack " << variantPack.describe());
-         cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
-         checkCudnnErr(status);
--        cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+        if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
-     } catch (cudnn_frontend::cudnnException e) {
-         std::cout << log_buf.str() << "[ERROR] Exception " << e.what() << std::endl;
-     }
-@@ -1241,7 +1241,7 @@ run_drelu_dbias(int64_t* dy_dim,
- 	DEBUG_CUDNN_MSG(log_buf, "variantPack " << variantPack.describe());
- 	cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
- 	checkCudnnErr(status);
--	cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+	if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
-     } catch (cudnn_frontend::cudnnException e) {
-         std::cout << log_buf.str() << "[ERROR] Exception " << e.what() << std::endl;
-     }
-@@ -1418,7 +1418,7 @@ run_dconv_drelu_dbias(int64_t* x_dim,
- 	DEBUG_CUDNN_MSG(log_buf, "variantPack " << variantPack.describe());
- 	cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
- 	checkCudnnErr(status);
--	cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+	if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
-     } catch (cudnn_frontend::cudnnException e) {
-         std::cout << log_buf.str() << "[ERROR] Exception " << e.what() << std::endl;
-     }
-@@ -1548,7 +1548,7 @@ run_dconv(int64_t* x_dim,
-         DEBUG_CUDNN_MSG(log_buf, "variantPack " << variantPack.describe());
-         cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
-         checkCudnnErr(status);
--        cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+        if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
-     } catch (cudnn_frontend::cudnnException e) {
-       std::cout << log_buf.str() << "[ERROR] Exception " << e.what() << std::endl;
-     }
-@@ -1638,7 +1638,7 @@ run_dbias(int64_t* x_dim,
- 	DEBUG_CUDNN_MSG(log_buf, "variantPack " << variantPack.describe());
- 	cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
- 	checkCudnnErr(status);
--	cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+	if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
-     } catch (cudnn_frontend::cudnnException e) {
-         std::cout << log_buf.str() << "[ERROR] Exception " << e.what() << std::endl;
-     }
-diff --git a/apex/contrib/csrc/cudnn_gbn/norm_sample.cpp b/apex/contrib/csrc/cudnn_gbn/norm_sample.cpp
-index e145021..ea2eafc 100644
---- a/apex/contrib/csrc/cudnn_gbn/norm_sample.cpp
-+++ b/apex/contrib/csrc/cudnn_gbn/norm_sample.cpp
-@@ -273,7 +273,7 @@ void execute_batch_norm_forward(cudnn_frontend::ExecutionPlan plan,
-       .build();
-     //std::cout << "variantPack " << variantPack.describe() << std::endl;
-     cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());    
--    cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+    if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
- 
-     // Reset local communication buffer
-     cudaMemsetAsync(peer_devPtrs[rank_id], 0, peer_size*4, stream);
-@@ -463,7 +463,7 @@ void execute_batch_norm_backward(cudnn_frontend::ExecutionPlan plan,
-       .build();
-     cudnnStatus_t status = cudnnBackendExecute(handle_, plan.get_raw_desc(), variantPack.get_raw_desc());
- 
--    cudnn_frontend::throw_if([status]() { return (status != CUDNN_STATUS_SUCCESS); }, "Plan execute error", status);
-+    if (status != CUDNN_STATUS_SUCCESS) { throw cudnn_frontend::cudnnException("Plan execute error", status); }
- 
-     // Reset local communication buffer
-     cudaMemsetAsync(peer_devPtrs[rank_id], 0, peer_size*4, stream);
