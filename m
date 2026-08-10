From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.deepspeed: 0.19.2 -> 0.19.5
Date: Mon, 10 Aug 2026 07:37:12 +0000
Message-ID: <551032.patch.8b1d9199ece3@nixpkgs.nixlore.dev>
In-Reply-To: <551032@nixpkgs.nixlore.dev>
References: <551032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551032/commits/8b1d9199ece32a862c3505c3ec9748c3827d4234
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/deepspeedai/DeepSpeed/compare/v0.19.2...v0.19.5

Changelog: https://github.com/deepspeedai/DeepSpeed/releases/tag/v0.19.5
---
 .../python-modules/deepspeed/default.nix      | 171 +++++++++++++-----
 1 file changed, 129 insertions(+), 42 deletions(-)

diff --git a/pkgs/development/python-modules/deepspeed/default.nix b/pkgs/development/python-modules/deepspeed/default.nix
index 33a7836d4ff4..d5611c3f13a4 100644
--- a/pkgs/development/python-modules/deepspeed/default.nix
+++ b/pkgs/development/python-modules/deepspeed/default.nix
@@ -2,45 +2,56 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  symlinkJoin,
+  cudaPackages,
+
+  # build-system
   setuptools,
+  torch,
+
+  # dependencies
   einops,
   hjson,
   msgpack,
   ninja,
   numpy,
-  cupy,
-  cutlass,
   packaging,
   psutil,
   py-cpuinfo,
   pydantic,
-  torch,
   tqdm,
-  nix-update-script,
-  cudaPackages,
-  symlinkJoin,
+  # cuda-only:
+  nvidia-ml-py,
+  # cupy,
+  # cutlass,
+
+  # tests
+  accelerate,
+  addBinToPathHook,
+  pytest-xdist,
+  pytestCheckHook,
+  tabulate,
+  transformers,
+  writableTmpDirAsHomeHook,
 }:
 
 let
-  cudaVersion = cudaPackages.cudaMajorMinorVersion;
-
   inherit (torch) cudaCapabilities cudaSupport;
 
   cuda-native-redist = symlinkJoin {
-    name = "cuda-native-redist-${cudaVersion}";
+    name = "cuda-native-redist";
     paths = with cudaPackages; [
       (lib.getDev cuda_cudart)
       (lib.getLib cuda_cudart)
       (lib.getStatic cuda_cudart)
-      cuda_nvcc
+      (lib.getBin cuda_nvcc)
     ];
   };
-
 in
 
-buildPythonPackage (finalAttrs: {
+buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "deepspeed";
-  version = "0.19.2";
+  version = "0.19.5";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -48,14 +59,49 @@ buildPythonPackage (finalAttrs: {
     owner = "deepspeedai";
     repo = "DeepSpeed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Nw1rw65hdqhARFR7W+XmmRT/pLkCi5nTF+6R9L3bLyo=";
     fetchSubmodules = true;
+    hash = "sha256-OIy8AehiwKhbdWrWslwc3yimAH4QYobhgg/inkHDx/U=";
   };
 
+  postPatch = ''
+    substituteInPlace deepspeed/ops/op_builder/builder.py \
+      --replace-fail \
+        'import distutils' \
+        'import setuptools._distutils'
+  ''
+  # `setup.py` appends `+{git_hash}` (here, `+unknown`) to the version unless `build.txt` exists,
+  # in which case its content is appended instead.
+  + ''
+    touch build.txt
+  ''
+  + lib.optionalString cudaSupport (
+    # Hardcode CUDA_HOME to nix store path for JIT op compilation at runtime
+    ''
+      substituteInPlace deepspeed/ops/op_builder/builder.py \
+        --replace-fail \
+          "cuda_home = torch.utils.cpp_extension.CUDA_HOME" \
+          "cuda_home = '${cuda-native-redist}'"
+    ''
+    # Hardcode CUTLASS_PATH to nix store path
+    + ''
+      substituteInPlace deepspeed/ops/op_builder/evoformer_attn.py \
+        --replace-fail \
+          'self.cutlass_path = os.environ.get("CUTLASS_PATH")' \
+          'self.cutlass_path = "${lib.getInclude cudaPackages.cutlass}/include/cutlass"'
+    ''
+  );
+
   build-system = [
     setuptools
+    torch
   ];
 
+  # `deepspeed.ops.transformer.inference.triton` creates its autotune cache directory
+  # (`$TRITON_HOME`, defaulting to `$HOME/.triton`) at import time.
+  preBuild = ''
+    export TRITON_HOME=$(mktemp -d)
+  '';
+
   dependencies = [
     einops
     hjson
@@ -66,53 +112,94 @@ buildPythonPackage (finalAttrs: {
     psutil
     py-cpuinfo
     pydantic
-    setuptools
     torch
     tqdm
   ]
   ++ lib.optionals cudaSupport [
-    cutlass
-    cupy
+    nvidia-ml-py
   ];
 
-  postPatch = ''
-    substituteInPlace deepspeed/ops/op_builder/builder.py \
-      --replace-fail 'import distutils' 'import setuptools._distutils'
-  ''
-  + lib.optionalString cudaSupport ''
-    # Hardcode CUDA_HOME to nix store path for JIT op compilation at runtime
-    substituteInPlace deepspeed/ops/op_builder/builder.py \
-      --replace-fail \
-        "cuda_home = torch.utils.cpp_extension.CUDA_HOME" \
-        "cuda_home = '${cuda-native-redist}'"
-
-    # Hardcode CUTLASS_PATH to nix store path
-    substituteInPlace deepspeed/ops/op_builder/evoformer_attn.py \
-      --replace-fail \
-        "self.cutlass_path = os.environ.get(\"CUTLASS_PATH\")" \
-        "self.cutlass_path = '${cutlass}'"
-  '';
-
   env = lib.optionalAttrs cudaSupport {
     TORCH_CUDA_ARCH_LIST = lib.concatStringsSep ";" cudaCapabilities;
   };
 
-  preConfigure = ''
-    # setuptools writes to ~/.cache during builds
-    export HOME=$TMPDIR
+  preCheck = ''
+    rm -rf deepspeed
+  ''
+  # Tests JIT-compile CPU ops, and the op builder pairs the ISA it detects (`-D__AVX512__`) with
+  # `-march=native`, which the cc wrapper strips. Let it through, otherwise the intrinsics fail to
+  # compile: "inlining failed in call to 'always_inline'".
+  + ''
+    export NIX_ENFORCE_NO_NATIVE=0
   '';
 
-  pythonImportsCheck = [
-    "deepspeed"
+  pythonImportsCheck = [ "deepspeed" ];
+
+  nativeCheckInputs = [
+    accelerate
+    addBinToPathHook # Tests run the deepspeed CLI
+    ninja
+    pytest-xdist
+    pytestCheckHook
+    tabulate
+    transformers
+    writableTmpDirAsHomeHook
+  ];
+
+  pytestFlags = [
+    # Tests memory consumption grows significantly with the number of parallel processes
+    # -> Limit the number of parallel jobs to prevent OOMing
+    "--maxprocesses=16"
+  ];
+
+  enabledTestPaths = [
+    # The test suite seems to be very resource intensive. We stick to unit tests for now.
+    "tests/unit/"
+  ];
+
+  disabledTestPaths = [
+    # Require unpackaged `mup`
+    "tests/unit/runtime/test_mup_optimizers.py"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  disabledTests = [
+    # AssertionError: assert 2 == 1
+    # +  where 2 = len(['[pinned-memory checkpoint] crossed 32.000 GB: 33.000 GB pinned across 1 ...
+    "test_checkpoint_emits_info"
+
+    # Fixture handling is incompatible with pytest >= 8.4, upstream pins pytest < 8.4:
+    # https://github.com/deepspeedai/DeepSpeed/pull/7327
+    "TestDistributedFixture"
+    "TestZeROElasticCheckpoint"
+    "TestZeROPPLoadCheckpoint"
+    "TestZeROUniversalCheckpointDP"
+
+    # Fail since we patch the cutlass/cuda path logic
+    "test_include_paths_accepts_cutlass_include_dir_directly"
+    "test_include_paths_finds_cutlass_from_cmake_prefix_path"
+    "test_include_paths_finds_cutlass_from_compiler_include_path"
+    "test_include_paths_finds_python_package_candidate_without_env"
+    "test_include_paths_reports_missing_cutlass"
+    "test_include_paths_uses_cutlass_path_env"
+    "test_installed_cuda_version_reports_a_runtime_only_cuda_home_as_missing"
+
+    # Too long
+    "TestWarmupCosineLR"
+  ];
+
+  # Some python tests are skipped unless a GPU is visible
+  passthru.gpuCheck = finalAttrs.finalPackage.overrideAttrs {
+    requiredSystemFeatures = [ "cuda" ];
+  };
 
   meta = {
-    description = "Deep learning optimization library that makes distributed training and inference easy, efficient, and effective.";
+    description = "Deep learning optimization library that makes distributed training and inference easy, efficient, and effective";
     homepage = "https://www.deepspeed.ai/";
+    downloadPage = "https://github.com/deepspeedai/deepspeed";
     changelog = "https://github.com/deepspeedai/DeepSpeed/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
+    mainProgram = "deepspeed";
     maintainers = with lib.maintainers; [ jlesquembre ];
+    teams = [ lib.teams.cuda ];
   };
 })
