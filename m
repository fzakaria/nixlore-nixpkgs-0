From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lm-eval: 0.4.11 -> 0.4.13
Date: Sat, 03 Oct 2026 02:58:06 +0000
Message-ID: <569652.patch.d2d9ae340668@nixpkgs.nixlore.dev>
In-Reply-To: <569652@nixpkgs.nixlore.dev>
References: <569652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569652/commits/d2d9ae340668c77d690c3fdbf1f21447412b0845
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lm-eval/default.nix        | 25 +++++++++++++++----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/lm-eval/default.nix b/pkgs/development/python-modules/lm-eval/default.nix
index 268986754351..59fc968fcccb 100644
--- a/pkgs/development/python-modules/lm-eval/default.nix
+++ b/pkgs/development/python-modules/lm-eval/default.nix
@@ -31,6 +31,7 @@
   immutabledict,
   langdetect,
   librosa,
+  litellm,
   nltk,
   numpy,
   optimum,
@@ -47,20 +48,21 @@
   wandb,
 
   # tests
+  pillow,
   pytestCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "lm-eval";
-  version = "0.4.11";
+  version = "0.4.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "EleutherAI";
     repo = "lm-evaluation-harness";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+zhZ+I+gzoF7g0xYvlPbZFcFy2PuFOgNTFLvbmdE1R0=";
+    hash = "sha256-ju9DcClupxlFW1Ik7NUIJtYE+G6lFEwLYoTXCzOmwVs=";
   };
 
   build-system = [
@@ -72,16 +74,15 @@ buildPythonPackage (finalAttrs: {
     dill
     evaluate
     jinja2
-    jsonlines
     more-itertools
     pytablewriter
     rouge-score
     sacrebleu
     scikit-learn
     sqlitedict
+    tqdm
     typing-extensions
     word2number
-    zstandard
   ];
 
   optional-dependencies = {
@@ -92,6 +93,10 @@ buildPythonPackage (finalAttrs: {
       tiktoken
       tqdm
     ];
+    archiver = [
+      jsonlines
+      zstandard
+    ];
     audiolm_qwen = [
       librosa
       soundfile
@@ -111,6 +116,13 @@ buildPythonPackage (finalAttrs: {
     libra = [
       pymorphy2
     ];
+    litellm = [
+      aiohttp
+      litellm
+      requests
+      tenacity
+      tqdm
+    ];
     optimum = [ optimum ] ++ optimum.optional-dependencies.openvino;
     sentencepiece = [ sentencepiece ];
     vllm = [ vllm ];
@@ -124,15 +136,18 @@ buildPythonPackage (finalAttrs: {
     # - deepsparse
     # - gptq
     # - gptqmodel
+    # - habana
     # - ibm_watsonx_ai
     # - ipex
     # - japanese_leaderboard
     # - longbench
     # - math
     # - multilingual
+    # - onnxruntime-genai
     # - ruler
     # - sparsify
     # - tasks
+    # - trackio
     # - unitxt
     # - zeno
   };
@@ -142,6 +157,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "lm_eval" ];
 
   nativeCheckInputs = [
+    pillow
     pytestCheckHook
     sentencepiece
     writableTmpDirAsHomeHook
@@ -162,7 +178,6 @@ buildPythonPackage (finalAttrs: {
     "tests/models/test_bos_handling.py"
     "tests/models/test_huggingface.py"
     "tests/test_evaluator.py"
-    "tests/test_include_path.py"
     "tests/test_prompt.py"
     "tests/test_task_manager.py"
     "tests/test_tasks.py"
