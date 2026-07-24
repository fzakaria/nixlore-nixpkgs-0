From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] python3Packages.torch: preserve numerical and runtime boundary contracts
Date: Fri, 24 Jul 2026 02:02:57 +0000
Message-ID: <545092.patch.336f9b4dbb90@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/336f9b4dbb90902604e40d989d60471102af9221
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct NNPACK array and alias handling, CSR reduction dtype and stride semantics, and symmetric-memory socket bounds. Respect CUDA launch limits and asynchronous matrix-multiplication eligibility, and decode cuDNN version components.

Assisted-by: Codex
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../packages/writeGpuTestPython.nix           |   7 +-
 .../torch/source/async-mm-eligibility.patch   |  97 +++
 .../torch/source/cuda-launch-bounds.patch     | 129 +++
 .../torch/source/cudnn-version-display.patch  |  52 ++
 .../python-modules/torch/source/default.nix   |  50 +-
 .../source/nnpack-psimd-array-contracts.patch | 771 ++++++++++++++++++
 .../source/sparse-csr-empty-values.patch      |  83 ++
 .../source/sparse-csr-reduction-dtypes.patch  | 320 ++++++++
 .../source/symmetric-memory-socket-path.patch |  32 +
 .../torch/tests/csr-reductions.py             | 208 +++++
 .../torch/tests/nnpack-input-pointers.h       |  39 +
 .../python-modules/torch/tests/nnpack-psimd.c | 173 ++++
 .../torch/tests/nnpack-psimd.md               |  50 ++
 .../torch/tests/nnpack-psimd.nix              |  52 ++
 .../torch/tests/symm-mem-socket-name.nix      |  30 +
 .../torch/tests/symm-mem-socket-name.py       |  85 ++
 16 files changed, 2173 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/python-modules/torch/source/async-mm-eligibility.patch
 create mode 100644 pkgs/development/python-modules/torch/source/cuda-launch-bounds.patch
 create mode 100644 pkgs/development/python-modules/torch/source/cudnn-version-display.patch
 create mode 100644 pkgs/development/python-modules/torch/source/nnpack-psimd-array-contracts.patch
 create mode 100644 pkgs/development/python-modules/torch/source/sparse-csr-empty-values.patch
 create mode 100644 pkgs/development/python-modules/torch/source/sparse-csr-reduction-dtypes.patch
 create mode 100644 pkgs/development/python-modules/torch/source/symmetric-memory-socket-path.patch
 create mode 100644 pkgs/development/python-modules/torch/tests/csr-reductions.py
 create mode 100644 pkgs/development/python-modules/torch/tests/nnpack-input-pointers.h
 create mode 100644 pkgs/development/python-modules/torch/tests/nnpack-psimd.c
 create mode 100644 pkgs/development/python-modules/torch/tests/nnpack-psimd.md
 create mode 100644 pkgs/development/python-modules/torch/tests/nnpack-psimd.nix
 create mode 100644 pkgs/development/python-modules/torch/tests/symm-mem-socket-name.nix
 create mode 100644 pkgs/development/python-modules/torch/tests/symm-mem-socket-name.py

diff --git a/pkgs/development/cuda-modules/packages/writeGpuTestPython.nix b/pkgs/development/cuda-modules/packages/writeGpuTestPython.nix
index ea7a52e6fe2c..7b3f47cda3f3 100644
--- a/pkgs/development/cuda-modules/packages/writeGpuTestPython.nix
+++ b/pkgs/development/cuda-modules/packages/writeGpuTestPython.nix
@@ -35,9 +35,10 @@ let
           "name"
         ]
         // {
+          # Preserve argument boundaries in makeWrapperArgs.
+          __structuredAttrs = true;
           inherit content;
           nativeBuildInputs = args.nativeBuildInputs or [ ] ++ [ makeWrapper ];
-          passAsFile = args.passAsFile or [ ] ++ [ "content" ];
         }
       )
       ''
@@ -45,11 +46,11 @@ let
         cat << EOF >"$out/bin/$name"
         #!${lib.getExe interpreter}
         EOF
-        cat "$contentPath" >>"$out/bin/$name"
+        printf '%s' "$content" >>"$out/bin/$name"
         chmod +x "$out/bin/$name"
 
         if [[ -n "''${makeWrapperArgs+''${makeWrapperArgs[@]}}" ]] ; then
-          wrapProgram "$out/bin/$name" ''${makeWrapperArgs[@]}
+          wrapProgram "$out/bin/$name" "''${makeWrapperArgs[@]}"
         fi
       '';
   tester' = tester.overrideAttrs (oldAttrs: {
diff --git a/pkgs/development/python-modules/torch/source/async-mm-eligibility.patch b/pkgs/development/python-modules/torch/source/async-mm-eligibility.patch
new file mode 100644
index 000000000000..46bae374f882
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/async-mm-eligibility.patch
@@ -0,0 +1,97 @@
+From 2bde067ba4ca22951e9630d678de202a40734fec Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:29:12 -0700
+Subject: [PATCH] Restrict asynchronous matmul to its supported device and
+ layouts
+
+Keep the Hopper AsyncMM specialization behind its actual eligibility requirements.
+
+Based on PyTorch v2.14.1.
+---
+ torch/csrc/distributed/c10d/cuda/AsyncMM.cu   |  4 ++
+ .../distributed/_symmetric_memory/__init__.py | 44 ++++++++++++++-----
+ 2 files changed, 37 insertions(+), 11 deletions(-)
+
+diff --git a/torch/csrc/distributed/c10d/cuda/AsyncMM.cu b/torch/csrc/distributed/c10d/cuda/AsyncMM.cu
+index 2bec14b..4c65fb0 100644
+--- a/torch/csrc/distributed/c10d/cuda/AsyncMM.cu
++++ b/torch/csrc/distributed/c10d/cuda/AsyncMM.cu
+@@ -241,6 +241,10 @@ at::Tensor async_input_mm_out(
+   TORCH_CHECK_EQ(out.sizes()[1], N);
+ 
+ #if defined(BUILD_ASYNC_MM_KERNEL)
++  const auto* props = at::cuda::getDeviceProperties(a.get_device());
++  TORCH_CHECK(
++      props->major == 9 && props->minor == 0,
++      "async_input_mm requires a Hopper (sm_90a) GPU");
+   const bool is_b_row_major = b.is_contiguous();
+   DISPATCH_LAYOUT_B(is_b_row_major, [&]() {
+     // TODO(yifu): tuning
+diff --git a/torch/distributed/_symmetric_memory/__init__.py b/torch/distributed/_symmetric_memory/__init__.py
+index 7edd0ef..db5edf5 100644
+--- a/torch/distributed/_symmetric_memory/__init__.py
++++ b/torch/distributed/_symmetric_memory/__init__.py
+@@ -967,7 +967,10 @@ def _fused_all_gather_matmul(
+         A, out = _fused_all_gather_matmul_native(
+             A_shard.flatten(0, -2), Bs[0], group_name
+         )
+-        return A.view(*leading_dims, -1), [out.view(*leading_dims, -1)]
++        return (
++            A.view(*leading_dims, -1) if return_A else None,
++            [out.view(*leading_dims, -1)],
++        )
+ 
+     if _should_use_multimem_all_gather_matmul(
+         A_shard, gather_dim, group_name, return_A
+@@ -994,22 +997,41 @@ def _should_use_fused_all_gather_matmul_native(
+     gather_dim: int,
+     group_name: c10d.GroupName,
+ ) -> bool:
++    # This specialization uses Hopper-only WGMMA, not the portable MMA path.
++    if (
++        os.getenv("TORCH_SYMM_MEM_ENABLE_NATIVE_ASYNC_TP") != "1"
++        or os.name == "nt"
++        or torch.version.hip is not None
++        or A_shard.device.type != "cuda"
++        or torch.cuda.get_device_capability(A_shard.device) != (9, 0)
++        or not {"sm_90a", "compute_90a"}.intersection(torch.cuda.get_arch_list())
++        or A_shard.dtype != torch.bfloat16
++        or len(Bs) != 1
++    ):
++        return False
++
++    B = Bs[0]
+     group = c10d._resolve_process_group(group_name)
+     local_M = math.prod(A_shard.shape[:-1])
+ 
+     return (
+-        "TORCH_SYMM_MEM_ENABLE_NATIVE_ASYNC_TP" in os.environ
+-        and torch.cuda.is_available()
+-        and A_shard.device.type == "cuda"
+-        and A_shard.is_contiguous()
++        A_shard.is_contiguous()
+         and gather_dim == 0
+-        # _async_input_mm requires local_M to be divisible by world_size.
+-        and local_M % group.size() == 0
+-        # _async_input_mm outperforms the decomposition-based approach when the
+-        # global M is small.
++        # Each signalled chunk must consist of whole 128-row kernel tiles.
++        and local_M % 128 == 0
++        # The native kernel outperforms decomposition when the global M is small.
+         and 2048 < local_M * group.size() <= 4096
+-        # _async_input_mm only supports a single B.
+-        and len(Bs) == 1
++        and B.dim() == 2
++        and B.device == A_shard.device
++        and B.dtype == A_shard.dtype
++        and B.shape[0] == A_shard.shape[-1]
++        and (B.is_contiguous() or B.t().is_contiguous())
++        # The BF16 TMA loads and output stores require 16-byte alignment.
++        and B.shape[0] > 0
++        and B.shape[0] % 8 == 0
++        and B.shape[1] > 0
++        and B.shape[1] % 8 == 0
++        and B.data_ptr() % 16 == 0
+     )
+ 
+ 
diff --git a/pkgs/development/python-modules/torch/source/cuda-launch-bounds.patch b/pkgs/development/python-modules/torch/source/cuda-launch-bounds.patch
new file mode 100644
index 000000000000..1033a2bb521e
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/cuda-launch-bounds.patch
@@ -0,0 +1,129 @@
+From 895f5e61ae3e8e422753117228b31f9d170f504f Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:29:12 -0700
+Subject: [PATCH] Respect CUDA resident-thread limits in launch bounds
+
+Respect resident-thread limits and retain valid launch bounds.
+
+Clamp AOT and JIT reduction hints to the available resident threads. For the
+one-warp sparse kernels, keep their block-size contract without imposing an
+unsupported minimum number of resident blocks. Throughput is not established
+by these correctness and compiler-metadata controls.
+
+Originally developed against PyTorch v2.13.0; default.nix selects the package version.
+---
+ aten/src/ATen/native/cuda/jit_utils.cpp       |  5 +++++
+ .../ATen/native/cuda/reduction_template.cuh   |  2 +-
+ .../cuda/SparseSemiStructuredApplyDense.cu    |  3 ++-
+ .../sparse/cuda/SparseSemiStructuredTile.cu   |  4 ++--
+ torch/headeronly/macros/Macros.h              | 20 +++++++++++--------
+ 5 files changed, 22 insertions(+), 12 deletions(-)
+
+diff --git a/aten/src/ATen/native/cuda/jit_utils.cpp b/aten/src/ATen/native/cuda/jit_utils.cpp
+index bd256a5..cc299e9 100644
+--- a/aten/src/ATen/native/cuda/jit_utils.cpp
++++ b/aten/src/ATen/native/cuda/jit_utils.cpp
+@@ -2,6 +2,7 @@
+ #include <c10/core/ScalarType.h>
+ #include <c10/util/irange.h>
+ #include <c10/util/hash.h>
++#include <algorithm>
+ #include <optional>
+ #include <ATen/jit_macros.h>
+ #include <ATen/cuda/CUDAContext.h>
+@@ -1408,6 +1409,10 @@ std::string generate_reduction_code(
+       env.s("vt0", std::to_string(vt0));
+       env.s("name", name);
+       env.s("max_threads_lb", std::to_string(max_threads_codegen));
++      // Match the AOT reduction bound using the device selected for this JIT.
++      const auto* props = at::cuda::getCurrentDeviceProperties();
++      env.s("min_blocks_lb", std::to_string(std::min(
++          4, props->maxThreadsPerMultiProcessor / max_threads_codegen)));
+       env.s("thread_work_size", std::to_string(thread_work_size));
+       // reductions don't support dynamic casting, so the only way to get nonstandard types
+       // is through input
+diff --git a/aten/src/ATen/native/cuda/reduction_template.cuh b/aten/src/ATen/native/cuda/reduction_template.cuh
+index 3be0cad..577a996 100644
+--- a/aten/src/ATen/native/cuda/reduction_template.cuh
++++ b/aten/src/ATen/native/cuda/reduction_template.cuh
+@@ -722,7 +722,7 @@ struct ReduceJitOp {
+ };
+ 
+ extern "C"
+-__launch_bounds__(${max_threads_lb}, 4)
++__launch_bounds__(${max_threads_lb}, ${min_blocks_lb})
+ __global__ void reduction_${name}_kernel(ReduceJitOp r){
+   r.run();
+ }
+diff --git a/aten/src/ATen/native/sparse/cuda/SparseSemiStructuredApplyDense.cu b/aten/src/ATen/native/sparse/cuda/SparseSemiStructuredApplyDense.cu
+index 364f33c..f5db569 100644
+--- a/aten/src/ATen/native/sparse/cuda/SparseSemiStructuredApplyDense.cu
++++ b/aten/src/ATen/native/sparse/cuda/SparseSemiStructuredApplyDense.cu
+@@ -47,7 +47,8 @@ struct Params {
+ };
+ 
+ template <bool kInputRowMajor = true, bool kOutputRowMajor = true>
+-__global__ void __launch_bounds__(32 /* num_threads */, 32) sparse_semi_structured_apply_dense_k(Params p) {
++C10_LAUNCH_BOUNDS_1(32)
++__global__ void sparse_semi_structured_apply_dense_k(Params p) {
+   using Fragment = cutlass::Array<uint16_t, 8>;
+ 
+   // Top-left of the 8x8 tile we own
+diff --git a/aten/src/ATen/native/sparse/cuda/SparseSemiStructuredTile.cu b/aten/src/ATen/native/sparse/cuda/SparseSemiStructuredTile.cu
+index 725e7b0..10e4d19 100644
+--- a/aten/src/ATen/native/sparse/cuda/SparseSemiStructuredTile.cu
++++ b/aten/src/ATen/native/sparse/cuda/SparseSemiStructuredTile.cu
+@@ -197,8 +197,8 @@ struct MetadataCutlass {
+ };
+ 
+ template <typename KT, typename Metadata, typename Algorithm>
+-__global__ void __launch_bounds__(32 /* num_threads */, 20)
+-    sparse_semi_structured_tile_kernel(
++C10_LAUNCH_BOUNDS_1(32)
++__global__ void sparse_semi_structured_tile_kernel(
+         typename KT::Params p,
+         Metadata metadata,
+         Algorithm algo) {
+diff --git a/torch/headeronly/macros/Macros.h b/torch/headeronly/macros/Macros.h
+index cef99df..722269f 100644
+--- a/torch/headeronly/macros/Macros.h
++++ b/torch/headeronly/macros/Macros.h
+@@ -266,14 +266,16 @@ using namespace c10::xpu;
+ // constants from
+ // (https://docs.nvidia.com/cuda/cuda-c-programming-guide/index.html#features-and-technical-specifications)
+ // The maximum number of threads per multiprocessor is 1024 for Turing
+-// architecture (7.5), 1536 for Geforce Ampere (8.6)/Jetson Orin (8.7), and
+-// 2048 for all other architectures. You'll get warnings if you exceed these
++// architecture (7.5), 1536 for Ampere (8.6/8.7), Ada (8.9), Thor
++// (10.1 before CUDA 13, 11.0 thereafter) and Blackwell (12.0/12.1),
++// and 2048 for the other supported architectures. You'll get warnings if you exceed these
+ // constants. Hence, the following macros adjust the input values from the user
+ // to resolve potential warnings.
+ #if __CUDA_ARCH__ == 750
+ constexpr uint32_t CUDA_MAX_THREADS_PER_SM = 1024;
+ #elif __CUDA_ARCH__ == 860 || __CUDA_ARCH__ == 870 || __CUDA_ARCH__ == 890 || \
+-    __CUDA_ARCH__ == 1200
++    __CUDA_ARCH__ == 1010 || __CUDA_ARCH__ == 1100 || __CUDA_ARCH__ == 1200 || \
++    __CUDA_ARCH__ == 1210
+ constexpr uint32_t CUDA_MAX_THREADS_PER_SM = 1536;
+ #else
+ constexpr uint32_t CUDA_MAX_THREADS_PER_SM = 2048;
+@@ -297,11 +299,13 @@ constexpr uint32_t CUDA_THREADS_PER_BLOCK_FALLBACK = 256;
+ #define C10_MAX_THREADS_PER_BLOCK(val)           \
+   (((val) <= CUDA_MAX_THREADS_PER_BLOCK) ? (val) \
+                                          : CUDA_THREADS_PER_BLOCK_FALLBACK)
+-#define C10_MIN_BLOCKS_PER_SM(threads_per_block, blocks_per_sm)        \
+-  ((((threads_per_block) * (blocks_per_sm) <= CUDA_MAX_THREADS_PER_SM) \
+-        ? (blocks_per_sm)                                              \
+-        : ((CUDA_MAX_THREADS_PER_SM + (threads_per_block) - 1) /       \
+-           (threads_per_block))))
++// Clamp against whole resident blocks, using the same block-size fallback as
++// C10_LAUNCH_BOUNDS_2. Rounding up can still request an impossible residency.
++#define C10_MIN_BLOCKS_PER_SM(threads_per_block, blocks_per_sm)              \
++  (((blocks_per_sm) <=                                                     \
++    CUDA_MAX_THREADS_PER_SM / C10_MAX_THREADS_PER_BLOCK(threads_per_block)) \
++       ? (blocks_per_sm)                                                  \
++       : CUDA_MAX_THREADS_PER_SM / C10_MAX_THREADS_PER_BLOCK(threads_per_block))
+ // C10_LAUNCH_BOUNDS is analogous to __launch_bounds__
+ #define C10_LAUNCH_BOUNDS_0 \
+   __launch_bounds__(        \
diff --git a/pkgs/development/python-modules/torch/source/cudnn-version-display.patch b/pkgs/development/python-modules/torch/source/cudnn-version-display.patch
new file mode 100644
index 000000000000..27ab8a471b2c
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/cudnn-version-display.patch
@@ -0,0 +1,52 @@
+From c6bcee2712da89de651aceba2ef70bb8572ac22b Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:29:12 -0700
+Subject: [PATCH] Decode current cuDNN versions in configuration diagnostics
+
+Display cuDNN version components instead of decoding its changing integer format.
+
+Originally developed against PyTorch v2.13.0; default.nix selects the package version.
+---
+ aten/src/ATen/cuda/detail/CUDAHooks.cpp | 17 +++++++++++------
+ 1 file changed, 11 insertions(+), 6 deletions(-)
+
+diff --git a/aten/src/ATen/cuda/detail/CUDAHooks.cpp b/aten/src/ATen/cuda/detail/CUDAHooks.cpp
+index 5f81407..6644502 100644
+--- a/aten/src/ATen/cuda/detail/CUDAHooks.cpp
++++ b/aten/src/ATen/cuda/detail/CUDAHooks.cpp
+@@ -453,16 +453,21 @@ std::string CUDAHooks::showConfig() const {
+ #if AT_CUDNN_ENABLED()
+ 
+ 
+-  auto printCudnnStyleVersion = [&](size_t v) {
+-    oss << (v / 1000) << '.' << (v / 100 % 10);
+-    if (v % 100 != 0) {
+-      oss << '.' << (v % 100);
++  auto printCudnnStyleVersion = [&](int major, int minor, int patch) {
++    oss << major << '.' << minor;
++    if (patch != 0) {
++      oss << '.' << patch;
+     }
+   };
+ 
+   size_t cudnnVersion = cudnnGetVersion();
+   oss << "  - CuDNN ";
+-  printCudnnStyleVersion(cudnnVersion);
++  // Query components directly: cuDNN 9 changed the packed integer encoding.
++  int major = 0, minor = 0, patch = 0;
++  AT_CUDNN_CHECK(cudnnGetProperty(MAJOR_VERSION, &major));
++  AT_CUDNN_CHECK(cudnnGetProperty(MINOR_VERSION, &minor));
++  AT_CUDNN_CHECK(cudnnGetProperty(PATCH_LEVEL, &patch));
++  printCudnnStyleVersion(major, minor, patch);
+   size_t cudnnCudartVersion = cudnnGetCudartVersion();
+   if (cudnnCudartVersion != CUDART_VERSION) {
+     oss << "  (built against CUDA ";
+@@ -472,7 +477,7 @@ std::string CUDAHooks::showConfig() const {
+   oss << '\n';
+   if (cudnnVersion != CUDNN_VERSION) {
+     oss << "    - Built with CuDNN ";
+-    printCudnnStyleVersion(CUDNN_VERSION);
++    printCudnnStyleVersion(CUDNN_MAJOR, CUDNN_MINOR, CUDNN_PATCHLEVEL);
+     oss << '\n';
+   }
+ #endif
diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 866487e7e54d..284c0969bbf2 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -330,6 +330,13 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   patches = [
     ./clang19-template-warning.patch
     ./cpp-extension-dependency-paths.patch
+    ./nnpack-psimd-array-contracts.patch
+    # Unmerged upstream fix, followed by the remaining reduction repairs below.
+    # https://github.com/pytorch/pytorch/pull/196216
+    ./sparse-csr-empty-values.patch
+    # Resolve reduction dtype before dispatch and keep wider accumulators
+    # separate from explicit result dtypes on both CPU and CUDA.
+    ./sparse-csr-reduction-dtypes.patch
   ]
   ++ lib.optionals (!(lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform)) [
     ./cross-blas-dot.patch
@@ -338,9 +345,15 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     # Link What You Use runs ldd on the linked HOST libraries.
     ./disable-cross-lwyu.patch
   ]
+  ++ lib.optionals (cudaSupport || rocmSupport) [
+    ./symmetric-memory-socket-path.patch
+  ]
   ++ lib.optionals cudaSupport [
     ./fix-cmake-cuda-toolkit.patch
     ./find-cuda-use-package-paths.patch
+    ./cuda-launch-bounds.patch
+    ./async-mm-eligibility.patch
+    ./cudnn-version-display.patch
 
     # Let CMake find CUPTI through the variables we export in `preConfigure`, so that the
     # `CUDA::cupti` target kineto requires gets defined
@@ -368,7 +381,10 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     ./no-bundle-aotriton.patch
   ];
 
-  postPatch =
+  postPatch = ''
+    cp ${../tests/csr-reductions.py} test/csr_reductions.py
+  ''
+  +
     # Publish the same CUDA public interface to installed Python JIT consumers.
     # pkg-config supplies cudart's transitive CRT/CCCL headers without copying
     # stdenv propagation logic into the installed helper.
@@ -863,9 +879,32 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     # To help debug when a package is broken due to CUDA support
     inherit brokenConditions;
     tests =
+      let
+        csrTester =
+          feature:
+          (cudaPackages.writeGpuTestPython.override { python3Packages = python.pkgs; }) {
+            name = "torch-csr-reductions" + lib.optionalString (feature == null) "-cpu";
+            inherit feature;
+            libraries = [ finalAttrs.finalPackage ];
+            makeWrapperArgs = lib.optionals (feature == null) [
+              "--add-flags"
+              "--device cpu"
+            ];
+          } (builtins.readFile ../tests/csr-reductions.py);
+      in
       callPackage ../tests {
         inherit rocmSupport cudaSupport;
       }
+      // {
+        nnpackPSIMD = buildPackages.callPackage ../tests/nnpack-psimd.nix {
+          inherit (finalAttrs) src;
+          nnpackPatch = ./nnpack-psimd-array-contracts.patch;
+        };
+        tester-csrReductionsCpu = csrTester null;
+      }
+      // lib.optionalAttrs (stdenv.buildPlatform.canExecute stdenv.hostPlatform) {
+        csrReductionsCpu = (csrTester null).gpuCheck;
+      }
       // lib.optionalAttrs (cudaSupport && cudaPackages.cudaAtLeast "12.9") {
         cudaArchitectures = callPackage ../tests/cuda-architectures.nix {
           inherit cudaPackages;
@@ -877,8 +916,15 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
           inherit cudaPackages python;
           torch = finalAttrs.finalPackage;
         };
+        tester-csrReductions = csrTester "cuda";
       }
-      ;
+      // lib.optionalAttrs (cudaSupport && stdenv.buildPlatform.canExecute stdenv.hostPlatform) {
+        symmetricMemorySocketName = callPackage ../tests/symm-mem-socket-name.nix {
+          inherit (finalAttrs) src;
+          torch = finalAttrs.finalPackage;
+          socketPatch = ./symmetric-memory-socket-path.patch;
+        };
+      };
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/torch/source/nnpack-psimd-array-contracts.patch b/pkgs/development/python-modules/torch/source/nnpack-psimd-array-contracts.patch
new file mode 100644
index 000000000000..216470cbfc53
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/nnpack-psimd-array-contracts.patch
@@ -0,0 +1,771 @@
+From 414a726354278ac2e01ceca7881fa05b1a41cd84 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Thu, 8 Oct 2026 22:17:50 -0700
+Subject: [PATCH] NNPACK: respect FFT array extents and derive guarded row
+ addresses
+
+Preserve flat tile construction, alias-safe real helpers, and deferred pointer formation. Derive each AoS load offset from the logical row and selected half base rather than maintaining mutable integer cursors. Arithmetic and public transform signatures remain unchanged. Based on NNPACK c07e3a0400713d546e0dea2d5466dd22ea389c73.
+
+Assisted-by: Codex (gpt-6-astra)
+Assisted-by: Codex (gpt-6.1-sol)
+---
+ .../NNPACK/src/psimd/2d-fourier-16x16.c       | 73 ++++++++-------
+ third_party/NNPACK/src/psimd/2d-fourier-8x8.c | 57 +++++++-----
+ third_party/NNPACK/src/psimd/fft/aos.h        | 92 ++++++++-----------
+ third_party/NNPACK/src/psimd/fft/real.h       | 26 ++++--
+ 4 files changed, 126 insertions(+), 122 deletions(-)
+
+diff --git a/third_party/NNPACK/src/psimd/2d-fourier-16x16.c b/third_party/NNPACK/src/psimd/2d-fourier-16x16.c
+index c165524..9e0af5d 100644
+--- a/third_party/NNPACK/src/psimd/2d-fourier-16x16.c
++++ b/third_party/NNPACK/src/psimd/2d-fourier-16x16.c
+@@ -14,6 +14,7 @@
+ 
+ union NNP_SIMD_ALIGN block16x16 {
+ 	float as_float[16][16];
++	float as_float_flat[256];
+ 	psimd_f32 as_psimd_f32[16][4];
+ };
+ 
+@@ -28,6 +29,7 @@ void nnp_fft16x16_with_offset__psimd(
+ 	const uint32_t simd_width = 4;
+ 	const uint32_t block_size = 16;
+ 	transform_stride /= sizeof(float);
++	size_t transform_offset = 0;
+ 
+ 	union block16x16 block;
+ 	if (column_count >= simd_width) {
+@@ -35,7 +37,7 @@ void nnp_fft16x16_with_offset__psimd(
+ 		const uint32_t column_end = column_offset + column_count;
+ 		const uint32_t zero_column_start = column_end & (-simd_width);
+ 		if (column_offset + simd_width >= zero_column_start) {
+-			float *restrict block_data = &block.as_float[0][0];
++			float *block_data = &block.as_float_flat[0];
+ 			for (uint32_t i = 0; i < block_size * block_size / (2 * simd_width); i++) {
+ 				psimd_store_f32(block_data,              zero);
+ 				psimd_store_f32(block_data + simd_width, zero);
+@@ -44,17 +46,21 @@ void nnp_fft16x16_with_offset__psimd(
+ 		} else {
+ 			for (uint32_t row = 0; row < block_size; row++) {
+ 				for (uint32_t column = 0; column < column_end; column += simd_width) {
+-					psimd_store_f32(&block.as_float[row][column], zero);
++					psimd_store_f32(&block.as_float_flat[row * 16 + column], zero);
+ 				}
+ 				for (uint32_t column = zero_column_start; column < block_size; column += simd_width) {
+-					psimd_store_f32(&block.as_float[row][column], zero);
++					psimd_store_f32(&block.as_float_flat[row * 16 + column], zero);
+ 				}
+ 			}
+ 		}
+ 
+ 		const float *restrict row0 = data;
+-		const float *restrict row8 = data + doz(block_size / 2, row_offset) * data_stride;
+-		float* restrict output = &block.as_float[0][column_offset];
++		/* An absent high half must not form a pointer beyond the input. */
++		const float *restrict row8 = data;
++		if (row_offset + row_count > block_size / 2) {
++			row8 += doz(block_size / 2, row_offset) * data_stride;
++		}
++		float* output = &block.as_float_flat[column_offset];
+ 		do {
+ 			const uint32_t column_block = min(column_count, simd_width);
+ 			row0 += column_block;
+@@ -69,7 +75,7 @@ void nnp_fft16x16_with_offset__psimd(
+ 		} while (column_count != 0);
+ 	} else {
+ 		const psimd_f32 zero = psimd_zero_f32();
+-		float *restrict block_data = &block.as_float[0][0];
++		float *block_data = &block.as_float_flat[0];
+ 		for (uint32_t i = 0; i < block_size * block_size / (2 * simd_width); i++) {
+ 			psimd_store_f32(block_data,              zero);
+ 			psimd_store_f32(block_data + simd_width, zero);
+@@ -84,9 +90,9 @@ void nnp_fft16x16_with_offset__psimd(
+ 
+ 		const uint32_t column = min(column_offset, block_size - simd_width);
+ 		psimd_fft16_real_f32(
+-			&block.as_float[row_offset][column], &block.as_float[max(row_offset, block_size / 2)][column],
++			&block.as_float_flat[row_offset * 16 + column], &block.as_float_flat[max(row_offset, block_size / 2) * 16 + column],
+ 			block_size, row_offset, row_count,
+-			&block.as_float[0][column], block_size);
++			&block.as_float_flat[column], block_size);
+ 	}
+ 
+ 	psimd_fft16_dualreal_f32(
+@@ -101,9 +107,9 @@ void nnp_fft16x16_with_offset__psimd(
+ 
+ 	for (size_t row = 0; row < block_size; row += 2) {
+ 		for (size_t column = 0; column < block_size / simd_width; column += 1) {
+-			psimd_store_f32(transform ,             block.as_psimd_f32[row][column]);
+-			psimd_store_f32(transform + simd_width, block.as_psimd_f32[row + 1][column]);
+-			transform += transform_stride;
++			psimd_store_f32(transform + transform_offset,             block.as_psimd_f32[row][column]);
++			psimd_store_f32(transform + transform_offset + simd_width, block.as_psimd_f32[row + 1][column]);
++			transform_offset += transform_stride;
+ 		}
+ 	}
+ }
+@@ -117,13 +123,14 @@ void nnp_ifft16x16_with_offset__psimd(
+ 	uint32_t row_offset, uint32_t column_offset)
+ {
+ 	transform_stride /= sizeof(float);
++	size_t transform_offset = 0;
+ 
+ 	union block16x16 block;
+ 	for (size_t row = 0; row < 16; row += 2) {
+ 		for (size_t column = 0; column < 4; column += 1) {
+-			block.as_psimd_f32[row][column] = psimd_load_f32(transform + 0);
+-			block.as_psimd_f32[row + 1][column] = psimd_load_f32(transform + 4);
+-			transform += transform_stride;
++			block.as_psimd_f32[row][column] = psimd_load_f32(transform + transform_offset + 0);
++			block.as_psimd_f32[row + 1][column] = psimd_load_f32(transform + transform_offset + 4);
++			transform_offset += transform_stride;
+ 		}
+ 	}
+ 
+@@ -141,7 +148,7 @@ void nnp_ifft16x16_with_offset__psimd(
+ 		block.as_psimd_f32[ 4][0], block.as_psimd_f32[ 5][0], block.as_psimd_f32[ 6][0], block.as_psimd_f32[ 7][0],
+ 		block.as_psimd_f32[ 8][0], block.as_psimd_f32[ 9][0], block.as_psimd_f32[10][0], block.as_psimd_f32[11][0],
+ 		block.as_psimd_f32[12][0], block.as_psimd_f32[13][0], block.as_psimd_f32[14][0], block.as_psimd_f32[15][0],
+-		&block.as_float[0][0], &block.as_float[8][0], 16);
++		&block.as_float_flat[0], &block.as_float_flat[128], 16);
+ 	const uint32_t column_end = column_offset + column_count;
+ 	if (column_end > 4) {
+ 		psimd_ifft16_real_f32(
+@@ -149,21 +156,21 @@ void nnp_ifft16x16_with_offset__psimd(
+ 			block.as_psimd_f32[ 4][1], block.as_psimd_f32[ 5][1], block.as_psimd_f32[ 6][1], block.as_psimd_f32[ 7][1],
+ 			block.as_psimd_f32[ 8][1], block.as_psimd_f32[ 9][1], block.as_psimd_f32[10][1], block.as_psimd_f32[11][1],
+ 			block.as_psimd_f32[12][1], block.as_psimd_f32[13][1], block.as_psimd_f32[14][1], block.as_psimd_f32[15][1],
+-			&block.as_float[0][4], &block.as_float[8][4], 16);
++			&block.as_float_flat[4], &block.as_float_flat[132], 16);
+ 		if (column_end > 8) {
+ 			psimd_ifft16_real_f32(
+ 				block.as_psimd_f32[ 0][2], block.as_psimd_f32[ 1][2], block.as_psimd_f32[ 2][2], block.as_psimd_f32[ 3][2],
+ 				block.as_psimd_f32[ 4][2], block.as_psimd_f32[ 5][2], block.as_psimd_f32[ 6][2], block.as_psimd_f32[ 7][2],
+ 				block.as_psimd_f32[ 8][2], block.as_psimd_f32[ 9][2], block.as_psimd_f32[10][2], block.as_psimd_f32[11][2],
+ 				block.as_psimd_f32[12][2], block.as_psimd_f32[13][2], block.as_psimd_f32[14][2], block.as_psimd_f32[15][2],
+-				&block.as_float[0][8], &block.as_float[8][8], 16);
++				&block.as_float_flat[8], &block.as_float_flat[136], 16);
+ 			if (column_end > 12) {
+ 				psimd_ifft16_real_f32(
+ 					block.as_psimd_f32[ 0][3], block.as_psimd_f32[ 1][3], block.as_psimd_f32[ 2][3], block.as_psimd_f32[ 3][3],
+ 					block.as_psimd_f32[ 4][3], block.as_psimd_f32[ 5][3], block.as_psimd_f32[ 6][3], block.as_psimd_f32[ 7][3],
+ 					block.as_psimd_f32[ 8][3], block.as_psimd_f32[ 9][3], block.as_psimd_f32[10][3], block.as_psimd_f32[11][3],
+ 					block.as_psimd_f32[12][3], block.as_psimd_f32[13][3], block.as_psimd_f32[14][3], block.as_psimd_f32[15][3],
+-					&block.as_float[0][12], &block.as_float[8][12], 16);
++					&block.as_float_flat[12], &block.as_float_flat[140], 16);
+ 			}
+ 		}
+ 	}
+@@ -184,13 +191,14 @@ void nnp_ifft16x16_with_bias__psimd(
+ 	uint32_t row_count, uint32_t column_count)
+ {
+ 	transform_stride /= sizeof(float);
++	size_t transform_offset = 0;
+ 
+ 	union block16x16 block;
+ 	for (size_t row = 0; row < 16; row += 2) {
+ 		for (size_t column = 0; column < 4; column += 1) {
+-			block.as_psimd_f32[row][column] = psimd_load_f32(transform + 0);
+-			block.as_psimd_f32[row + 1][column] = psimd_load_f32(transform + 4);
+-			transform += transform_stride;
++			block.as_psimd_f32[row][column] = psimd_load_f32(transform + transform_offset + 0);
++			block.as_psimd_f32[row + 1][column] = psimd_load_f32(transform + transform_offset + 4);
++			transform_offset += transform_stride;
+ 		}
+ 	}
+ 
+@@ -210,28 +218,28 @@ void nnp_ifft16x16_with_bias__psimd(
+ 		block.as_psimd_f32[ 4][0], block.as_psimd_f32[ 5][0], block.as_psimd_f32[ 6][0], block.as_psimd_f32[ 7][0],
+ 		block.as_psimd_f32[ 8][0], block.as_psimd_f32[ 9][0], block.as_psimd_f32[10][0], block.as_psimd_f32[11][0],
+ 		block.as_psimd_f32[12][0], block.as_psimd_f32[13][0], block.as_psimd_f32[14][0], block.as_psimd_f32[15][0],
+-		&block.as_float[0][0], &block.as_float[8][0], 16);
++		&block.as_float_flat[0], &block.as_float_flat[128], 16);
+ 	if (column_count > 4) {
+ 		psimd_ifft16_real_f32(
+ 			block.as_psimd_f32[ 0][1], block.as_psimd_f32[ 1][1], block.as_psimd_f32[ 2][1], block.as_psimd_f32[ 3][1],
+ 			block.as_psimd_f32[ 4][1], block.as_psimd_f32[ 5][1], block.as_psimd_f32[ 6][1], block.as_psimd_f32[ 7][1],
+ 			block.as_psimd_f32[ 8][1], block.as_psimd_f32[ 9][1], block.as_psimd_f32[10][1], block.as_psimd_f32[11][1],
+ 			block.as_psimd_f32[12][1], block.as_psimd_f32[13][1], block.as_psimd_f32[14][1], block.as_psimd_f32[15][1],
+-			&block.as_float[0][4], &block.as_float[8][4], 16);
++			&block.as_float_flat[4], &block.as_float_flat[132], 16);
+ 		if (column_count > 8) {
+ 			psimd_ifft16_real_f32(
+ 				block.as_psimd_f32[ 0][2], block.as_psimd_f32[ 1][2], block.as_psimd_f32[ 2][2], block.as_psimd_f32[ 3][2],
+ 				block.as_psimd_f32[ 4][2], block.as_psimd_f32[ 5][2], block.as_psimd_f32[ 6][2], block.as_psimd_f32[ 7][2],
+ 				block.as_psimd_f32[ 8][2], block.as_psimd_f32[ 9][2], block.as_psimd_f32[10][2], block.as_psimd_f32[11][2],
+ 				block.as_psimd_f32[12][2], block.as_psimd_f32[13][2], block.as_psimd_f32[14][2], block.as_psimd_f32[15][2],
+-				&block.as_float[0][8], &block.as_float[8][8], 16);
++				&block.as_float_flat[8], &block.as_float_flat[136], 16);
+ 			if (column_count > 12) {
+ 				psimd_ifft16_real_f32(
+ 					block.as_psimd_f32[ 0][3], block.as_psimd_f32[ 1][3], block.as_psimd_f32[ 2][3], block.as_psimd_f32[ 3][3],
+ 					block.as_psimd_f32[ 4][3], block.as_psimd_f32[ 5][3], block.as_psimd_f32[ 6][3], block.as_psimd_f32[ 7][3],
+ 					block.as_psimd_f32[ 8][3], block.as_psimd_f32[ 9][3], block.as_psimd_f32[10][3], block.as_psimd_f32[11][3],
+ 					block.as_psimd_f32[12][3], block.as_psimd_f32[13][3], block.as_psimd_f32[14][3], block.as_psimd_f32[15][3],
+-					&block.as_float[0][12], &block.as_float[8][12], 16);
++					&block.as_float_flat[12], &block.as_float_flat[140], 16);
+ 			}
+ 		}
+ 	}
+@@ -251,13 +259,14 @@ void nnp_ifft16x16_with_bias_with_relu__psimd(
+ 	uint32_t row_count, uint32_t column_count)
+ {
+ 	transform_stride /= sizeof(float);
++	size_t transform_offset = 0;
+ 
+ 	union block16x16 block;
+ 	for (size_t row = 0; row < 16; row += 2) {
+ 		for (size_t column = 0; column < 4; column += 1) {
+-			block.as_psimd_f32[row][column] = psimd_load_f32(transform + 0);
+-			block.as_psimd_f32[row + 1][column] = psimd_load_f32(transform + 4);
+-			transform += transform_stride;
++			block.as_psimd_f32[row][column] = psimd_load_f32(transform + transform_offset + 0);
++			block.as_psimd_f32[row + 1][column] = psimd_load_f32(transform + transform_offset + 4);
++			transform_offset += transform_stride;
+ 		}
+ 	}
+ 
+@@ -277,28 +286,28 @@ void nnp_ifft16x16_with_bias_with_relu__psimd(
+ 		block.as_psimd_f32[ 4][0], block.as_psimd_f32[ 5][0], block.as_psimd_f32[ 6][0], block.as_psimd_f32[ 7][0],
+ 		block.as_psimd_f32[ 8][0], block.as_psimd_f32[ 9][0], block.as_psimd_f32[10][0], block.as_psimd_f32[11][0],
+ 		block.as_psimd_f32[12][0], block.as_psimd_f32[13][0], block.as_psimd_f32[14][0], block.as_psimd_f32[15][0],
+-		&block.as_float[0][0], &block.as_float[8][0], 16);
++		&block.as_float_flat[0], &block.as_float_flat[128], 16);
+ 	if (column_count > 4) {
+ 		psimd_ifft16_real_f32(
+ 			block.as_psimd_f32[ 0][1], block.as_psimd_f32[ 1][1], block.as_psimd_f32[ 2][1], block.as_psimd_f32[ 3][1],
+ 			block.as_psimd_f32[ 4][1], block.as_psimd_f32[ 5][1], block.as_psimd_f32[ 6][1], block.as_psimd_f32[ 7][1],
+ 			block.as_psimd_f32[ 8][1], block.as_psimd_f32[ 9][1], block.as_psimd_f32[10][1], block.as_psimd_f32[11][1],
+ 			block.as_psimd_f32[12][1], block.as_psimd_f32[13][1], block.as_psimd_f32[14][1], block.as_psimd_f32[15][1],
+-			&block.as_float[0][4], &block.as_float[8][4], 16);
++			&block.as_float_flat[4], &block.as_float_flat[132], 16);
+ 		if (column_count > 8) {
+ 			psimd_ifft16_real_f32(
+ 				block.as_psimd_f32[ 0][2], block.as_psimd_f32[ 1][2], block.as_psimd_f32[ 2][2], block.as_psimd_f32[ 3][2],
+ 				block.as_psimd_f32[ 4][2], block.as_psimd_f32[ 5][2], block.as_psimd_f32[ 6][2], block.as_psimd_f32[ 7][2],
+ 				block.as_psimd_f32[ 8][2], block.as_psimd_f32[ 9][2], block.as_psimd_f32[10][2], block.as_psimd_f32[11][2],
+ 				block.as_psimd_f32[12][2], block.as_psimd_f32[13][2], block.as_psimd_f32[14][2], block.as_psimd_f32[15][2],
+-				&block.as_float[0][8], &block.as_float[8][8], 16);
++				&block.as_float_flat[8], &block.as_float_flat[136], 16);
+ 			if (column_count > 12) {
+ 				psimd_ifft16_real_f32(
+ 					block.as_psimd_f32[ 0][3], block.as_psimd_f32[ 1][3], block.as_psimd_f32[ 2][3], block.as_psimd_f32[ 3][3],
+ 					block.as_psimd_f32[ 4][3], block.as_psimd_f32[ 5][3], block.as_psimd_f32[ 6][3], block.as_psimd_f32[ 7][3],
+ 					block.as_psimd_f32[ 8][3], block.as_psimd_f32[ 9][3], block.as_psimd_f32[10][3], block.as_psimd_f32[11][3],
+ 					block.as_psimd_f32[12][3], block.as_psimd_f32[13][3], block.as_psimd_f32[14][3], block.as_psimd_f32[15][3],
+-					&block.as_float[0][12], &block.as_float[8][12], 16);
++					&block.as_float_flat[12], &block.as_float_flat[140], 16);
+ 			}
+ 		}
+ 	}
+diff --git a/third_party/NNPACK/src/psimd/2d-fourier-8x8.c b/third_party/NNPACK/src/psimd/2d-fourier-8x8.c
+index dd8d65e..4f97362 100644
+--- a/third_party/NNPACK/src/psimd/2d-fourier-8x8.c
++++ b/third_party/NNPACK/src/psimd/2d-fourier-8x8.c
+@@ -14,6 +14,7 @@
+ 
+ union NNP_SIMD_ALIGN block8x8 {
+ 	float as_float[8][8];
++	float as_float_flat[64];
+ 	psimd_f32 as_psimd_f32[8][2];
+ };
+ 
+@@ -28,11 +29,12 @@ void nnp_fft8x8_with_offset__psimd(
+ 	const uint32_t simd_width = 4;
+ 	const uint32_t block_size = 8;
+ 	transform_stride /= sizeof(float);
++	size_t transform_offset = 0;
+ 
+ 	union block8x8 block;
+ 	if (column_count >= simd_width) {
+ 		const psimd_f32 zero = psimd_zero_f32();
+-		float *restrict block_data = &block.as_float[0][0];
++		float *block_data = &block.as_float_flat[0];
+ 		const uint32_t column_end = column_offset + column_count;
+ 		if (column_offset != 0 && column_end != block_size) {
+ 			for (uint32_t row = 0; row < block_size; row++) {
+@@ -55,8 +57,12 @@ void nnp_fft8x8_with_offset__psimd(
+ 		}
+ 
+ 		const float *restrict row0 = data;
+-		const float *restrict row4 = data + doz(block_size / 2, row_offset) * data_stride;
+-		float* restrict output = &block.as_float[0][column_offset];
++		/* An absent high half must not form a pointer beyond the input. */
++		const float *restrict row4 = data;
++		if (row_offset + row_count > block_size / 2) {
++			row4 += doz(block_size / 2, row_offset) * data_stride;
++		}
++		float* output = &block.as_float_flat[column_offset];
+ 		do {
+ 			const uint32_t column_block = min(column_count, simd_width);
+ 			row0 += column_block;
+@@ -71,7 +77,7 @@ void nnp_fft8x8_with_offset__psimd(
+ 		} while (column_count != 0);
+ 	} else {
+ 		const psimd_f32 zero = psimd_zero_f32();
+-		float *restrict block_data = &block.as_float[0][0];
++		float *block_data = &block.as_float_flat[0];
+ 		for (uint32_t row = 0; row < block_size; row++) {
+ 			psimd_store_f32(block_data,              zero);
+ 			psimd_store_f32(block_data + simd_width, zero);
+@@ -86,9 +92,9 @@ void nnp_fft8x8_with_offset__psimd(
+ 
+ 		const uint32_t column = min(column_offset, block_size - simd_width);
+ 		psimd_fft8_real_f32(
+-			&block.as_float[row_offset][column], &block.as_float[max(row_offset, block_size / 2)][column],
++			&block.as_float_flat[row_offset * 8 + column], &block.as_float_flat[max(row_offset, block_size / 2) * 8 + column],
+ 			block_size, row_offset, row_count,
+-			&block.as_float[0][column], block_size);
++			&block.as_float_flat[column], block_size);
+ 	}
+ 
+ 	psimd_fft8_dualreal_f32(
+@@ -102,9 +108,9 @@ void nnp_fft8x8_with_offset__psimd(
+ 
+ 	for (size_t row = 0; row < block_size; row += 2) {
+ 		for (size_t column = 0; column < 2; column += 1) {
+-			psimd_store_f32(transform,              block.as_psimd_f32[row][column]);
+-			psimd_store_f32(transform + simd_width, block.as_psimd_f32[row + 1][column]);
+-			transform += transform_stride;
++			psimd_store_f32(transform + transform_offset,              block.as_psimd_f32[row][column]);
++			psimd_store_f32(transform + transform_offset + simd_width, block.as_psimd_f32[row + 1][column]);
++			transform_offset += transform_stride;
+ 		}
+ 	}
+ }
+@@ -118,13 +124,14 @@ void nnp_ifft8x8_with_offset__psimd(
+ 	uint32_t row_offset, uint32_t column_offset)
+ {
+ 	transform_stride /= sizeof(float);
++	size_t transform_offset = 0;
+ 
+ 	union block8x8 block;
+ 	for (size_t row = 0; row < 8; row += 2) {
+ 		for (size_t column = 0; column < 2; column += 1) {
+-			block.as_psimd_f32[row][column] = psimd_load_f32(transform + 0);
+-			block.as_psimd_f32[row + 1][column] = psimd_load_f32(transform + 4);
+-			transform += transform_stride;
++			block.as_psimd_f32[row][column] = psimd_load_f32(transform + transform_offset + 0);
++			block.as_psimd_f32[row + 1][column] = psimd_load_f32(transform + transform_offset + 4);
++			transform_offset += transform_stride;
+ 		}
+ 	}
+ 
+@@ -140,13 +147,13 @@ void nnp_ifft8x8_with_offset__psimd(
+ 	psimd_ifft8_real_f32(
+ 		block.as_psimd_f32[0][0], block.as_psimd_f32[1][0], block.as_psimd_f32[2][0], block.as_psimd_f32[3][0],
+ 		block.as_psimd_f32[4][0], block.as_psimd_f32[5][0], block.as_psimd_f32[6][0], block.as_psimd_f32[7][0],
+-		&block.as_float[0][0], &block.as_float[4][0], 8);
++		&block.as_float_flat[0], &block.as_float_flat[32], 8);
+ 	const uint32_t column_end = column_offset + column_count;
+ 	if (column_end > 4) {
+ 		psimd_ifft8_real_f32(
+ 			block.as_psimd_f32[0][1], block.as_psimd_f32[1][1], block.as_psimd_f32[2][1], block.as_psimd_f32[3][1],
+ 			block.as_psimd_f32[4][1], block.as_psimd_f32[5][1], block.as_psimd_f32[6][1], block.as_psimd_f32[7][1],
+-			&block.as_float[0][4], &block.as_float[4][4], 8);
++			&block.as_float_flat[4], &block.as_float_flat[36], 8);
+ 	}
+ 
+ 	for (size_t row = 0; row < row_count; row++) {
+@@ -165,13 +172,14 @@ void nnp_ifft8x8_with_bias__psimd(
+ 	uint32_t row_count, uint32_t column_count)
+ {
+ 	transform_stride /= sizeof(float);
++	size_t transform_offset = 0;
+ 
+ 	union block8x8 block;
+ 	for (size_t row = 0; row < 8; row += 2) {
+ 		for (size_t column = 0; column < 2; column += 1) {
+-			block.as_psimd_f32[row][column] = psimd_load_f32(transform + 0);
+-			block.as_psimd_f32[row + 1][column] = psimd_load_f32(transform + 4);
+-			transform += transform_stride;
++			block.as_psimd_f32[row][column] = psimd_load_f32(transform + transform_offset + 0);
++			block.as_psimd_f32[row + 1][column] = psimd_load_f32(transform + transform_offset + 4);
++			transform_offset += transform_stride;
+ 		}
+ 	}
+ 
+@@ -189,12 +197,12 @@ void nnp_ifft8x8_with_bias__psimd(
+ 	psimd_ifft8_real_f32(
+ 		block.as_psimd_f32[0][0], block.as_psimd_f32[1][0], block.as_psimd_f32[2][0], block.as_psimd_f32[3][0],
+ 		block.as_psimd_f32[4][0], block.as_psimd_f32[5][0], block.as_psimd_f32[6][0], block.as_psimd_f32[7][0],
+-		&block.as_float[0][0], &block.as_float[4][0], 8);
++		&block.as_float_flat[0], &block.as_float_flat[32], 8);
+ 	if (column_count > 4) {
+ 		psimd_ifft8_real_f32(
+ 			block.as_psimd_f32[0][1], block.as_psimd_f32[1][1], block.as_psimd_f32[2][1], block.as_psimd_f32[3][1],
+ 			block.as_psimd_f32[4][1], block.as_psimd_f32[5][1], block.as_psimd_f32[6][1], block.as_psimd_f32[7][1],
+-			&block.as_float[0][4], &block.as_float[4][4], 8);
++			&block.as_float_flat[4], &block.as_float_flat[36], 8);
+ 	}
+ 
+ 	for (size_t row = 0; row < row_count; row++) {
+@@ -212,13 +220,14 @@ void nnp_ifft8x8_with_bias_with_relu__psimd(
+ 	uint32_t row_count, uint32_t column_count)
+ {
+ 	transform_stride /= sizeof(float);
++	size_t transform_offset = 0;
+ 
+ 	union block8x8 block;
+ 	for (size_t row = 0; row < 8; row += 2) {
+ 		for (size_t column = 0; column < 2; column += 1) {
+-			block.as_psimd_f32[row][column] = psimd_load_f32(transform + 0);
+-			block.as_psimd_f32[row + 1][column] = psimd_load_f32(transform + 4);
+-			transform += transform_stride;
++			block.as_psimd_f32[row][column] = psimd_load_f32(transform + transform_offset + 0);
++			block.as_psimd_f32[row + 1][column] = psimd_load_f32(transform + transform_offset + 4);
++			transform_offset += transform_stride;
+ 		}
+ 	}
+ 
+@@ -236,12 +245,12 @@ void nnp_ifft8x8_with_bias_with_relu__psimd(
+ 	psimd_ifft8_real_f32(
+ 		block.as_psimd_f32[0][0], block.as_psimd_f32[1][0], block.as_psimd_f32[2][0], block.as_psimd_f32[3][0],
+ 		block.as_psimd_f32[4][0], block.as_psimd_f32[5][0], block.as_psimd_f32[6][0], block.as_psimd_f32[7][0],
+-		&block.as_float[0][0], &block.as_float[4][0], 8);
++		&block.as_float_flat[0], &block.as_float_flat[32], 8);
+ 	if (column_count > 4) {
+ 		psimd_ifft8_real_f32(
+ 			block.as_psimd_f32[0][1], block.as_psimd_f32[1][1], block.as_psimd_f32[2][1], block.as_psimd_f32[3][1],
+ 			block.as_psimd_f32[4][1], block.as_psimd_f32[5][1], block.as_psimd_f32[6][1], block.as_psimd_f32[7][1],
+-			&block.as_float[0][4], &block.as_float[4][4], 8);
++			&block.as_float_flat[4], &block.as_float_flat[36], 8);
+ 	}
+ 
+ 	for (size_t row = 0; row < row_count; row++) {
+diff --git a/third_party/NNPACK/src/psimd/fft/aos.h b/third_party/NNPACK/src/psimd/fft/aos.h
+index 6b8692e..111b5df 100644
+--- a/third_party/NNPACK/src/psimd/fft/aos.h
++++ b/third_party/NNPACK/src/psimd/fft/aos.h
+@@ -9,9 +9,11 @@
+ #include <psimd/butterfly.h>
+ 
+ 
++/* Only present rows are loaded. Keep offsets as integers so that advancing
++ * past the last present row does not form a pointer beyond the input. */
+ static inline void psimd_fft4_aos_f32(
+-	const float t_lo[restrict static 16],
+-	const float t_hi[restrict static 16],
++	const float *restrict t_lo,
++	const float *restrict t_hi,
+ 	size_t stride_t,
+ 	uint32_t row_start, uint32_t row_count,
+ 	psimd_f32 f0r[restrict static 1],
+@@ -28,16 +30,15 @@ static inline void psimd_fft4_aos_f32(
+ 	w0r = w0i = w1r = w1i = w2r = w2i = w3r = w3i = psimd_zero_f32();
+ 
+ 	const uint32_t row_end = row_start + row_count;
++	const uint32_t hi_start = row_start < 4 ? 4 : row_start;
+ 	if (row_start <= 0) {
+-		w0r = w2r = psimd_load_f32(t_lo);
+-		t_lo += stride_t;
++		w0r = w2r = psimd_load_f32(t_lo + (0 - row_start) * stride_t);
+ 		if (--row_count == 0) {
+ 			goto fft4_twiddle;
+ 		}
+ 	}
+ 	if (row_start <= 4 && row_end > 4) {
+-		w2r = psimd_load_f32(t_hi);
+-		t_hi += stride_t;
++		w2r = psimd_load_f32(t_hi + (4 - hi_start) * stride_t);
+ 		psimd_butterfly_f32(&w0r, &w2r);
+ 		if (--row_count == 0) {
+ 			goto fft4_twiddle;
+@@ -45,15 +46,13 @@ static inline void psimd_fft4_aos_f32(
+ 	}
+ 
+ 	if (row_start <= 1) {
+-		w0i = w2i = psimd_load_f32(t_lo);
+-		t_lo += stride_t;
++		w0i = w2i = psimd_load_f32(t_lo + (1 - row_start) * stride_t);
+ 		if (--row_count == 0) {
+ 			goto fft4_twiddle;
+ 		}
+ 	}
+ 	if (row_start <= 5 && row_end > 5) {
+-		w2i = psimd_load_f32(t_hi);
+-		t_hi += stride_t;
++		w2i = psimd_load_f32(t_hi + (5 - hi_start) * stride_t);
+ 		psimd_butterfly_f32(&w0i, &w2i);
+ 		if (--row_count == 0) {
+ 			goto fft4_twiddle;
+@@ -61,15 +60,13 @@ static inline void psimd_fft4_aos_f32(
+ 	}
+ 
+ 	if (row_start <= 2) {
+-		w1r = w3r = psimd_load_f32(t_lo);
+-		t_lo += stride_t;
++		w1r = w3r = psimd_load_f32(t_lo + (2 - row_start) * stride_t);
+ 		if (--row_count == 0) {
+ 			goto fft4_twiddle;
+ 		}
+ 	}
+ 	if (row_start <= 6 && row_end > 6) {
+-		w3r = psimd_load_f32(t_hi);
+-		t_hi += stride_t;
++		w3r = psimd_load_f32(t_hi + (6 - hi_start) * stride_t);
+ 		psimd_butterfly_f32(&w1r, &w3r);
+ 		if (--row_count == 0) {
+ 			goto fft4_twiddle;
+@@ -77,15 +74,13 @@ static inline void psimd_fft4_aos_f32(
+ 	}
+ 
+ 	if (row_start <= 3) {
+-		w1i = w3i = psimd_load_f32(t_lo);
+-		t_lo += stride_t;
++		w1i = w3i = psimd_load_f32(t_lo + (3 - row_start) * stride_t);
+ 		if (--row_count == 0) {
+ 			goto fft4_twiddle;
+ 		}
+ 	}
+ 	if (row_start <= 7 && row_end > 7) {
+-		w3i = psimd_load_f32(t_hi);
+-		t_hi += stride_t;
++		w3i = psimd_load_f32(t_hi + (7 - hi_start) * stride_t);
+ 		psimd_butterfly_f32(&w1i, &w3i);
+ 		if (--row_count == 0) {
+ 			goto fft4_twiddle;
+@@ -124,8 +119,8 @@ fft4_twiddle:
+ 
+ static inline void psimd_ifft4_aos_f32(
+ 	psimd_f32 w0r, psimd_f32 w0i, psimd_f32 w1r, psimd_f32 w1i, psimd_f32 w2r, psimd_f32 w2i, psimd_f32 w3r, psimd_f32 w3i,
+-	float t0[restrict static 16],
+-	float t2[restrict static 16],
++	float *restrict t0,
++	float *restrict t2,
+ 	size_t stride_t)
+ {
+ 	/* Bit reversal */
+@@ -183,8 +178,8 @@ static inline void psimd_ifft4_aos_f32(
+ }
+ 
+ static inline void psimd_fft8_aos_f32(
+-	const float t_lo[restrict static 32],
+-	const float t_hi[restrict static 32],
++	const float *restrict t_lo,
++	const float *restrict t_hi,
+ 	size_t stride_t,
+ 	uint32_t row_start, uint32_t row_count,
+ 	psimd_f32 f0r[restrict static 1],
+@@ -209,16 +204,15 @@ static inline void psimd_fft8_aos_f32(
+ 	w0r = w0i = w1r = w1i = w2r = w2i = w3r = w3i = w4r = w4i = w5r = w5i = w6r = w6i = w7r = w7i = psimd_zero_f32();
+ 
+ 	const uint32_t row_end = row_start + row_count;
++	const uint32_t hi_start = row_start < 8 ? 8 : row_start;
+ 	if (row_start <= 0) {
+-		w0r = w4r = psimd_load_f32(t_lo);
+-		t_lo += stride_t;
++		w0r = w4r = psimd_load_f32(t_lo + (0 - row_start) * stride_t);
+ 		if (--row_count == 0) {
+ 			goto fft8_twiddle;
+ 		}
+ 	}
+ 	if (row_start <= 8 && row_end > 8) {
+-		w4r = psimd_load_f32(t_hi);
+-		t_hi += stride_t;
++		w4r = psimd_load_f32(t_hi + (8 - hi_start) * stride_t);
+ 		psimd_butterfly_f32(&w0r, &w4r);
+ 		if (--row_count == 0) {
+ 			goto fft8_twiddle;
+@@ -226,15 +220,13 @@ static inline void psimd_fft8_aos_f32(
+ 	}
+ 
+ 	if (row_start <= 1) {
+-		w0i = w4i = psimd_load_f32(t_lo);
+-		t_lo += stride_t;
++		w0i = w4i = psimd_load_f32(t_lo + (1 - row_start) * stride_t);
+ 		if (--row_count == 0) {
+ 			goto fft8_twiddle;
+ 		}
+ 	}
+ 	if (row_start <= 9 && row_end > 9) {
+-		w4i = psimd_load_f32(t_hi);
+-		t_hi += stride_t;
++		w4i = psimd_load_f32(t_hi + (9 - hi_start) * stride_t);
+ 		psimd_butterfly_f32(&w0i, &w4i);
+ 		if (--row_count == 0) {
+ 			goto fft8_twiddle;
+@@ -242,15 +234,13 @@ static inline void psimd_fft8_aos_f32(
+ 	}
+ 
+ 	if (row_start <= 2) {
+-		w1r = w5r = psimd_load_f32(t_lo);
+-		t_lo += stride_t;
++		w1r = w5r = psimd_load_f32(t_lo + (2 - row_start) * stride_t);
+ 		if (--row_count == 0) {
+ 			goto fft8_twiddle;
+ 		}
+ 	}
+ 	if (row_start <= 10 && row_end > 10) {
+-		w5r = psimd_load_f32(t_hi);
+-		t_hi += stride_t;
++		w5r = psimd_load_f32(t_hi + (10 - hi_start) * stride_t);
+ 		psimd_butterfly_f32(&w1r, &w5r);
+ 		if (--row_count == 0) {
+ 			goto fft8_twiddle;
+@@ -258,15 +248,13 @@ static inline void psimd_fft8_aos_f32(
+ 	}
+ 
+ 	if (row_start <= 3) {
+-		w1i = w5i = psimd_load_f32(t_lo);
+-		t_lo += stride_t;
++		w1i = w5i = psimd_load_f32(t_lo + (3 - row_start) * stride_t);
+ 		if (--row_count == 0) {
+ 			goto fft8_twiddle;
+ 		}
+ 	}
+ 	if (row_start <= 11 && row_end > 11) {
+-		w5i = psimd_load_f32(t_hi);
+-		t_hi += stride_t;
++		w5i = psimd_load_f32(t_hi + (11 - hi_start) * stride_t);
+ 		psimd_butterfly_f32(&w1i, &w5i);
+ 		if (--row_count == 0) {
+ 			goto fft8_twiddle;
+@@ -274,15 +262,13 @@ static inline void psimd_fft8_aos_f32(
+ 	}
+ 
+ 	if (row_start <= 4) {
+-		w2r = w6r = psimd_load_f32(t_lo);
+-		t_lo += stride_t;
++		w2r = w6r = psimd_load_f32(t_lo + (4 - row_start) * stride_t);
+ 		if (--row_count == 0) {
+ 			goto fft8_twiddle;
+ 		}
+ 	}
+ 	if (row_start <= 12 && row_end > 12) {
+-		w6r = psimd_load_f32(t_hi);
+-		t_hi += stride_t;
++		w6r = psimd_load_f32(t_hi + (12 - hi_start) * stride_t);
+ 		psimd_butterfly_f32(&w2r, &w6r);
+ 		if (--row_count == 0) {
+ 			goto fft8_twiddle;
+@@ -290,15 +276,13 @@ static inline void psimd_fft8_aos_f32(
+ 	}
+ 
+ 	if (row_start <= 5) {
+-		w2i = w6i = psimd_load_f32(t_lo);
+-		t_lo += stride_t;
++		w2i = w6i = psimd_load_f32(t_lo + (5 - row_start) * stride_t);
+ 		if (--row_count == 0) {
+ 			goto fft8_twiddle;
+ 		}
+ 	}
+ 	if (row_start <= 13 && row_end > 13) {
+-		w6i = psimd_load_f32(t_hi);
+-		t_hi += stride_t;
++		w6i = psimd_load_f32(t_hi + (13 - hi_start) * stride_t);
+ 		psimd_butterfly_f32(&w2i, &w6i);
+ 		if (--row_count == 0) {
+ 			goto fft8_twiddle;
+@@ -306,15 +290,13 @@ static inline void psimd_fft8_aos_f32(
+ 	}
+ 
+ 	if (row_start <= 6) {
+-		w3r = w7r = psimd_load_f32(t_lo);
+-		t_lo += stride_t;
++		w3r = w7r = psimd_load_f32(t_lo + (6 - row_start) * stride_t);
+ 		if (--row_count == 0) {
+ 			goto fft8_twiddle;
+ 		}
+ 	}
+ 	if (row_start <= 14 && row_end > 14) {
+-		w7r = psimd_load_f32(t_hi);
+-		t_hi += stride_t;
++		w7r = psimd_load_f32(t_hi + (14 - hi_start) * stride_t);
+ 		psimd_butterfly_f32(&w3r, &w7r);
+ 		if (--row_count == 0) {
+ 			goto fft8_twiddle;
+@@ -322,15 +304,13 @@ static inline void psimd_fft8_aos_f32(
+ 	}
+ 
+ 	if (row_start <= 7) {
+-		w3i = w7i = psimd_load_f32(t_lo);
+-		t_lo += stride_t;
++		w3i = w7i = psimd_load_f32(t_lo + (7 - row_start) * stride_t);
+ 		if (--row_count == 0) {
+ 			goto fft8_twiddle;
+ 		}
+ 	}
+ 	if (row_start <= 15 && row_end > 15) {
+-		w7i = psimd_load_f32(t_hi);
+-		t_hi += stride_t;
++		w7i = psimd_load_f32(t_hi + (15 - hi_start) * stride_t);
+ 		psimd_butterfly_f32(&w3i, &w7i);
+ 		if (--row_count == 0) {
+ 			goto fft8_twiddle;
+@@ -420,8 +400,8 @@ fft8_twiddle:;
+ static inline void psimd_ifft8_aos_f32(
+ 	psimd_f32 w0r, psimd_f32 w0i, psimd_f32 w1r, psimd_f32 w1i, psimd_f32 w2r, psimd_f32 w2i, psimd_f32 w3r, psimd_f32 w3i,
+ 	psimd_f32 w4r, psimd_f32 w4i, psimd_f32 w5r, psimd_f32 w5i, psimd_f32 w6r, psimd_f32 w6i, psimd_f32 w7r, psimd_f32 w7i,
+-	float t_lo[restrict static 32],
+-	float t_hi[restrict static 32],
++	float *restrict t_lo,
++	float *restrict t_hi,
+ 	size_t stride_t)
+ {
+ 	/* Bit reversal */
+diff --git a/third_party/NNPACK/src/psimd/fft/real.h b/third_party/NNPACK/src/psimd/fft/real.h
+index d2d6cf9..1d6e600 100644
+--- a/third_party/NNPACK/src/psimd/fft/real.h
++++ b/third_party/NNPACK/src/psimd/fft/real.h
+@@ -6,12 +6,16 @@
+ #include <psimd/fft/aos.h>
+ 
+ 
++/* The input consists of row_count nonempty SIMD4 rows at stride_t, starting at
++ * row_offset. Either half may be absent; do not assume a fixed array extent.
++ * Output rows contain four floats at stride_f and may overlap the input;
++ * every input is loaded before any output is stored. */
+ static inline void psimd_fft8_real_f32(
+-	const float t0[restrict static 16],
+-	const float t4[restrict static 16],
++	const float *t0,
++	const float *t4,
+ 	size_t stride_t,
+ 	uint32_t row_offset, uint32_t row_count,
+-	float f[restrict static 1],
++	float *f,
+ 	size_t stride_f)
+ {
+ 	psimd_f32 w0r, w0i, w1r, w1i, w2r, w2i, w3r, w3i;
+@@ -49,11 +53,11 @@ static inline void psimd_fft8_real_f32(
+ }
+ 
+ static inline void psimd_fft16_real_f32(
+-	const float t0[restrict static 32],
+-	const float t8[restrict static 32],
++	const float *t0,
++	const float *t8,
+ 	size_t stride_t,
+ 	uint32_t row_offset, uint32_t row_count,
+-	float f[restrict static 1],
++	float *f,
+ 	size_t stride_f)
+ {
+ 	psimd_f32 w0r, w0i, w1r, w1i, w2r, w2i, w3r, w3i, w4r, w4i, w5r, w5i, w6r, w6i, w7r, w7i;
+@@ -118,10 +122,12 @@ static inline void psimd_fft16_real_f32(
+ 	psimd_store_f32(f + 15 * stride_f, f7i);
+ }
+ 
++/* Each output half has four SIMD4 rows at stride_t (eight for IFFT16).
++ * The extent depends on the stride rather than a fixed 16/32-float minimum. */
+ static inline void psimd_ifft8_real_f32(
+ 	psimd_f32 f0r, psimd_f32 f4r, psimd_f32 f1r, psimd_f32 f1i, psimd_f32 f2r, psimd_f32 f2i, psimd_f32 f3r, psimd_f32 f3i,
+-	float t0[restrict static 16],
+-	float t4[restrict static 16],
++	float *restrict t0,
++	float *restrict t4,
+ 	size_t stride_t)
+ {
+ 	/* Load inputs and scale */
+@@ -161,8 +167,8 @@ static inline void psimd_ifft8_real_f32(
+ static inline void psimd_ifft16_real_f32(
+ 	psimd_f32 f0r, psimd_f32 f8r, psimd_f32 f1r, psimd_f32 f1i, psimd_f32 f2r, psimd_f32 f2i, psimd_f32 f3r, psimd_f32 f3i,
+ 	psimd_f32 f4r, psimd_f32 f4i, psimd_f32 f5r, psimd_f32 f5i, psimd_f32 f6r, psimd_f32 f6i, psimd_f32 f7r, psimd_f32 f7i,
+-	float t0[restrict static 16],
+-	float t8[restrict static 16],
++	float *restrict t0,
++	float *restrict t8,
+ 	size_t stride_t)
+ {
+ 	/* Load inputs and scale */
diff --git a/pkgs/development/python-modules/torch/source/sparse-csr-empty-values.patch b/pkgs/development/python-modules/torch/source/sparse-csr-empty-values.patch
new file mode 100644
index 000000000000..79425bfa4e0e
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/sparse-csr-empty-values.patch
@@ -0,0 +1,83 @@
+From 8c0646d47562b5558f2a3fe3270499b696c2f19c Mon Sep 17 00:00:00 2001
+From: MaxXSoft <xingqizheng.xqz@alibaba-inc.com>
+Date: Mon, 7 Sep 2026 19:28:58 +0800
+Subject: [PATCH] Fix empty CSR full-reduction values shape on CPU and CUDA
+
+Fixes #196214
+
+`_sparse_csr_sum` and `_sparse_csr_prod` create an invalid CSR tensor when a 2-D empty/zero-nnz CSR is reduced over both sparse dimensions on CPU and CUDA. The result has `nnz == 0` and empty column indices, but its `values` is created with `at::empty({})`, which is a scalar containing one element rather than a 1-D empty tensor.
+
+This patch fixes these issues by using `at::empty({nnz})` to allocate a 1-D tensor with nnz elements, and add a test to cover this case.
+---
+ .../native/sparse/SparseCsrTensorMath.cpp     |  2 +-
+ .../native/sparse/cuda/SparseCsrTensorMath.cu |  2 +-
+ test/test_sparse_csr.py                       | 30 +++++++++++++++++++
+ 3 files changed, 32 insertions(+), 2 deletions(-)
+
+diff --git a/aten/src/ATen/native/sparse/SparseCsrTensorMath.cpp b/aten/src/ATen/native/sparse/SparseCsrTensorMath.cpp
+index 5ed0044..c766ab6 100644
+--- a/aten/src/ATen/native/sparse/SparseCsrTensorMath.cpp
++++ b/aten/src/ATen/native/sparse/SparseCsrTensorMath.cpp
+@@ -1283,7 +1283,7 @@ In [4]: %timeit torch.sum(t.values())
+     new_values = at::empty({1}, values.options().dtype(result_dtype));
+     new_values.fill_(value);
+   } else {
+-    new_values = at::empty({}, values.options().dtype(result_dtype));
++    new_values = at::empty({nnz}, values.options().dtype(result_dtype));
+   }
+   return at::native::_sparse_csr_tensor_unsafe(new_crow_indices, new_col_indices, new_values,
+                                                {1, std::min<int64_t>(1, sparse.size(1))},
+diff --git a/aten/src/ATen/native/sparse/cuda/SparseCsrTensorMath.cu b/aten/src/ATen/native/sparse/cuda/SparseCsrTensorMath.cu
+index 5331db6..baa616b 100644
+--- a/aten/src/ATen/native/sparse/cuda/SparseCsrTensorMath.cu
++++ b/aten/src/ATen/native/sparse/cuda/SparseCsrTensorMath.cu
+@@ -640,7 +640,7 @@ Tensor reduce_sparse_csr_dim01_cuda_template(const Tensor& sparse, ReductionOp r
+     gpu_reduce_kernel<scalar_t, scalar_t>(iter, func_wrapper<scalar_t>(rop), rop.identity_cpu());
+     new_values.copy_(new_values_acc);
+   } else {
+-    new_values = at::empty({}, values.options().dtype(result_dtype));
++    new_values = at::empty({nnz}, values.options().dtype(result_dtype));
+   }
+   Tensor new_col_indices = at::zeros({nnz}, ioptions);
+   Tensor new_crow_indices = at::tensor(ArrayRef<int64_t>{0, nnz}, ioptions);
+diff --git a/test/test_sparse_csr.py b/test/test_sparse_csr.py
+index b9bb6ba..94188f2 100644
+--- a/test/test_sparse_csr.py
++++ b/test/test_sparse_csr.py
+@@ -2960,6 +2960,36 @@ class TestSparseCSR(TestCase):
+             run_test(shape, max(shape), index_dtype)
+             run_test(shape, shape[0] * shape[1], index_dtype)
+ 
++    @skipMeta
++    @dtypes(torch.float32, torch.int32, torch.complex64)
++    @parametrize("op", [subtest(torch.sum, name="sum"),
++                        subtest(torch.ops.aten._sparse_csr_prod.dim_dtype, name="prod")])
++    @parametrize("dim", [(0, 1), (1, 0), ()])
++    @parametrize("index_dtype", [torch.int32, torch.int64])
++    def test_empty_csr_full_reduction(self, device, dtype, op, dim, index_dtype):
++        source = torch.sparse_csr_tensor(
++            torch.zeros(4, dtype=index_dtype, device=device),
++            torch.empty(0, dtype=index_dtype, device=device),
++            torch.empty(0, dtype=dtype, device=device),
++            size=(3, 4), check_invariants=True)
++        result = op(source, dim=dim, keepdim=True)
++
++        self.assertEqual(result.layout, torch.sparse_csr)
++        self.assertEqual(result.shape, (1, 1))
++        self.assertEqual(result._nnz(), 0)
++        self.assertEqual(result.values().shape, (0,))
++        self.assertEqual(result.values().numel(), 0)
++        self.assertEqual(result.dense_dim(), 0)
++        self.assertEqual(result.crow_indices(), torch.zeros(2, dtype=index_dtype, device=device))
++        self.assertEqual(result.col_indices(), source.col_indices())
++        torch._validate_sparse_compressed_tensor_args(
++            result.crow_indices(), result.col_indices(), result.values(), result.shape, result.layout)
++
++        result_dtype = torch.int64 if dtype == torch.int32 else dtype
++        expected = torch.zeros((1, 1), dtype=result_dtype, device=device)
++        self.assertEqual(result.to_dense(), expected)
++        self.assertEqual(result.to_sparse_coo(), expected.to_sparse())
++
+     @skipIfTorchDynamo()
+     @skipMeta
+     @dtypes(*all_types_and_complex_and(torch.half, torch.bool, torch.bfloat16))
diff --git a/pkgs/development/python-modules/torch/source/sparse-csr-reduction-dtypes.patch b/pkgs/development/python-modules/torch/source/sparse-csr-reduction-dtypes.patch
new file mode 100644
index 000000000000..e8e7662bad38
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/sparse-csr-reduction-dtypes.patch
@@ -0,0 +1,320 @@
+From 20ab48e32d44e0d9d047322a5790ffe92459be39 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:29:12 -0700
+Subject: [PATCH] Preserve CSR reduction dtypes, accumulators, strides and
+ dimensions
+
+Resolve sum/product output dtype before dispatch, preserve explicit dtype in
+accumulator allocation, and project the all-axis CUDA reduction into its
+accumulator type. Products use the accumulator type on CPU and CUDA too.
+Keep empty results structurally valid and retain both reduced dimensions.
+Normalize values in pointer-based reducers: CSR values may be strided, unlike
+its validated unit-stride index arrays. TensorIterator already handles strides.
+
+Based on PyTorch v2.14.1.
+
+Apply after the empty-values fix from https://github.com/pytorch/pytorch/pull/196216. Its shape fix and tests do not cover these promotion, explicit-dtype, accumulation, stride and reduced-dimension contracts.
+---
+ aten/src/ATen/SparseCsrTensorUtils.h          |  6 +--
+ .../native/sparse/SparseCsrTensorMath.cpp     | 40 ++++++++---------
+ .../native/sparse/cuda/SparseCsrTensorMath.cu | 43 ++++++++++---------
+ test/test_sparse_csr.py                       | 12 ++++++
+ .../_internal/opinfo/definitions/sparse.py    |  5 ---
+ 5 files changed, 56 insertions(+), 50 deletions(-)
+
+diff --git a/aten/src/ATen/SparseCsrTensorUtils.h b/aten/src/ATen/SparseCsrTensorUtils.h
+index 4a3d57c..8b516e1 100644
+--- a/aten/src/ATen/SparseCsrTensorUtils.h
++++ b/aten/src/ATen/SparseCsrTensorUtils.h
+@@ -425,15 +425,15 @@ inline Tensor to_type(const Tensor& input, ScalarType dtype) {
+ template <typename acc_t, typename scalar_t>
+ inline std::tuple<Tensor, Tensor> create_acc_buffer(
+     TensorOptions option,
+-    ScalarType type,
+     int64_t nnz = -1) {
++  // The caller has already resolved promotion and any explicit output dtype.
++  // A wider accumulator must not change the requested result dtype.
+   Tensor new_values, new_values_acc;
+   constexpr bool need_acc = !std::is_same_v<scalar_t, acc_t>;
+-  bool is_integral = at::isIntegralType(type, /*includeBool=*/true);
+   if constexpr (need_acc) {
+     auto acc_dtype = CppTypeToScalarType<acc_t>::value;
+     new_values_acc = at::empty({}, option.dtype(acc_dtype));
+-    new_values = is_integral ? new_values_acc : at::empty({}, option);
++    new_values = at::empty({}, option);
+   } else {
+     new_values = new_values_acc = at::empty({}, option);
+   }
+diff --git a/aten/src/ATen/native/sparse/SparseCsrTensorMath.cpp b/aten/src/ATen/native/sparse/SparseCsrTensorMath.cpp
+index f5b5137..5b88950 100644
+--- a/aten/src/ATen/native/sparse/SparseCsrTensorMath.cpp
++++ b/aten/src/ATen/native/sparse/SparseCsrTensorMath.cpp
+@@ -10,6 +10,7 @@
+ #include <ATen/native/BinaryOps.h>
+ #include <ATen/native/CPUBlas.h>
+ #include <ATen/native/Resize.h>
++#include <ATen/native/ReduceOpsUtils.h>
+ #include <ATen/native/SparseTensorUtils.h>
+ #include <ATen/native/TensorConversions.h>
+ #include <ATen/native/mkl/SparseBlasImpl.h>
+@@ -1073,7 +1074,7 @@ Tensor reduce_sparse_csr_dim0_cpu_template(const Tensor& sparse, ReductionOp rop
+    */
+ 
+   Tensor col_indices = sparse.col_indices();
+-  Tensor values = sparse.values();
++  Tensor values = sparse.values().contiguous();
+   auto numel = values.numel();
+ 
+   /*
+@@ -1094,7 +1095,7 @@ Tensor reduce_sparse_csr_dim0_cpu_template(const Tensor& sparse, ReductionOp rop
+   // of float, while in CPU, double is the accumulate type of float.
+   using acc_t = at::acc_type<scalar_t, true>;
+   auto acc_buffer = at::sparse_csr::create_acc_buffer<acc_t, scalar_t>(
+-      values.options(), values.scalar_type(), nnz);
++      values.options(), nnz);
+   Tensor new_values = std::move(std::get<0>(acc_buffer));
+   Tensor new_values_acc = std::move(std::get<1>(acc_buffer));
+   new_values_acc.fill_(rop.identity());
+@@ -1169,7 +1170,7 @@ Tensor reduce_sparse_csr_dim1_cpu_template(const Tensor& sparse, ReductionOp rop
+ 
+   Tensor crow_indices = sparse.crow_indices();
+   auto ioptions = crow_indices.options();
+-  Tensor values = sparse.values();
++  Tensor values = sparse.values().contiguous();
+   auto nrows = sparse.size(0);
+ 
+   Tensor new_crow_indices = at::empty({crow_indices.numel()}, ioptions);
+@@ -1181,7 +1182,7 @@ Tensor reduce_sparse_csr_dim1_cpu_template(const Tensor& sparse, ReductionOp rop
+   // of float, while in CPU, double is the accumulate type of float.
+   using acc_t = at::acc_type<scalar_t, true>;
+   auto acc_buffer = at::sparse_csr::create_acc_buffer<acc_t, scalar_t>(
+-      values.options(), values.scalar_type());
++      values.options());
+   Tensor new_values = std::move(std::get<0>(acc_buffer));
+   Tensor new_values_acc = std::move(std::get<1>(acc_buffer));
+ 
+@@ -1240,7 +1241,7 @@ template <typename scalar_t, typename ReductionOp>
+ Tensor reduce_sparse_csr_dim01_cpu_template(const Tensor& sparse, ReductionOp rop) {
+ 
+   auto ioptions = sparse.col_indices().options();
+-  Tensor values = sparse.values();
++  Tensor values = sparse.values().contiguous();
+   auto numel = values.numel();
+   auto nnz = std::min<int64_t>(1, numel);
+ 
+@@ -1265,7 +1266,7 @@ In [4]: %timeit torch.sum(t.values())
+                                        numel,
+                                        internal::GRAIN_SIZE,
+                                        rop.identity(),
+-                                       [&](int64_t i_start, int64_t i_end, scalar_t identity) {
++                                       [&](int64_t i_start, int64_t i_end, acc_t identity) {
+                                          acc_t res = acc_t(identity);
+                                          for (int64_t i=i_start; i<i_end; i++) {
+                                            acc_t val = acc_t(values_ptr[i]);
+@@ -1277,16 +1278,12 @@ In [4]: %timeit torch.sum(t.values())
+ 
+   Tensor new_col_indices = at::zeros({nnz}, ioptions);
+   Tensor new_crow_indices = at::tensor(ArrayRef<int64_t>{0, nnz}, ioptions);
+-  Tensor new_values;
+-  auto result_dtype = at::isIntegralType(values.scalar_type(), /*includeBool=*/true) ? ScalarType::Long : values.scalar_type();
++  Tensor new_values = at::empty({nnz}, values.options());
+   if (numel > 0) {
+-    new_values = at::empty({1}, values.options().dtype(result_dtype));
+-    new_values.fill_(value);
+-  } else {
+-    new_values = at::empty({nnz}, values.options().dtype(result_dtype));
++    new_values.fill_(scalar_t(value));
+   }
+   return at::native::_sparse_csr_tensor_unsafe(new_crow_indices, new_col_indices, new_values,
+-                                               {1, std::min<int64_t>(1, sparse.size(1))},
++                                               {1, 1},
+                                                new_values.scalar_type(),
+                                                sparse.layout(),
+                                                new_values.device());
+@@ -1347,11 +1344,11 @@ struct ReductionMulOp {
+ }  // namespace
+ 
+ Tensor _sparse_csr_sum_cpu(const Tensor& input, IntArrayRef dims_to_sum, bool keepdim, std::optional<ScalarType> dtype) {
+-  ScalarType dtype_ = dtype.value_or(input.scalar_type());
++  ScalarType dtype_ = get_dtype_from_self(input, dtype, /*promote_integers=*/true);
+   Tensor input_ = at::sparse_csr::to_type(input, dtype_);
+   Tensor result;
+-  AT_DISPATCH_ALL_TYPES_AND_COMPLEX_AND2(
+-      kHalf, kBFloat16, input_.scalar_type(), "_sparse_csr_sum_cpu", [&] {
++  AT_DISPATCH_ALL_TYPES_AND_COMPLEX_AND3(
++      kHalf, kBFloat16, kBool, input_.scalar_type(), "_sparse_csr_sum_cpu", [&] {
+         // Set `is_cuda` = `true` in acc_type in CPU backend. Because the accumulate type
+         // of float should be float in current scenario. In CUDA, float is the accumulate type
+         // of float, while in CPU, double is the accumulate type of float.
+@@ -1363,13 +1360,14 @@ Tensor _sparse_csr_sum_cpu(const Tensor& input, IntArrayRef dims_to_sum, bool ke
+ }
+ 
+ Tensor _sparse_csr_prod_cpu(const Tensor& input, IntArrayRef dims_to_reduce, bool keepdim, std::optional<ScalarType> dtype) {
+-  ScalarType dtype_ = dtype.value_or(input.scalar_type());
+-  Tensor input_ = input.to(dtype_);
++  ScalarType dtype_ = get_dtype_from_self(input, dtype, /*promote_integers=*/true);
++  Tensor input_ = at::sparse_csr::to_type(input, dtype_);
+   Tensor result;
+-  AT_DISPATCH_ALL_TYPES_AND_COMPLEX_AND2(
+-    kHalf, kBFloat16, input_.scalar_type(), "_sparse_csr_prod_cpu",
++  AT_DISPATCH_ALL_TYPES_AND_COMPLEX_AND3(
++    kHalf, kBFloat16, kBool, input_.scalar_type(), "_sparse_csr_prod_cpu",
+     [&] {
+-      result = reduce_sparse_csr_cpu_template<scalar_t>(input_, dims_to_reduce, keepdim, ReductionMulOp<scalar_t>());
++      using acc_t = at::acc_type<scalar_t, true>;
++      result = reduce_sparse_csr_cpu_template<scalar_t>(input_, dims_to_reduce, keepdim, ReductionMulOp<acc_t>());
+     });
+   return result;
+ }
+diff --git a/aten/src/ATen/native/sparse/cuda/SparseCsrTensorMath.cu b/aten/src/ATen/native/sparse/cuda/SparseCsrTensorMath.cu
+index 93abe06..9b2caa8 100644
+--- a/aten/src/ATen/native/sparse/cuda/SparseCsrTensorMath.cu
++++ b/aten/src/ATen/native/sparse/cuda/SparseCsrTensorMath.cu
+@@ -8,6 +8,7 @@
+ #include <ATen/WrapDimUtilsMulti.h>
+ #include <ATen/native/BinaryOps.h>
+ #include <ATen/native/Resize.h>
++#include <ATen/native/ReduceOpsUtils.h>
+ #include <ATen/native/SparseTensorUtils.h>
+ #include <algorithm>
+ #include <ATen/AccumulateType.h>
+@@ -476,7 +477,7 @@ Tensor reduce_sparse_csr_dim0_cuda_template(const Tensor& sparse, ReductionOp ro
+   */
+ 
+   Tensor col_indices = sparse.col_indices();
+-  Tensor values = sparse.values();
++  Tensor values = sparse.values().contiguous();
+   auto ncols = sparse.size(1);
+   auto nnz = col_indices.numel();
+ 
+@@ -490,7 +491,7 @@ Tensor reduce_sparse_csr_dim0_cuda_template(const Tensor& sparse, ReductionOp ro
+   using acc_t = at::acc_type<scalar_t, true>;
+   auto [new_values, new_values_acc] =
+       at::sparse_csr::create_acc_buffer<acc_t, scalar_t>(
+-          values.options(), values.scalar_type(), new_nnz);
++          values.options(), new_nnz);
+   scalar_t* values_ptr = values.data_ptr<scalar_t>();
+   acc_t* new_values_acc_ptr = new_values_acc.template data_ptr<acc_t>();
+   int64_t THREADS = at::cuda::getCurrentDeviceProperties()->maxThreadsPerBlock;
+@@ -566,7 +567,7 @@ Tensor reduce_sparse_csr_dim1_cuda_template(const Tensor& sparse, ReductionOp ro
+   */
+   Tensor crow_indices = sparse.crow_indices();
+   auto ioptions = crow_indices.options();
+-  Tensor values = sparse.values();
++  Tensor values = sparse.values().contiguous();
+   auto nrows = sparse.size(0);
+   auto numel = values.numel();
+ 
+@@ -580,7 +581,7 @@ Tensor reduce_sparse_csr_dim1_cuda_template(const Tensor& sparse, ReductionOp ro
+   using acc_t = at::acc_type<scalar_t, true>;
+   auto [new_values, new_values_acc] =
+       at::sparse_csr::create_acc_buffer<acc_t, scalar_t>(
+-          values.options(), values.scalar_type());
++          values.options());
+ 
+   at::cuda::CUDAStream stream = at::cuda::getCurrentCUDAStream();
+   int64_t THREADS = at::cuda::getCurrentDeviceProperties()->maxThreadsPerBlock;
+@@ -630,21 +631,20 @@ Tensor reduce_sparse_csr_dim01_cuda_template(const Tensor& sparse, ReductionOp r
+   auto numel = values.numel();
+   auto nnz = std::min<int64_t>(1, numel);
+ 
+-  auto result_dtype = at::isIntegralType(values.scalar_type(), /*includeBool=*/true) ? ScalarType::Long : values.scalar_type();
+-  Tensor new_values, new_values_acc;
++  using acc_t = at::acc_type<scalar_t, true>;
++  auto acc_buffer = at::sparse_csr::create_acc_buffer<acc_t, scalar_t>(
++      values.options(), nnz);
++  Tensor new_values = std::get<0>(acc_buffer);
++  Tensor new_values_acc = std::get<1>(acc_buffer);
+   if (numel > 0) {
+-    new_values = at::empty({1}, values.options().dtype(result_dtype));
+-    new_values_acc = at::empty({1}, values.options());
+     auto iter = TensorIterator::reduce_op(new_values_acc, values);
+-    gpu_reduce_kernel<scalar_t, scalar_t>(iter, func_wrapper<scalar_t>(rop), rop.identity_cpu());
+-    new_values.copy_(new_values_acc);
+-  } else {
+-    new_values = at::empty({nnz}, values.options().dtype(result_dtype));
++    gpu_reduce_kernel<scalar_t, acc_t>(iter, func_wrapper<acc_t>(rop), rop.identity_cpu());
++    copy_from_acc_buffer(new_values, new_values_acc);
+   }
+   Tensor new_col_indices = at::zeros({nnz}, ioptions);
+   Tensor new_crow_indices = at::tensor(ArrayRef<int64_t>{0, nnz}, ioptions);
+   return at::native::_sparse_csr_tensor_unsafe(new_crow_indices, new_col_indices, new_values,
+-                                               {1, std::min<int64_t>(1, sparse.size(1))},
++                                               {1, 1},
+                                                new_values.scalar_type(),
+                                                sparse.layout(),
+                                                new_values.device());
+@@ -772,11 +772,11 @@ void _apply_sparse_csr_linear_solve(
+ } // namespace
+ 
+ Tensor _sparse_csr_sum_cuda(const Tensor& input, IntArrayRef dims_to_sum, bool keepdim, std::optional<ScalarType> dtype) {
+-  ScalarType dtype_ = dtype.value_or(input.scalar_type());
++  ScalarType dtype_ = get_dtype_from_self(input, dtype, /*promote_integers=*/true);
+   Tensor input_ = at::sparse_csr::to_type(input, dtype_);
+   Tensor result;
+-  AT_DISPATCH_ALL_TYPES_AND_COMPLEX_AND2(
+-      kHalf, kBFloat16, input_.scalar_type(), "_sparse_csr_sum_cuda", [&] {
++  AT_DISPATCH_ALL_TYPES_AND_COMPLEX_AND3(
++      kHalf, kBFloat16, kBool, input_.scalar_type(), "_sparse_csr_sum_cuda", [&] {
+       // Set `is_cuda` = `true` in acc_type in CPU backend. Because the accumulate type
+       // of float should be float in current scenario. In CUDA, float is the accumulate type
+       // of float, while in CPU, double is the accumulate type of float.
+@@ -788,13 +788,14 @@ Tensor _sparse_csr_sum_cuda(const Tensor& input, IntArrayRef dims_to_sum, bool k
+ }
+ 
+ Tensor _sparse_csr_prod_cuda(const Tensor& input, IntArrayRef dims_to_reduce, bool keepdim, std::optional<ScalarType> dtype) {
+-  ScalarType dtype_ = dtype.value_or(input.scalar_type());
+-  Tensor input_ = input.to(dtype_);
++  ScalarType dtype_ = get_dtype_from_self(input, dtype, /*promote_integers=*/true);
++  Tensor input_ = at::sparse_csr::to_type(input, dtype_);
+   Tensor result;
+-  AT_DISPATCH_ALL_TYPES_AND_COMPLEX_AND2(
+-    kHalf, kBFloat16, input_.scalar_type(), "_sparse_csr_prod_cuda",
++  AT_DISPATCH_ALL_TYPES_AND_COMPLEX_AND3(
++    kHalf, kBFloat16, kBool, input_.scalar_type(), "_sparse_csr_prod_cuda",
+     [&] {
+-      result = reduce_sparse_csr_cuda_template<scalar_t>(input_, dims_to_reduce, keepdim, ReductionMulOp<scalar_t>());
++      using acc_t = at::acc_type<scalar_t, true>;
++      result = reduce_sparse_csr_cuda_template<scalar_t>(input_, dims_to_reduce, keepdim, ReductionMulOp<acc_t>());
+     });
+   return result;
+ }
+diff --git a/test/test_sparse_csr.py b/test/test_sparse_csr.py
+index fc595f5..185adbb 100644
+--- a/test/test_sparse_csr.py
++++ b/test/test_sparse_csr.py
+@@ -3023,6 +3023,18 @@ class TestSparseCSR(TestCase):
+         self.assertEqual(result.to_dense(), expected)
+         self.assertEqual(result.to_sparse_coo(), expected.to_sparse())
+ 
++    @skipMeta
++    def test_reduction_corpus(self, device):
++        from csr_reductions import csr_reductions
++
++        threads = torch.get_num_threads()
++        try:
++            result = csr_reductions({"sum": torch._sparse_csr_sum}, devices=(device,))
++        finally:
++            torch.set_num_threads(threads)
++        self.assertTrue(result["passed"],
++                        [case for case in result["cases"] if not case["passed"]])
++
+     @skipIfTorchDynamo()
+     @skipMeta
+     @dtypes(*all_types_and_complex_and(torch.half, torch.bool, torch.bfloat16))
+diff --git a/torch/testing/_internal/opinfo/definitions/sparse.py b/torch/testing/_internal/opinfo/definitions/sparse.py
+index b08954c..543c177 100644
+--- a/torch/testing/_internal/opinfo/definitions/sparse.py
++++ b/torch/testing/_internal/opinfo/definitions/sparse.py
+@@ -353,11 +353,6 @@ def _validate_sample_input_sparse_reduction_sum(sample, check_validate=False):
+                     error_regex=("input_dim == 2 INTERNAL ASSERT"),
+                 )
+             if layout == torch.sparse_csr:
+-                if t_inp.dtype == torch.bool:
+-                    return ErrorInput(
+-                        sample,
+-                        error_regex=("_sparse_csr_sum_cpu not implemented for 'Bool'"),
+-                    )
+                 if t_inp.dtype == torch.complex32:
+                     return ErrorInput(
+                         sample,
diff --git a/pkgs/development/python-modules/torch/source/symmetric-memory-socket-path.patch b/pkgs/development/python-modules/torch/source/symmetric-memory-socket-path.patch
new file mode 100644
index 000000000000..7f75e6560407
--- /dev/null
+++ b/pkgs/development/python-modules/torch/source/symmetric-memory-socket-path.patch
@@ -0,0 +1,32 @@
+From 21d731964dca1658b9e9a1cb1de2a854ccd60af6 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:29:12 -0700
+Subject: [PATCH] Validate symmetric-memory Unix socket path capacity
+
+Avoid overflowing sockaddr_un when the temporary directory has a long name.
+Validate the shared name before constructing the socket or copying its address.
+
+Based on PyTorch v2.14.1.
+---
+ .../c10d/symm_mem/CUDASymmetricMemoryUtils.cpp            | 8 +++++++-
+ 1 file changed, 7 insertions(+), 1 deletion(-)
+
+diff --git a/torch/csrc/distributed/c10d/symm_mem/CUDASymmetricMemoryUtils.cpp b/torch/csrc/distributed/c10d/symm_mem/CUDASymmetricMemoryUtils.cpp
+index 4de060d..bf247ba 100644
+--- a/torch/csrc/distributed/c10d/symm_mem/CUDASymmetricMemoryUtils.cpp
++++ b/torch/csrc/distributed/c10d/symm_mem/CUDASymmetricMemoryUtils.cpp
+@@ -314,7 +314,13 @@ std::string IpcChannel::get_socket_name(int pid) {
+   }
+   std::ostringstream oss;
+   oss << tmp_dir << "/symm_mem-" << pid;
+-  return std::move(oss).str();
++  auto socket_name = std::move(oss).str();
++  TORCH_CHECK(
++      socket_name.size() < sizeof(sockaddr_un::sun_path),
++      "Symmetric memory socket path is too long (",
++      socket_name.size(),
++      " bytes). Set TMPDIR to a shorter directory.");
++  return socket_name;
+ }
+ 
+ void map_block(
diff --git a/pkgs/development/python-modules/torch/tests/csr-reductions.py b/pkgs/development/python-modules/torch/tests/csr-reductions.py
new file mode 100644
index 000000000000..1680bafedf0d
--- /dev/null
+++ b/pkgs/development/python-modules/torch/tests/csr-reductions.py
@@ -0,0 +1,208 @@
+"""Installed CPU/CUDA CSR reduction regressions; no compilation required."""
+
+import itertools
+import json
+
+import torch
+
+
+def csr_reductions(operators=None, devices=("cpu", "cuda")):
+    devices = tuple(devices)
+    assert devices, "at least one device is required"
+    if any(str(device).startswith("cuda") for device in devices):
+        assert torch.cuda.is_available()
+    torch.set_num_threads(2)
+    operators = {
+        "sum": lambda x, dim, keepdim, dtype: x.sum(dim=dim, keepdim=keepdim, dtype=dtype),
+        "private-sum": torch._sparse_csr_sum,
+        "prod": torch._sparse_csr_prod,
+        **(operators or {}),
+    }
+    dimensions = ((0,), (1,), (0, 1), (1, 0), (-2,), (-1,), ())
+    index_types = (torch.int32, torch.int64)
+    profiles = (
+        (torch.int8, [1] * 129, [8] * 3),
+        (torch.uint8, [1] * 257, [8] * 3),
+        (torch.int16, [2**14] * 3, [64] * 3),
+        (torch.int32, [2**30] * 3, [1024] * 4),
+        (torch.int64, [2, 3, 5], [2, 3, 5]),
+        (torch.bool, [True] * 129, [True, False, True]),
+        (torch.float16, [1024, 0.5, -1024], [256, 256, 1 / 256, 1 / 256]),
+        (torch.bfloat16, [256, 1, -256], [1 + 1 / 128] * 128),
+        (torch.float32, [1.5, -2, 3], [1.5, -2, 3]),
+        (torch.float64, [1.5, -2, 3], [1.5, -2, 3]),
+        (torch.complex64, [1 + 2j, -2 + 1j, 3 - 1j], [1 + 2j, -2 + 1j, 3 - 1j]),
+        (torch.complex128, [1 + 2j, -2 + 1j, 3 - 1j], [1 + 2j, -2 + 1j, 3 - 1j]),
+    )
+    cases = []
+
+    def output_dtype(dtype, requested):
+        return requested or (
+            dtype if dtype.is_floating_point or dtype.is_complex else torch.int64
+        )
+
+    def check(csr, operation, dim, requested, expected, kind, exact=False):
+        case = {
+            "kind": kind, "device": str(csr.device), "operation": operation,
+            "dtype": str(csr.dtype), "index_dtype": str(csr.crow_indices().dtype),
+            "dim": dim, "requested_dtype": str(requested), "shape": list(csr.shape),
+            "values_stride": list(csr.values().stride()),
+            "values_storage_offset": csr.values().storage_offset(),
+        }
+        try:
+            result = operators[operation](csr, dim, True, dtype=requested)
+            case["result_dtype"] = str(result.dtype)
+            assert result.values().ndim == 1, tuple(result.values().shape)
+            assert result.values().numel() == result.col_indices().numel()
+            if kind == "empty":
+                assert result.values().numel() == 0
+            assert result.crow_indices().dtype == csr.crow_indices().dtype
+            assert result.col_indices().dtype == csr.col_indices().dtype
+            torch.sparse_csr_tensor(
+                result.crow_indices(), result.col_indices(), result.values(),
+                size=result.shape, check_invariants=True,
+            )
+            # Wide floating products can associate differently across CPU/GPU.
+            # Preserve exact narrow-overflow, half-accumulation and stride checks.
+            rtol = (8 * torch.finfo(expected.dtype).eps if not exact and expected.dtype in
+                    (torch.float32, torch.float64, torch.complex64, torch.complex128)
+                    else 0)
+            torch.testing.assert_close(result.to_dense().cpu(), expected, rtol=rtol, atol=0)
+            case["passed"] = True
+        except Exception as error:
+            case.update(passed=False, error=f"{type(error).__name__}: {error}")
+        cases.append(case)
+
+    def check_line(values, operation, dim, index_dtype, requested, kind, exact=False):
+        count, device = values.numel(), values.device
+        column = (tuple(axis % 2 for axis in dim) or (0, 1)) == (0,)
+        csr = torch.sparse_csr_tensor(
+            torch.arange(count + 1, dtype=index_dtype, device=device) if column
+            else torch.tensor([0, count], dtype=index_dtype, device=device),
+            torch.zeros(count, dtype=index_dtype, device=device) if column
+            else torch.arange(count, dtype=index_dtype, device=device),
+            values, size=(count, 1) if column else (1, count), check_invariants=True,
+        )
+        assert csr.values().stride() == values.stride()
+        dtype = output_dtype(values.dtype, requested)
+        accumulator = torch.float32 if dtype in (torch.float16, torch.bfloat16) else dtype
+        reference = values.cpu().to(dtype).to(accumulator)
+        # Product reduces stored entries, as used by torch.masked.prod. A dense
+        # product is a valid reference here because these lines have no holes.
+        reduction = "prod" if operation == "prod" else "sum"
+        expected = getattr(reference, reduction)().to(dtype).reshape(1, 1)
+        check(csr, operation, dim, requested, expected, kind, exact)
+
+    for dtype, sum_values, prod_values in profiles:
+        wide = (
+            torch.complex128 if dtype == torch.complex64 else
+            torch.complex64 if dtype == torch.complex128 else
+            torch.float32 if dtype == torch.float64 else
+            torch.float64 if dtype.is_floating_point else torch.int64
+        )
+        for operation, values in (("sum", sum_values), ("prod", prod_values)):
+            for dim, requested, index_dtype, device in itertools.product(
+                dimensions, dict.fromkeys((None, dtype, wide)), index_types, devices
+            ):
+                check_line(
+                    torch.tensor(values, dtype=dtype, device=device), operation,
+                    dim, index_dtype, requested, "promotion",
+                    exact=dtype in (torch.int8, torch.int32, torch.bool, torch.float16),
+                )
+
+        # Retain the upstream dtype cases, including all-true boolean products,
+        # complex-to-real outputs and both negative axes in one reduction.
+        for operation in ("private-sum", "prod"):
+            values = [1] * 257 if operation == "private-sum" else [8] * 3
+            if dtype == torch.int32:
+                values = [2**30] * 3 if operation == "private-sum" else [1024] * 4
+            elif dtype == torch.float16 and operation == "prod":
+                values = [256, 256, 1 / 256, 1 / 256]
+            for dim, requested, index_dtype, device in itertools.product(
+                ((0,), (1,), (0, 1), (1, 0), (-1, -2), ()),
+                dict.fromkeys((None, dtype, torch.float64)), index_types, devices,
+            ):
+                check_line(torch.tensor(values, dtype=dtype, device=device), operation,
+                           dim, index_dtype, requested, "promotion", exact=True)
+
+    # Private sum dispatch and explicit floating output of integer products.
+    for dtype, values, operation in (
+        (torch.int8, [64, 64, 1], "private-sum"),
+        (torch.int32, [2**30] * 3, "private-sum"),
+        (torch.bool, [True, False, True], "private-sum"),
+        (torch.int8, [8] * 3, "prod"),
+        (torch.int32, [1024] * 4, "prod"),
+        (torch.bool, [True, False, True], "prod"),
+    ):
+        requests = (None, dtype, torch.float64) if operation == "private-sum" else (torch.float64,)
+        for dim, requested, index_dtype, device in itertools.product(
+            dimensions[:3], requests, index_types, devices
+        ):
+            check_line(torch.tensor(values, dtype=dtype, device=device), operation,
+                       dim, index_dtype, requested, "promotion", exact=True)
+
+    # Empty stored groups remain absent, including zero-sized axes.
+    for dtype in (torch.int8, torch.float32):
+        for shape, dim, requested, index_dtype, device in itertools.product(
+            ((0, 0), (0, 3), (3, 0), (3, 4)), dimensions[:3],
+            (None, dtype), index_types, devices,
+        ):
+            csr = torch.sparse_csr_tensor(
+                torch.zeros(shape[0] + 1, dtype=index_dtype, device=device),
+                torch.empty(0, dtype=index_dtype, device=device),
+                torch.empty(0, dtype=dtype, device=device), size=shape, check_invariants=True,
+            )
+            result_shape = tuple(1 if axis in dim else size for axis, size in enumerate(shape))
+            expected = torch.zeros(result_shape, dtype=output_dtype(dtype, requested))
+            selected = ("sum", "prod")
+            if dtype == torch.int8 and shape != (0, 0):
+                selected += ("private-sum",)
+            for operation in selected:
+                check(csr, operation, dim, requested, expected, "empty", exact=True)
+
+    # Poison skipped storage; cover both zero-stride offsets and non-unit stride.
+    for dtype, _, _ in profiles:
+        layouts = ((0, 0), (2, 1)) + (((0, 1),) if dtype in (torch.int8, torch.float32) else ())
+        for (stride, offset), index_dtype, device in itertools.product(layouts, index_types, devices):
+            data = ([False, True, True, True, True, False, False]
+                    if dtype == torch.bool else [99, 2, 99, 3, 99, 5, 99])
+            if offset == 0:
+                data = [False, True, True] if dtype == torch.bool else [2, 99, 99]
+            storage = torch.tensor(data, dtype=dtype, device=device)
+            before = storage.clone()
+            values = storage[offset::2] if stride == 2 else storage[offset:offset + 1].expand(3)
+            selected = ("sum", "prod") if stride == 2 or offset == 0 else ("prod",)
+            if dtype in (torch.int8, torch.float32) and offset == 1:
+                selected += ("private-sum",)
+            for operation, dim, requested in itertools.product(selected, dimensions[:3], (None, dtype)):
+                check_line(values, operation, dim, index_dtype, requested, "strided-values", exact=True)
+            torch.testing.assert_close(storage, before, rtol=0, atol=0)
+
+    # Holes and an empty row/column retain stored-entry product semantics.
+    for index_dtype, device in itertools.product(index_types, devices):
+        csr = torch.sparse_csr_tensor(
+            torch.tensor([0, 2, 2, 3], dtype=index_dtype, device=device),
+            torch.tensor([0, 2, 0], dtype=index_dtype, device=device),
+            torch.tensor([2, 3, 5], dtype=torch.int8, device=device),
+            size=(3, 4), check_invariants=True,
+        )
+        for operation in ("sum", "prod"):
+            references = ([[10, 0, 3, 0]], [[6], [0], [5]], [[30]]) if operation == "prod" else (
+                [[7, 0, 3, 0]], [[5], [0], [5]], [[10]]
+            )
+            for dim, expected in zip(dimensions[:3], references):
+                check(csr, operation, dim, None, torch.tensor(expected), "masked-structure", exact=True)
+    return {"passed": all(case["passed"] for case in cases), "count": len(cases),
+            "failures": sum(not case["passed"] for case in cases), "cases": cases}
+
+
+if __name__ == "__main__":
+    import argparse
+
+    parser = argparse.ArgumentParser(description=__doc__)
+    parser.add_argument("--device", action="append", choices=("cpu", "cuda"))
+    args = parser.parse_args()
+    result = csr_reductions(devices=args.device or ("cpu", "cuda"))
+    print(json.dumps({"torch": torch.__version__, "torch_path": torch.__file__, **result,
+                      "cases": [case for case in result["cases"] if not case["passed"]]}, indent=2))
+    raise SystemExit(0 if result["passed"] else 1)
diff --git a/pkgs/development/python-modules/torch/tests/nnpack-input-pointers.h b/pkgs/development/python-modules/torch/tests/nnpack-input-pointers.h
new file mode 100644
index 000000000000..90d99b07e144
--- /dev/null
+++ b/pkgs/development/python-modules/torch/tests/nnpack-input-pointers.h
@@ -0,0 +1,39 @@
+/* Interpose only the two forward helpers while compiling the real 2D sources.
+ * Numerical tests cannot observe an invalid pointer that is never dereferenced.
+ * Check the actual pointers passed for directly transformed partial inputs.
+ */
+#pragma once
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+
+#define psimd_fft8_real_f32 nnpack_fft8_real_unchecked
+#define psimd_fft16_real_f32 nnpack_fft16_real_unchecked
+#include NNPACK_REAL_HEADER
+#undef psimd_fft8_real_f32
+#undef psimd_fft16_real_f32
+
+extern uintptr_t nnpack_input_begin, nnpack_input_end;
+
+static inline void nnpack_check_input_pointer(const float *p) {
+  if (nnpack_input_end &&
+      ((uintptr_t)p < nnpack_input_begin ||
+       (uintptr_t)p > nnpack_input_end - 4 * sizeof(float))) {
+    fprintf(stderr, "partial-input FFT helper received an out-of-range pointer\n");
+    abort();
+  }
+}
+
+#define CHECKED_FFT(N)                                                     \
+  static inline void psimd_fft##N##_real_f32(                             \
+      const float *lo, const float *hi, size_t stride,                    \
+      uint32_t offset, uint32_t count, float *output,                     \
+      size_t output_stride) {                                            \
+    nnpack_check_input_pointer(lo);                                      \
+    nnpack_check_input_pointer(hi);                                      \
+    nnpack_fft##N##_real_unchecked(lo, hi, stride, offset, count, output, \
+                                  output_stride);                        \
+  }
+CHECKED_FFT(8)
+CHECKED_FFT(16)
+#undef CHECKED_FFT
diff --git a/pkgs/development/python-modules/torch/tests/nnpack-psimd.c b/pkgs/development/python-modules/torch/tests/nnpack-psimd.c
new file mode 100644
index 000000000000..2a313a0778b8
--- /dev/null
+++ b/pkgs/development/python-modules/torch/tests/nnpack-psimd.c
@@ -0,0 +1,173 @@
+/* Standalone control for the pinned NNPACK psimd 2D Fourier sources.
+ * Link their 2d-fourier-{8x8,16x16}.c, NNP_INFERENCE_ONLY=0.
+ * The oracle is a double-precision separable DFT, not the tested FFT.
+ */
+#include <complex.h>
+#include <math.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+typedef void transform_fn(const float *, float *, size_t, size_t,
+                          uint32_t, uint32_t, uint32_t, uint32_t);
+typedef void bias_fn(const float *, float *, const float *, size_t, size_t,
+                     uint32_t, uint32_t);
+#define DECLARE(N) \
+  extern transform_fn nnp_fft##N##x##N##_with_offset__psimd; \
+  extern transform_fn nnp_ifft##N##x##N##_with_offset__psimd; \
+  extern bias_fn nnp_ifft##N##x##N##_with_bias__psimd; \
+  extern bias_fn nnp_ifft##N##x##N##_with_bias_with_relu__psimd
+DECLARE(8);
+DECLARE(16);
+
+static double worst_forward, worst_inverse;
+static unsigned long forward_cases, inverse_cases, bias_cases;
+/* Used by the optional helper-argument checks in nnpack-input-pointers.h. */
+uintptr_t nnpack_input_begin, nnpack_input_end;
+static const float guard = 1234567.0f;
+
+static void check(float actual, double expected, double tolerance, double *worst) {
+  double error = fabs(actual - expected);
+  if (!isfinite(actual) || error > tolerance) {
+    fprintf(stderr, "actual=%.9g expected=%.17g error=%.9g limit=%.9g\n",
+            actual, expected, error, tolerance);
+    exit(1);
+  }
+  if (error > *worst) *worst = error;
+}
+
+/* NNPACK keeps the two real vertical DC/Nyquist rows in a dual-real
+ * horizontal representation. Other vertical frequencies use real/imaginary
+ * row pairs. Each pair is then stored as consecutive SIMD4 real/imag blocks.
+ */
+static void oracle(int n, const float *tile, float *packed, int ts) {
+  double complex roots[16][16], vertical[16][16], spectrum[16][16];
+  double rows[16][16] = {{0}};
+  for (int k=0;k<n;k++) for (int x=0;x<n;x++) {
+    double angle = -2.0 * acos(-1.0) * k * x / n;
+    roots[k][x] = cos(angle) + I*sin(angle);
+  }
+  for (int k=0;k<n;k++) for (int x=0;x<n;x++) {
+    vertical[k][x] = 0;
+    for (int y=0;y<n;y++) vertical[k][x] += tile[y*n+x]*roots[k][y];
+  }
+  for (int k=0;k<n;k++) for (int l=0;l<n;l++) {
+    spectrum[k][l] = 0;
+    for (int x=0;x<n;x++) spectrum[k][l] += vertical[k][x]*roots[l][x];
+  }
+  for (int l=0;l<n/2;l++) for (int s=0;s<2;s++) {
+    rows[0][2*l+s] = creal(spectrum[s*n/2][l]);
+    rows[1][2*l+s] = l ? cimag(spectrum[s*n/2][l])
+                                     : creal(spectrum[s*n/2][n/2]);
+  }
+  for (int k=1;k<n/2;k++) for (int l=0;l<n;l++) {
+    rows[2*k][l] = creal(spectrum[k][l]);
+    rows[2*k+1][l] = cimag(spectrum[k][l]);
+  }
+  for (int r=0;r<n;r+=2) for (int c=0;c<n;c+=4)
+    for (int s=0;s<2;s++) for (int lane=0;lane<4;lane++)
+      packed[(r/2*(n/4)+c/4)*ts+s*4+lane] = rows[r+s][c+lane];
+}
+
+static void fill(float *p, size_t count) {
+  for (size_t i=0;i<count;i++) p[i]=guard;
+}
+
+static void check_output(int n, float *out, int ds, int nr, int nc,
+                         int ro, int co, const float *tile, float bias, int relu) {
+  for (int i=0;i<n*ds+32;i++) {
+    int r=(i-16)/ds, c=(i-16)%ds;
+    if (i>=16 && r<nr && c<nc) {
+      double expected=tile[(r+ro)*n+c+co]+(double)bias;
+      if (relu && expected<0) expected=0;
+      check(out[i], expected, 3e-5, &worst_inverse);
+    } else if (out[i]!=guard) {
+      fprintf(stderr,"output guard changed at %d, tile %d\n",i,n);
+      exit(2);
+    }
+  }
+}
+
+static void run_size(int n, transform_fn *forward, transform_fn *inverse,
+                     bias_fn *bias_inverse, bias_fn *relu_inverse) {
+  float tile[256], packed[32*12+32], actual[32*12+32];
+  float out[16*19+32];
+  uint32_t rng=12345;
+  for (int pattern=0;pattern<4;pattern++) {
+    for (int i=0;i<n*n;i++) {
+      rng=rng*1664525u+1013904223u;
+      tile[i]=pattern==0 ? (i==n+2 ? 1.0f:0.0f) :
+              pattern==1 ? (i%2 ? -1.0f:1.0f) :
+              pattern==2 ? 0.0f : ((int)(rng>>16)-32768)/16384.0f;
+    }
+    for (int ts=8;ts<=12;ts+=4) {
+      fill(packed,sizeof packed/sizeof *packed);
+      oracle(n,tile,packed+16,ts);
+      for (int ds=n;ds<=n+3;ds+=3) {
+        for (int ro=0;ro<n;ro++) for (int co=0;co<n;co++)
+          for (int nr=1;nr<=n-ro;nr++) for (int nc=1;nc<=n-co;nc++) {
+            fill(out,sizeof out/sizeof *out);
+            inverse(packed+16,out+16,ts*sizeof(float),ds,nr,nc,ro,co);
+            check_output(n,out,ds,nr,nc,ro,co,tile,0,0);
+            inverse_cases++;
+          }
+        for (int nr=1;nr<=n;nr++) for (int nc=1;nc<=n;nc++)
+          for (int b=0;b<3;b++) for (int relu=0;relu<2;relu++) {
+            float bias=(b-1)*0.75f;
+            fill(out,sizeof out/sizeof *out);
+            (relu ? relu_inverse:bias_inverse)(packed+16,out+16,&bias,
+                                                ts*sizeof(float),ds,nr,nc);
+            check_output(n,out,ds,nr,nc,0,0,tile,bias,relu);
+            bias_cases++;
+          }
+      }
+    }
+  }
+  /* Every shape at each of its four extreme offsets. Unlike round trips,
+   * compare the forward transform directly to independent DFT coefficients.
+   */
+  for (int nr=1;nr<=n;nr++) for (int nc=1;nc<=n;nc++)
+    for (int edge=0;edge<4;edge++) for (int ts=8;ts<=12;ts+=4)
+    for (int wide=0;wide<(nr==1 ? 2:1);wide++) {
+      int ro=(edge&1) ? n-nr:0, co=(edge&2) ? n-nc:0;
+      /* A one-row input never uses its row stride. A large stride exposes
+       * attempts to form an unused next-row or high-half pointer. */
+      size_t ds=wide ? SIZE_MAX/sizeof(float):(size_t)nc+3;
+      /* An exact input extent makes ASan catch a vector read past the final
+       * partial row; a full-tile scratch input would conceal that error. */
+      float *input=malloc(((nr-1)*ds+nc)*sizeof(float));
+      if (!input) abort();
+      memset(tile,0,sizeof tile);
+      for (int r=0;r<nr;r++) for (int c=0;c<nc;c++) {
+        rng=rng*1664525u+1013904223u;
+        input[r*ds+c]=tile[(r+ro)*n+c+co]=((int)(rng>>16)-32768)/16384.0f;
+      }
+      fill(packed,sizeof packed/sizeof *packed);
+      fill(actual,sizeof actual/sizeof *actual);
+      oracle(n,tile,packed+16,ts);
+      nnpack_input_begin=(uintptr_t)input;
+      nnpack_input_end=nc>=4 ? (uintptr_t)(input+(nr-1)*ds+nc) : 0;
+      forward(input,actual+16,ds,ts*sizeof(float),nr,nc,ro,co);
+      nnpack_input_end=0;
+      for (int i=0;i<(int)(sizeof packed/sizeof *packed);i++) {
+        if (packed[i]==guard && actual[i]!=guard) {
+          fprintf(stderr,"transform guard changed\n"); exit(3);
+        }
+        check(actual[i],packed[i],2e-4,&worst_forward);
+      }
+      forward_cases++;
+      free(input);
+    }
+}
+
+int main(void) {
+  run_size(8,nnp_fft8x8_with_offset__psimd,nnp_ifft8x8_with_offset__psimd,
+             nnp_ifft8x8_with_bias__psimd,nnp_ifft8x8_with_bias_with_relu__psimd);
+  run_size(16,nnp_fft16x16_with_offset__psimd,nnp_ifft16x16_with_offset__psimd,
+              nnp_ifft16x16_with_bias__psimd,nnp_ifft16x16_with_bias_with_relu__psimd);
+  printf("{\"forward_cases\":%lu,\"inverse_cases\":%lu,\"bias_relu_cases\":%lu,"
+         "\"max_forward_absolute_error\":%.9g,\"max_inverse_absolute_error\":%.9g}\n",
+         forward_cases,inverse_cases,bias_cases,worst_forward,worst_inverse);
+  return 0;
+}
diff --git a/pkgs/development/python-modules/torch/tests/nnpack-psimd.md b/pkgs/development/python-modules/torch/tests/nnpack-psimd.md
new file mode 100644
index 000000000000..83b38c31c121
--- /dev/null
+++ b/pkgs/development/python-modules/torch/tests/nnpack-psimd.md
@@ -0,0 +1,50 @@
+`torch.tests.nnpackPSIMD` compiles the actual vendored NNPACK/psimd source with
+the package's array-contract patch. It does not build Torch. The test runs on
+the build platform, including when selected through a cross Torch package.
+
+The independent double-precision DFT oracle checks 316,672 inverse cases,
+30,720 bias/ReLU cases, and 2,752 forward cases for the 8x8 and 16x16 transforms.
+Cases include every nonempty inverse rectangle/offset, tight/padded strides,
+partial input allocations, in-place partial-column transforms, and one-row
+inputs with a large unused stride. A helper interposer checks the
+actual partial-input pointers, including pointers the helper never dereferences.
+The original source fails this check even though its numerical controls pass.
+
+The passthru runs optimized and ASan/UBSan variants with the build compiler.
+To use Clang, override the test's stdenv:
+
+```sh
+nix-build -E 'let pkgs = import ./. {}; in
+  pkgs.python3Packages.torch.tests.nnpackPSIMD.override { stdenv = pkgs.clangStdenv; }'
+```
+
+The derivation records compiler commands and diagnostics in its build log and
+installs the compiler version, compile logs and both numerical results. Its Nix
+inputs bind the sources and patch. This tests the psimd FFT routines, not full
+NNPACK convolution, other SIMD implementations, or exceptional floating-point
+inputs. Sanitizers alone
+do not prove C array provenance or detect every invalid `restrict` contract.
+
+The patch preserves the existing public 2D transform contract that source,
+destination, and bias storage are disjoint. Its local read-only row aliases do
+not modify input storage. Mutable tile aliases are unqualified because clearing,
+copying, and transforming the tile access it through independent views.
+The tile union keeps its matrix view for scalar indexing and a flat float view
+for strided pointers, so those pointers stay within one array object.
+
+The forward real helpers read every input into separate local vectors through
+the AoS helpers before writing the possibly overlapping output. Their pointers
+therefore permit overlap; the AoS read-only inputs and distinct vector outputs
+can retain their qualifiers. Inverse helpers take input vectors by value and
+write disjoint low/high halves. Their largest tile indices are 63 and 255,
+including the four SIMD lanes, and the nested output pointers remain based on
+the corresponding parent half.
+
+For nonempty partial inputs, the high-half base is computed only when that half
+contains a row. Otherwise it is a valid unused alias of the input base. AoS row addresses
+are derived from the guarded logical row and half base; transform offsets
+become pointers only at accesses, avoiding a final unused stride past the
+allocation. Four-lane column groups always start between zero
+and tile-width minus four, including the overlapping final partial group. This
+review covers these four patched files and their direct real/AoS helper calls;
+it does not establish alias correctness of every NNPACK backend.
diff --git a/pkgs/development/python-modules/torch/tests/nnpack-psimd.nix b/pkgs/development/python-modules/torch/tests/nnpack-psimd.nix
new file mode 100644
index 000000000000..b453a34c96fc
--- /dev/null
+++ b/pkgs/development/python-modules/torch/tests/nnpack-psimd.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  src,
+  nnpackPatch,
+}:
+
+stdenv.mkDerivation {
+  name = "torch-nnpack-psimd-test";
+  # Test the actual vendored sources without compiling or copying all of Torch.
+  srcs = [
+    "${src}/third_party/NNPACK"
+    "${src}/third_party/psimd"
+  ];
+  sourceRoot = ".";
+  patches = [ nnpackPatch ];
+  patchFlags = [ "-p2" ];
+
+  dontConfigure = true;
+  buildPhase = ''
+    runHook preBuild
+    mkdir -p results include/psimd/fft
+    printf '#include "%s"\n' ${./nnpack-input-pointers.h} > include/psimd/fft/real.h
+    commonFlags=(
+      -std=c11 -Wall -Wextra -DNNP_INFERENCE_ONLY=0
+      -Iinclude "-DNNPACK_REAL_HEADER=\"$PWD/NNPACK/src/psimd/fft/real.h\""
+      -Ipsimd/include -INNPACK/include -INNPACK/src
+    )
+    export LC_ALL=C ASAN_OPTIONS=detect_leaks=1:halt_on_error=1
+    export UBSAN_OPTIONS=halt_on_error=1:print_stacktrace=1
+    "$CC" --version > results/compiler.txt
+    set -o pipefail
+    for variant in optimized sanitized; do
+      flags=(-O3)
+      if [[ $variant == sanitized ]]; then
+        flags=(-O2 -fsanitize=address,undefined -fno-omit-frame-pointer)
+      fi
+      (
+        set -x
+        "$CC" "''${flags[@]}" "''${commonFlags[@]}" ${./nnpack-psimd.c} \
+          NNPACK/src/psimd/2d-fourier-{8x8,16x16}.c -lm -o "$variant"
+      ) 2>&1 | tee "results/$variant-compile.log"
+      ./"$variant" | tee "results/$variant.json"
+    done
+    runHook postBuild
+  '';
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out"
+    cp results/* "$out/"
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/development/python-modules/torch/tests/symm-mem-socket-name.nix b/pkgs/development/python-modules/torch/tests/symm-mem-socket-name.nix
new file mode 100644
index 000000000000..f9684f6520d3
--- /dev/null
+++ b/pkgs/development/python-modules/torch/tests/symm-mem-socket-name.nix
@@ -0,0 +1,30 @@
+{
+  stdenv,
+  python,
+  src,
+  socketPatch,
+  torch,
+}:
+
+stdenv.mkDerivation {
+  name = "torch-symmetric-memory-socket-name-test";
+  src = "${src}/torch/csrc/distributed/c10d/symm_mem";
+  patches = [ socketPatch ];
+  patchFlags = [ "-p6" ];
+  nativeBuildInputs = [ python ];
+  dontConfigure = true;
+  buildPhase = ''
+    runHook preBuild
+    python ${./symm-mem-socket-name.py} \
+      --source CUDASymmetricMemoryUtils.cpp --cxx "$CXX" \
+      --include ${torch.dev}/include --lib ${torch.lib}/lib \
+      --output "$TMPDIR/results"
+    runHook postBuild
+  '';
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out"
+    cp "$TMPDIR/results/results.json" "$out/"
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/development/python-modules/torch/tests/symm-mem-socket-name.py b/pkgs/development/python-modules/torch/tests/symm-mem-socket-name.py
new file mode 100644
index 000000000000..8454666637c7
--- /dev/null
+++ b/pkgs/development/python-modules/torch/tests/symm-mem-socket-name.py
@@ -0,0 +1,85 @@
+"""Compile the patched socket-name helper with real c10 error handling.
+
+No socket, GPU operation, or unchecked implementation is executed. The helper
+is extracted verbatim; the guard is required before compiling the fixture.
+"""
+
+import argparse
+import hashlib
+import json
+from pathlib import Path
+import shlex
+import subprocess
+
+parser = argparse.ArgumentParser(description=__doc__)
+parser.add_argument("--source", type=Path, required=True)
+parser.add_argument("--cxx", required=True)
+parser.add_argument("--include", type=Path, required=True)
+parser.add_argument("--lib", type=Path, required=True)
+parser.add_argument("--output", type=Path, required=True)
+args = parser.parse_args()
+text = args.source.read_text()
+start = text.index("std::string IpcChannel::get_socket_name(int pid) {")
+end = text.index("\n}", start) + 2
+helper = text[start:end]
+assert "socket_name.size() < sizeof(sockaddr_un::sun_path)" in helper
+assert helper.index("TORCH_CHECK(") < helper.index("return socket_name;")
+args.output.mkdir(parents=True, exist_ok=True)
+source = args.output / "socket-name.cpp"
+source.write_text(
+    """#include <c10/util/Exception.h>
+#include <sys/un.h>
+#include <cstdlib>
+#include <sstream>
+#include <stdexcept>
+#include <string>
+struct IpcChannel { static std::string get_socket_name(int); };
+"""
+    + helper
+    + r"""
+int main() {
+  const char* variables[] = {"TMPDIR", "TMP", "TEMP", "TEMPDIR"};
+  auto require = [](bool value) {
+    if (!value) throw std::runtime_error("socket-name regression");
+  };
+  for (auto variable : variables) unsetenv(variable);
+  require(IpcChannel::get_socket_name(123) == "/tmp/symm_mem-123");
+  for (int i = 3; i >= 0; --i) {
+    std::string directory = "/private-" + std::to_string(i);
+    setenv(variables[i], directory.c_str(), 1);
+    require(IpcChannel::get_socket_name(123) == directory + "/symm_mem-123");
+  }
+  const std::string suffix = "/symm_mem-123";
+  std::string directory(sizeof(sockaddr_un::sun_path) - 1 - suffix.size(), 'x');
+  setenv("TMPDIR", directory.c_str(), 1);
+  require(IpcChannel::get_socket_name(123) == directory + suffix);
+  directory += 'x';
+  setenv("TMPDIR", directory.c_str(), 1);
+  bool rejected = false;
+  try {
+    IpcChannel::get_socket_name(123);
+  } catch (const c10::Error& error) {
+    rejected = std::string(error.what()).find("Set TMPDIR to a shorter directory")
+        != std::string::npos;
+  }
+  require(rejected);
+}
+"""
+)
+binary = args.output / "socket-name"
+command = [
+    *shlex.split(args.cxx), "-std=c++17", "-O2", str(source),
+    "-I" + str(args.include), "-L" + str(args.lib),
+    "-Wl,-rpath," + str(args.lib), "-lc10", "-o", str(binary),
+]
+subprocess.run(command, check=True)
+subprocess.run([str(binary)], check=True)
+(args.output / "results.json").write_text(json.dumps({
+    "source": str(args.source),
+    "sourceSHA256": hashlib.sha256(args.source.read_bytes()).hexdigest(),
+    "helperSHA256": hashlib.sha256(helper.encode()).hexdigest(),
+    "command": command,
+    "checks": 7,
+    "passed": True,
+    "scope": "Patched name construction, environment precedence and length validation; no socket or GPU operations.",
+}, indent=2) + "\n")
