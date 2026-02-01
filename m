From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.lm-eval: update optional-dependencies
Date: Sun, 01 Feb 2026 01:50:02 +0000
Message-ID: <485805.patch.12bd33ea10ae@nixpkgs.nixlore.dev>
In-Reply-To: <485805@nixpkgs.nixlore.dev>
References: <485805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485805/commits/12bd33ea10ae89e0fee16d8d9eaaad550e972a11
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lm-eval/default.nix        | 89 ++++++++++---------
 1 file changed, 46 insertions(+), 43 deletions(-)

diff --git a/pkgs/development/python-modules/lm-eval/default.nix b/pkgs/development/python-modules/lm-eval/default.nix
index ac391d1af742..872148fed82e 100644
--- a/pkgs/development/python-modules/lm-eval/default.nix
+++ b/pkgs/development/python-modules/lm-eval/default.nix
@@ -11,52 +11,40 @@
   datasets,
   dill,
   evaluate,
+  jinja2,
   jsonlines,
   more-itertools,
-  numexpr,
   peft,
-  pybind11,
   pytablewriter,
   rouge-score,
   sacrebleu,
   scikit-learn,
   sqlitedict,
   torch,
-  tqdm-multiprocess,
   transformers,
+  typing-extensions,
   word2number,
   zstandard,
 
   # optional-dependencies
-  # api
   aiohttp,
-  requests,
-  tenacity,
-  tiktoken,
-  tqdm,
-  # dscrim_eval
-  statsmodels,
-  # hf_transfer
   hf-transfer,
-  # ifeval
   immutabledict,
   langdetect,
+  librosa,
   nltk,
-  # neuronx
+  numpy,
   optimum,
-  # mamba
-  causal-conv1d,
-  mamba-ssm,
-  # math
-  antlr4-python3-runtime,
-  sympy,
-  # sentencepiece
+  pandas,
+  pymorphy2,
+  requests,
   sentencepiece,
-  # vllm
+  soundfile,
+  statsmodels,
+  tenacity,
+  tiktoken,
+  tqdm,
   vllm,
-  # wandb
-  numpy,
-  pandas,
   wandb,
 
   # tests
@@ -81,23 +69,18 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
-    accelerate
     datasets
     dill
     evaluate
+    jinja2
     jsonlines
     more-itertools
-    numexpr
-    peft
-    pybind11
     pytablewriter
     rouge-score
     sacrebleu
     scikit-learn
     sqlitedict
-    torch
-    tqdm-multiprocess
-    transformers
+    typing-extensions
     word2number
     zstandard
   ];
@@ -110,21 +93,25 @@ buildPythonPackage (finalAttrs: {
       tiktoken
       tqdm
     ];
+    audiolm_qwen = [
+      librosa
+      soundfile
+    ];
     discrim_eval = [ statsmodels ];
+    hf = [
+      accelerate
+      peft
+      torch
+      transformers
+    ];
     hf_transfer = [ hf-transfer ];
     ifeval = [
       immutabledict
       langdetect
       nltk
     ];
-    neuronx = [ optimum ] ++ optimum.optional-dependencies.neuronx;
-    mamba = [
-      causal-conv1d
-      mamba-ssm
-    ];
-    math = [
-      antlr4-python3-runtime
-      sympy
+    libra = [
+      pymorphy2
     ];
     optimum = [ optimum ] ++ optimum.optional-dependencies.openvino;
     sentencepiece = [ sentencepiece ];
@@ -134,9 +121,23 @@ buildPythonPackage (finalAttrs: {
       pandas
       wandb
     ];
-    # Still missing dependencies for the following:
-    # deepsparse, gptq, ibm_watsonx_ai, multilingual, promptsource, sparseml,
-    # zeno, gptqmodel, japanese_leaderboard; all = [...];
+    # Still missing dependencies for the following optional dependency groups:
+    # - acpbench
+    # - deepsparse
+    # - gptq
+    # - gptqmodel
+    # - ibm_watsonx_ai
+    # - ipex
+    # - japanese_leaderboard
+    # - longbench
+    # - math
+    # - multilingual
+    # - ruler
+    # - sae_lens
+    # - sparsify
+    # - tasks
+    # - unitxt
+    # - zeno
   };
 
   pythonRelaxDeps = [ "datasets" ];
@@ -145,9 +146,11 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytestCheckHook
+    sentencepiece
     writableTmpDirAsHomeHook
   ]
-  ++ finalAttrs.passthru.optional-dependencies.api;
+  ++ finalAttrs.passthru.optional-dependencies.api
+  ++ finalAttrs.passthru.optional-dependencies.hf;
 
   disabledTests = [
     "test_deepsparse" # deepsparse is not available
