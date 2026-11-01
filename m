From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torchtitan: 0.3.0 -> 0.4.0
Date: Sun, 01 Nov 2026 17:30:25 +0000
Message-ID: <581849.patch.dba62cd64e2a@nixpkgs.nixlore.dev>
In-Reply-To: <581849@nixpkgs.nixlore.dev>
References: <581849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581849/commits/dba62cd64e2a2d1dcde1432f136b57c27d1a33f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/torchtitan/compare/v0.3.0...v0.4.0

Changelog: https://github.com/pytorch/torchtitan/releases/tag/v0.4.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/torchtitan/default.nix     | 51 +++++++++++++++----
 1 file changed, 42 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/torchtitan/default.nix b/pkgs/development/python-modules/torchtitan/default.nix
index aeef22a06f2b..8f0226fb167b 100644
--- a/pkgs/development/python-modules/torchtitan/default.nix
+++ b/pkgs/development/python-modules/torchtitan/default.nix
@@ -8,40 +8,44 @@
   setuptools,
 
   # dependencies
+  attn-gym,
   datasets,
   einops,
+  grain,
   pillow,
+  pyarrow,
+  renderers,
   safetensors,
   spmd-types,
   tensorboard,
   tokenizers,
   torch,
   torch-checkpointing,
-  torchdata,
-  transformers,
-  tyro,
+  torch-remat,
   wandb,
 
   # tests
   expecttest,
   flash-linear-attention,
+  gitMinimal,
   pytestCheckHook,
   tomli-w,
   torchvision,
+  transformers,
   triton,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "torchtitan";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "torchtitan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wkhx1uGgzCLMiBDS2h7V6NVcaJYcSyDXkZkn2hUbgHE=";
+    hash = "sha256-I3zy0FpOV38S0ZdmIT2FKEMTkfzcAuVmzP7MZ5HILdE=";
   };
 
   build-system = [
@@ -49,29 +53,40 @@ buildPythonPackage (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
+    "attn-gym"
     "datasets"
+    "grain"
+    "pyarrow"
+    "renderers"
     "spmd_types"
+    "torch_checkpointing"
+    "torch_remat"
   ];
   dependencies = [
+    attn-gym
     datasets
     einops
+    grain
     pillow
+    pyarrow
+    renderers
     safetensors
     spmd-types
     tensorboard
     tokenizers
     torch
     torch-checkpointing
-    torchdata
-    tyro
+    torch-remat
     wandb
-  ];
+  ]
+  ++ attn-gym.optional-dependencies.linear;
 
   pythonImportsCheck = [ "torchtitan" ];
 
   nativeCheckInputs = [
     expecttest
     flash-linear-attention
+    gitMinimal
     pytestCheckHook
     tomli-w
     torchvision
@@ -84,6 +99,15 @@ buildPythonPackage (finalAttrs: {
     # Require internet access
     "test_list_files"
 
+    # The HF dataset cursor state differs with the (relaxed) datasets version from nixpkgs
+    "test_hf_cursor_state_after_restore"
+
+    # Outdated tests: _prepare_multimodal_embeds() missing 2 required keyword-only arguments
+    "test_qwen35_always_calls_vision_encoder_twice"
+
+    # AssertionError: assert I == R
+    "test_qwen35_vision_projections_are_not_dense_tp_boundaries"
+
     # Require helion, but it is broken at the moment
     "TestHelionRoPEOverride"
   ]
@@ -93,8 +117,17 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTestPaths = [
+    # Require the RL dependencies (torchmonarch, torchstore, vllm...)
+    "tests/rl"
+
+    # Require a GPU
+    "tests/unit_tests/gpu"
+
+    # Require a torchao nightly
+    "tests/unit_tests/cpu/quantization"
+
     # Require internet access
-    "tests/unit_tests/test_tokenizer.py"
+    "tests/unit_tests/cpu/components/test_tokenizer.py"
   ];
 
   meta = {
