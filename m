From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cuvs: init at 26.08.01
Date: Sun, 25 Oct 2026 16:12:01 +0000
Message-ID: <578873.patch.78884c6d37a3@nixpkgs.nixlore.dev>
In-Reply-To: <578873@nixpkgs.nixlore.dev>
References: <578873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578873/commits/78884c6d37a3e19cc9ba61743597846a3db1bb37
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../cuda-modules/packages/cuvs/package.nix    | 174 ++++++++++++++++++
 .../cuvs/pq-kernel-no-optional-arg.patch      |  41 +++++
 2 files changed, 215 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/packages/cuvs/package.nix
 create mode 100644 pkgs/development/cuda-modules/packages/cuvs/pq-kernel-no-optional-arg.patch

diff --git a/pkgs/development/cuda-modules/packages/cuvs/package.nix b/pkgs/development/cuda-modules/packages/cuvs/package.nix
new file mode 100644
index 000000000000..af118565fb57
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuvs/package.nix
@@ -0,0 +1,174 @@
+{
+  _cuda,
+  addDriverRunpath,
+  backendStdenv,
+  cmake,
+  ctestCheckHook,
+  cuco,
+  cuda_cudart,
+  cuda_nvcc,
+  cuda_nvrtc,
+  cuda_profiler_api,
+  cudaAtLeast,
+  cudaMajorMinorVersion,
+  cudaNamePrefix,
+  cutlass,
+  dlpack,
+  fetchFromGitHub,
+  flags,
+  gitMinimal,
+  gtest,
+  lib,
+  libcublas,
+  libcurand,
+  libcusolver,
+  libcusparse,
+  libnvjitlink,
+  nccl,
+  ninja,
+  python3,
+  raft,
+  rapids-cmake,
+  testers,
+}:
+backendStdenv.mkDerivation (finalAttrs: {
+  name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
+  pname = "cuvs";
+  version = "26.08.01";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "cuvs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lIvQvobGtukxntT4Iqp4M20I3/NTgWJYBze/SUUqyL0=";
+  };
+
+  patches = [
+    # nvcc 13.4 + GCC 16 cannot compile a kernel taking std::optional by value
+    ./pq-kernel-no-optional-arg.patch
+  ];
+
+  sourceRoot = "${finalAttrs.src.name}/cpp";
+
+  nativeBuildInputs = [
+    cmake
+    cuda_nvcc
+    gitMinimal
+    ninja
+    python3
+    rapids-cmake
+  ];
+
+  buildInputs = [
+    cuda_cudart
+    (lib.getOutput "static" cuda_cudart)
+    cuda_nvrtc
+    libcublas
+    libcurand
+    libcusolver
+    libcusparse
+    libnvjitlink
+    dlpack
+    nccl
+  ];
+
+  propagatedBuildInputs = [
+    raft
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" flags.cmakeCudaArchitecturesString)
+    # rapids-cmake would download them otherwise
+    (lib.cmakeFeature "CPM_cuco_SOURCE" cuco.src.outPath)
+    (lib.cmakeFeature "CPM_NvidiaCutlass_SOURCE" cutlass.src.outPath)
+    (lib.cmakeFeature "CPM_dlpack_SOURCE" dlpack.src.outPath)
+    # needs a patched hnswlib 0.7.0 fork
+    (lib.cmakeBool "BUILD_CAGRA_HNSWLIB" false)
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeFeature "CPM_GTest_SOURCE" gtest.src.outPath)
+  ];
+
+  env = {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-error=deprecated-openmp"
+      "-Wno-error=format-truncation"
+    ];
+    # nvcc 13 nodiscard warning (#2810) under -Werror=all-warnings
+    CUDAFLAGS = lib.optionalString finalAttrs.finalPackage.doCheck "--diag-suppress=2810";
+    # int8/uint8 cosine at dim 2 falls below the recall threshold on various hardware (including my devbox T4)
+    GTEST_FILTER = "-AnnIVFFlatTest/AnnIVFFlatTestF_int8.AnnIVFFlat/2:AnnIVFFlatTest/AnnIVFFlatTestF_uint8.AnnIVFFlat/2";
+  };
+
+  doCheck = false; # needs gpu
+
+  nativeCheckInputs = [ ctestCheckHook ];
+  checkInputs = [ cuda_profiler_api ];
+  disabledTests = [
+    # makes nix-incompatible assumptions about the environment
+    "cuvs_c_verify_install_headers"
+
+    # needs codebooks downloaded at configure time
+    "NEIGHBORS_ANN_VAMANA_TEST"
+  ];
+
+  # stolen from cutlass
+  # NOTE: Because the test cases immediately create and try to run the binaries, we don't have an opportunity
+  # to patch them with autoAddDriverRunpath. To get around this, we add the driver runpath to the environment.
+  # TODO: This would break Jetson when using cuda_compat, as it must come first.
+  preCheck = lib.optionalString finalAttrs.finalPackage.doCheck ''
+    export LD_LIBRARY_PATH="$(readlink -mnv "${addDriverRunpath.driverLink}/lib")"
+  '';
+
+  passthru = {
+    tests.cmake-config = testers.hasCmakeConfigModules {
+      moduleNames = [ "cuvs" ];
+      package = finalAttrs.finalPackage;
+      # find_dependency(CUDAToolkit) in the installed config needs nvcc
+      nativeBuildInputs = [ cuda_nvcc ];
+      buildInputs = [
+        cuda_cudart
+        cuda_nvrtc
+        libcublas
+        libcurand
+        libcusolver
+        libcusparse
+        libnvjitlink
+      ];
+    };
+    gpuCheck = finalAttrs.finalPackage.overrideAttrs {
+      requiredSystemFeatures = [
+        "big-parallel"
+        "cuda"
+      ];
+      doCheck = true;
+    };
+    platformAssertions = [
+      {
+        message = "RAPIDS 26.08 requires CCCL 3.4.3, first shipped with CUDA 13.4 (found ${cudaMajorMinorVersion})";
+        assertion = cudaAtLeast "13.4";
+      }
+      # https://docs.rapids.ai/install#system-req
+      {
+        message = "cuVS supports CUDA compute capabilities 7.0 and newer (found ${builtins.toJSON backendStdenv.cudaCapabilities})";
+        assertion = lib.all (lib.flip lib.versionAtLeast "7.0") backendStdenv.cudaCapabilities;
+      }
+    ];
+  };
+
+  meta = {
+    description = "GPU-accelerated vector search and clustering (CAGRA, IVF-Flat, IVF-PQ, brute force)";
+    homepage = "https://github.com/NVIDIA/cuvs";
+    changelog = "https://github.com/NVIDIA/cuvs/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    badPlatforms = _cuda.lib._mkMetaBadPlatforms finalAttrs;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    teams = [ lib.teams.cuda ];
+  };
+})
diff --git a/pkgs/development/cuda-modules/packages/cuvs/pq-kernel-no-optional-arg.patch b/pkgs/development/cuda-modules/packages/cuvs/pq-kernel-no-optional-arg.patch
new file mode 100644
index 000000000000..a9a305b7e2ad
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cuvs/pq-kernel-no-optional-arg.patch
@@ -0,0 +1,41 @@
+Pass vq_labels to reconstruct_vectors_kernel as a plain view instead of std::optional.
+
+With CUDA 13.4's nvcc and GCC 16's libstdc++ (which reworked <optional> for C++26),
+cicc fails with "Stored value type does not match pointer operand type!" when the
+kernel-selecting lambda in reconstruct_vectors() returns pointers to two
+instantiations of a kernel that takes std::optional<device_vector_view> by value.
+Use the same null-view convention the file already uses for the other kernel.
+Workaround for the compiler defect; not upstream.
+
+--- a/src/preprocessing/quantize/detail/pq.cuh
++++ b/src/preprocessing/quantize/detail/pq.cuh
+@@ -254,7 +254,7 @@
+   raft::device_matrix_view<DataT, IdxT, raft::row_major> dataset,
+   raft::device_matrix_view<const MathT, uint32_t, raft::row_major> pq_centers,
+   raft::device_matrix_view<const DataT, uint32_t, raft::row_major> vq_centers,
+-  std::optional<raft::device_vector_view<const uint32_t, int64_t>> vq_labels,
++  raft::device_vector_view<const uint32_t, int64_t> vq_labels,
+   const uint32_t pq_bits,
+   bool use_subspaces)
+ {
+@@ -266,7 +266,7 @@
+   const uint32_t pq_len = raft::div_rounding_up_unsafe(dataset.extent(1), pq_centers.extent(1));
+ 
+   LabelT vq_label = 0;
+-  if (vq_labels.has_value()) { vq_label = vq_labels.value()(row_ix); }
++  if (vq_labels.data_handle() != nullptr) { vq_label = vq_labels(row_ix); }
+   cuvs::preprocessing::quantize::detail::bitfield_view_t code_view{&codes(row_ix, 0), pq_bits};
+   for (uint32_t j = lane_id; j < pq_len; j += SubWarpSize) {
+     const CodeT code = code_view[j];
+@@ -328,8 +328,10 @@
+     }
+   }(pq_bits);
+   dim3 blocks(raft::div_rounding_up_safe<IdxT>(n_rows, kBlockSize / threads_per_vec), 1, 1);
++  auto vq_labels_view = raft::make_device_vector_view<const uint32_t, int64_t>(nullptr, 0);
++  if (vq_labels.has_value()) { vq_labels_view = vq_labels.value(); }
+   kernel<<<blocks, threads, 0, stream>>>(
+-    codes, out_vectors, pq_centers, vq_centers, vq_labels, pq_bits, use_subspaces);
++    codes, out_vectors, pq_centers, vq_centers, vq_labels_view, pq_bits, use_subspaces);
+   RAFT_CUDA_TRY(cudaPeekAtLastError());
+ 
+   return codes;
