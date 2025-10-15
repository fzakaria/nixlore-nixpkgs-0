From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch-geometric: 2.6.1 -> 2.7.0
Date: Wed, 15 Oct 2025 08:25:45 +0000
Message-ID: <452192.patch.7e3f95249ab1@nixpkgs.nixlore.dev>
In-Reply-To: <452192@nixpkgs.nixlore.dev>
References: <452192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452192/commits/7e3f95249ab12ea07ee532d2aa16977062d45750
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyg-team/pytorch_geometric/compare/2.6.1...2.7.0

Changelog: https://github.com/pyg-team/pytorch_geometric/blob/refs/tags/2.7.0/CHANGELOG.md
---
 .../torch-geometric/default.nix               | 41 ++++++++++++++++---
 1 file changed, 35 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/torch-geometric/default.nix b/pkgs/development/python-modules/torch-geometric/default.nix
index 96236ce22b5d..35e96a4ca46d 100644
--- a/pkgs/development/python-modules/torch-geometric/default.nix
+++ b/pkgs/development/python-modules/torch-geometric/default.nix
@@ -17,26 +17,27 @@
   requests,
   torch,
   tqdm,
+  xxhash,
 
   # optional-dependencies
+  # benchmark
   matplotlib,
   networkx,
   pandas,
   protobuf,
   wandb,
+  # dev
   ipython,
   matplotlib-inline,
   pre-commit,
   torch-geometric,
+  # full
   ase,
-  # captum,
   graphviz,
   h5py,
   numba,
   opt-einsum,
-  pgmpy,
   pynndescent,
-  # pytorch-memlab,
   rdflib,
   rdkit,
   scikit-image,
@@ -47,9 +48,18 @@
   tabulate,
   torchmetrics,
   trimesh,
+  # graphgym
   pytorch-lightning,
   yacs,
+  # modelhub
   huggingface-hub,
+  # rag
+  # pcst-fast,
+  datasets,
+  transformers,
+  sentencepiece,
+  accelerate,
+  # test
   onnx,
   onnxruntime,
   pytest,
@@ -63,14 +73,14 @@
 
 buildPythonPackage rec {
   pname = "torch-geometric";
-  version = "2.6.1";
+  version = "2.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyg-team";
     repo = "pytorch_geometric";
     tag = version;
-    hash = "sha256-Zw9YqPQw2N0ZKn5i5Kl4Cjk9JDTmvZmyO/VvIVr6fTU=";
+    hash = "sha256-xlOzpoYRoEfIRWSQoZbEPvUW43AMr3rCgIYnxwG/z3A=";
   };
 
   build-system = [
@@ -87,6 +97,7 @@ buildPythonPackage rec {
     requests
     torch
     tqdm
+    xxhash
   ];
 
   optional-dependencies = {
@@ -113,7 +124,7 @@ buildPythonPackage rec {
       numba
       opt-einsum
       pandas
-      pgmpy
+      # pgmpy
       pynndescent
       # pytorch-memlab
       rdflib
@@ -136,9 +147,19 @@ buildPythonPackage rec {
     modelhub = [
       huggingface-hub
     ];
+    rag = [
+      # pcst-fast (unpackaged)
+      datasets
+      transformers
+      pandas
+      sentencepiece
+      accelerate
+      torchmetrics
+    ];
     test = [
       onnx
       onnxruntime
+      # onnxscript (unpackaged)
       pytest
       pytest-cov-stub
     ];
@@ -153,6 +174,14 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
+  pytestFlags = [
+    # DeprecationWarning: Failing to pass a value to the 'type_params' parameter of
+    # 'typing._eval_type' is deprecated, as it leads to incorrect behaviour when calling
+    # typing._eval_type on a stringified annotation that references a PEP 695 type parameter.
+    # It will be disallowed in Python 3.15.
+    "-Wignore::DeprecationWarning"
+  ];
+
   disabledTests = [
     # RuntimeError: addmm: computation on CPU is not implemented for SparseCsr + SparseCsr @ SparseCsr without MKL.
     # PyTorch built with MKL has better support for addmm with sparse CPU tensors.
