From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.unsloth-zoo: 2026.8.13 -> 2026.11.2
Date: Thu, 05 Nov 2026 14:38:49 +0000
Message-ID: <583639.patch.e77e818afcad@nixpkgs.nixlore.dev>
In-Reply-To: <583639@nixpkgs.nixlore.dev>
References: <583639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583639/commits/e77e818afcadb12184d207e63e94b01c444ae585
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Replace the no-longer-applying patch with a substituteInPlace
- Add new dependencies (certifi, einops, requests, wheel)
- Enable pythonImportsCheck: importing now works without a GPU
- Fix license: some sections are AGPL-3.0-only, vendored fla is MIT

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/unsloth-zoo/default.nix    | 47 ++++++++++++-------
 .../unsloth-zoo/dont-require-unsloth.patch    | 23 ---------
 2 files changed, 29 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/unsloth-zoo/dont-require-unsloth.patch

diff --git a/pkgs/development/python-modules/unsloth-zoo/default.nix b/pkgs/development/python-modules/unsloth-zoo/default.nix
index e6fcd2cdfe40..7c9e5670ee83 100644
--- a/pkgs/development/python-modules/unsloth-zoo/default.nix
+++ b/pkgs/development/python-modules/unsloth-zoo/default.nix
@@ -9,8 +9,10 @@
 
   # dependencies
   accelerate,
+  certifi,
   cut-cross-entropy,
   datasets,
+  einops,
   filelock,
   hf-transfer,
   huggingface-hub,
@@ -22,6 +24,7 @@
   protobuf,
   psutil,
   regex,
+  requests,
   sentencepiece,
   torch,
   torchao,
@@ -29,8 +32,8 @@
   tqdm,
   transformers,
   trl,
-  tyro,
   typing-extensions,
+  wheel,
 
   # tests
   cudaPackages,
@@ -39,37 +42,36 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "unsloth-zoo";
-  version = "2026.8.13";
+  version = "2026.11.2";
   pyproject = true;
 
   # no tags on GitHub
   src = fetchPypi {
     pname = "unsloth_zoo";
     inherit (finalAttrs) version;
-    hash = "sha256-Br23J/EZfrQleC2NAIOAEGZpwpoR8/zCND43oBvU6f4=";
+    hash = "sha256-vYUhoIENyDluEO+vlc9fZWPxHvvIKtJm8324iRgw9iQ=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
+      --replace-fail "setuptools==84.2.1" "setuptools" \
+      --replace-fail "setuptools==80.9.0" "setuptools" \
+      --replace-fail "setuptools-scm==10.3.4" "setuptools-scm"
+  ''
+  # Avoid circular dependency in Nix, since `unsloth` depends on `unsloth-zoo`.
+  + ''
+    substituteInPlace unsloth_zoo/__init__.py \
       --replace-fail \
-        "setuptools==80.9.0" \
-        "setuptools" \
-      --replace-fail \
-        "setuptools-scm==9.2.0" \
-        "setuptools-scm"
+        'raise ImportError("Please install Unsloth via `pip install unsloth`!")' \
+        'pass'
   '';
 
   pythonRelaxDeps = [
+    "certifi"
     "datasets"
-    "torch"
     "transformers"
   ];
 
-  patches = [
-    # Avoid circular dependency in Nix, since `unsloth` depends on `unsloth-zoo`.
-    ./dont-require-unsloth.patch
-  ];
-
   build-system = [
     setuptools
     setuptools-scm
@@ -77,8 +79,10 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     accelerate
+    certifi
     cut-cross-entropy
     datasets
+    einops
     filelock
     hf-transfer
     huggingface-hub
@@ -90,6 +94,7 @@ buildPythonPackage (finalAttrs: {
     protobuf
     psutil
     regex
+    requests
     sentencepiece
     torch
     torchao
@@ -97,15 +102,15 @@ buildPythonPackage (finalAttrs: {
     tqdm
     transformers
     trl
-    tyro
     typing-extensions
+    wheel
   ];
 
   # No tests
   doCheck = false;
 
-  # Importing touches torch.cuda at module import time and queries GPU memory.
-  dontUsePythonImportsCheck = true;
+  # Without a GPU, unsloth falls back to its CPU backend.
+  pythonImportsCheck = [ "unsloth_zoo" ];
 
   # Cover the import path on GPU-enabled runners instead of pure builders.
   passthru.gpuCheck =
@@ -131,7 +136,13 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Utils for Unsloth";
     homepage = "https://github.com/unslothai/unsloth_zoo";
-    license = lib.licenses.lgpl3Plus;
+    license = with lib.licenses; [
+      lgpl3Plus
+      # Several code sections are AGPL-3.0-only.
+      agpl3Only
+      # Vendored flash-linear-attention
+      mit
+    ];
     maintainers = with lib.maintainers; [ hoh ];
   };
 })
diff --git a/pkgs/development/python-modules/unsloth-zoo/dont-require-unsloth.patch b/pkgs/development/python-modules/unsloth-zoo/dont-require-unsloth.patch
deleted file mode 100644
index 7716354de65f..000000000000
--- a/pkgs/development/python-modules/unsloth-zoo/dont-require-unsloth.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/unsloth_zoo/__init__.py b/unsloth_zoo/__init__.py
-index 8c4404c..dc1666f 100644
---- a/unsloth_zoo/__init__.py
-+++ b/unsloth_zoo/__init__.py
-@@ -90,8 +90,6 @@ if (os.environ.get("UNSLOTH_COMPILE_DEBUG", "0") == "1"):
- 
- 
- from importlib.util import find_spec
--if find_spec("unsloth") is None:
--    raise ImportError("Please install Unsloth via `pip install unsloth`!")
- if find_spec("torch") is None:
-     raise ImportError(
-         "Unsloth: Pytorch is not installed. Go to https://pytorch.org/.\n"\
-@@ -275,9 +273,6 @@ del remove_expandable_segments, delete_key, IS_HIP_RUNTIME, IS_TORCH_2_9_OR_NEWE
- del clean_expandable_segments_value
- del _ORIGINAL_PYTORCH_CUDA_ALLOC_CONF, _ORIGINAL_PYTORCH_HIP_ALLOC_CONF, _HAS_ORIGINAL_PYTORCH_ALLOC_CONF
- 
--if not ("UNSLOTH_IS_PRESENT" in os.environ):
--    raise ImportError("Please install Unsloth via `pip install unsloth`!")
--
- try:
-     print("🦥 Unsloth: Will patch your computer to enable 2x faster free finetuning.")
- except:
