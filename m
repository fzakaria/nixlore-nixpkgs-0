From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python: unsloth-zoo: 2025.9.5 -> 2026.2.1
Date: Mon, 02 Mar 2026 20:55:04 +0000
Message-ID: <495958.patch.bc95aa3e05d6@nixpkgs.nixlore.dev>
In-Reply-To: <495958@nixpkgs.nixlore.dev>
References: <495958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495958/commits/bc95aa3e05d62195000f6111e5b6bd0fc82d6e4f
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/unsloth-zoo/default.nix    | 42 ++++++++++++++-----
 .../unsloth-zoo/dont-require-unsloth.patch    | 25 ++++-------
 2 files changed, 39 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/python-modules/unsloth-zoo/default.nix b/pkgs/development/python-modules/unsloth-zoo/default.nix
index 8549a8c0ee5c..2f95bf27c95d 100644
--- a/pkgs/development/python-modules/unsloth-zoo/default.nix
+++ b/pkgs/development/python-modules/unsloth-zoo/default.nix
@@ -5,36 +5,44 @@
 
   # build-system
   setuptools,
-  setuptools-scm,
 
   # dependencies
   accelerate,
   cut-cross-entropy,
   datasets,
+  filelock,
   hf-transfer,
   huggingface-hub,
   msgspec,
+  numpy,
   packaging,
   peft,
+  pillow,
+  protobuf,
   psutil,
+  regex,
   sentencepiece,
   torch,
+  torchao,
   tqdm,
   transformers,
+  triton,
   trl,
   tyro,
+  typing-extensions,
+  wheel,
 }:
 
 buildPythonPackage rec {
   pname = "unsloth-zoo";
-  version = "2026.1.3";
+  version = "2026.2.1";
   pyproject = true;
 
   # no tags on GitHub
   src = fetchPypi {
     pname = "unsloth_zoo";
     inherit version;
-    hash = "sha256-njArRI9y6EKwZamJnQoWQIvmYzV6t0syUIi1d7DzX4U=";
+    hash = "sha256-IpUgoerT9xrSQZmbuuJpGyDXlhgooUde1b82tyTYP3w=";
   };
 
   # pyproject.toml requires an obsolete version of protobuf,
@@ -43,44 +51,56 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "datasets"
     "protobuf"
+    "trl"
     "transformers"
     "torch"
   ];
 
   patches = [
-    # Avoid circular dependency in Nix, since `unsloth` depends on `unsloth-zoo`.
+    # Avoid circular dependency during import, `unsloth` depends on `unsloth-zoo`.
     ./dont-require-unsloth.patch
   ];
 
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'requires = ["setuptools==80.9.0", "setuptools-scm==9.2.0"]' \
+                'requires = ["setuptools"]'
+  '';
+
+  build-system = [ setuptools ];
 
   dependencies = [
     accelerate
     cut-cross-entropy
     datasets
+    filelock
     hf-transfer
     huggingface-hub
     msgspec
+    numpy
     packaging
     peft
+    pillow
+    protobuf
     psutil
+    regex
     sentencepiece
     torch
+    torchao
     tqdm
     transformers
+    triton
     trl
     tyro
+    typing-extensions
+    wheel
   ];
 
   # No tests
   doCheck = false;
 
-  pythonImportsCheck = [
-    "unsloth_zoo"
-  ];
+  # Importing tries to detect a GPU and fails in pure CPU builders.
+  dontUsePythonImportsCheck = true;
 
   meta = {
     description = "Utils for Unsloth";
diff --git a/pkgs/development/python-modules/unsloth-zoo/dont-require-unsloth.patch b/pkgs/development/python-modules/unsloth-zoo/dont-require-unsloth.patch
index f1f2990d318f..334bc0fb877f 100644
--- a/pkgs/development/python-modules/unsloth-zoo/dont-require-unsloth.patch
+++ b/pkgs/development/python-modules/unsloth-zoo/dont-require-unsloth.patch
@@ -1,29 +1,20 @@
-diff --git a/unsloth_zoo/__init__.py b/unsloth_zoo/__init__.py
-index 2332907..2eed5e9 100644
 --- a/unsloth_zoo/__init__.py
 +++ b/unsloth_zoo/__init__.py
-@@ -64,8 +64,6 @@ pass
+@@ -72,8 +72,6 @@
  
  
  from importlib.util import find_spec
 -if find_spec("unsloth") is None:
 -    raise ImportError("Please install Unsloth via `pip install unsloth`!")
- pass
- del find_spec
- 
-@@ -75,12 +73,13 @@ def get_device_type():
-         return "cuda"
-     elif hasattr(torch, "xpu") and torch.xpu.is_available():
-         return "xpu"
-+    else:
-+        # Allow import during tests
-+        return None
-     raise NotImplementedError("Unsloth currently only works on NVIDIA GPUs and Intel GPUs.")
- pass
- DEVICE_TYPE : str = get_device_type()
+ if find_spec("torch") is None:
+     raise ImportError(
+         "Unsloth: Pytorch is not installed. Go to https://pytorch.org/.\n"\
+@@ -180,8 +178,6 @@
+     os.environ["UNSLOTH_ENABLE_CCE"] = "0"
+ del delete_key, major_torch, minor_torch, torch_version, importlib_version, find_spec
  
 -if not ("UNSLOTH_IS_PRESENT" in os.environ):
 -    raise ImportError("Please install Unsloth via `pip install unsloth`!")
- pass
  
  try:
+     print("🦥 Unsloth: Will patch your computer to enable 2x faster free finetuning.")
