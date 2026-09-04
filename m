From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.torchtitan: 0.2.2 -> 0.3.0
Date: Fri, 04 Sep 2026 06:19:19 +0000
Message-ID: <559753.patch.9d84a06b458c@nixpkgs.nixlore.dev>
In-Reply-To: <559753@nixpkgs.nixlore.dev>
References: <559753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559753/commits/9d84a06b458c618ad3ff7f72b1dd135e670958c1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/torchtitan/compare/v0.2.2...v0.3.0

Changelog: https://github.com/pytorch/torchtitan/releases/tag/v0.3.0
---
 .../python-modules/torchtitan/default.nix     | 32 +++++++++++++++----
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/torchtitan/default.nix b/pkgs/development/python-modules/torchtitan/default.nix
index 3bf24a97c2bd..f8fd8b61496a 100644
--- a/pkgs/development/python-modules/torchtitan/default.nix
+++ b/pkgs/development/python-modules/torchtitan/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -9,27 +10,31 @@
   # dependencies
   datasets,
   einops,
-  fsspec,
   pillow,
+  safetensors,
+  spmd-types,
   tensorboard,
   tokenizers,
-  tomli,
   torch,
+  torch-checkpointing,
   torchdata,
   transformers,
   tyro,
+  wandb,
 
   # tests
   expecttest,
+  flash-linear-attention,
   pytestCheckHook,
   tomli-w,
+  torchvision,
   triton,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "torchtitan";
-  version = "0.2.2";
+  version = "0.3.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -37,32 +42,39 @@ buildPythonPackage (finalAttrs: {
     owner = "pytorch";
     repo = "torchtitan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YXbbqNjmPBIFDRbvagHRIy5ph1pZmSerUxlqaF6f4cY=";
+    hash = "sha256-Wkhx1uGgzCLMiBDS2h7V6NVcaJYcSyDXkZkn2hUbgHE=";
   };
 
   build-system = [
     setuptools
   ];
 
+  pythonRelaxDeps = [
+    "spmd_types"
+  ];
   dependencies = [
     datasets
     einops
-    fsspec
     pillow
+    safetensors
+    spmd-types
     tensorboard
     tokenizers
-    tomli
     torch
+    torch-checkpointing
     torchdata
     tyro
+    wandb
   ];
 
   pythonImportsCheck = [ "torchtitan" ];
 
   nativeCheckInputs = [
     expecttest
+    flash-linear-attention
     pytestCheckHook
     tomli-w
+    torchvision
     transformers
     triton
     writableTmpDirAsHomeHook
@@ -71,6 +83,13 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # Require internet access
     "test_list_files"
+
+    # Require helion, but it is broken at the moment
+    "TestHelionRoPEOverride"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # torch._inductor.exc.InductorError: LoweringException: NotImplementedError: torch.compile on current platform is not supported for CPU.
+    "test_lora_forward"
   ];
 
   disabledTestPaths = [
@@ -80,6 +99,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "PyTorch native platform for training generative AI models";
+    changelog = "https://github.com/pytorch/torchtitan/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://github.com/pytorch/torchtitan";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
