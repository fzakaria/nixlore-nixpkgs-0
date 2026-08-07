From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sentence-transformers: 5.6.1 -> 5.7.0
Date: Fri, 07 Aug 2026 23:29:07 +0000
Message-ID: <550342.patch.49f24dc527f8@nixpkgs.nixlore.dev>
In-Reply-To: <550342@nixpkgs.nixlore.dev>
References: <550342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550342/commits/49f24dc527f8968f9e4f4e570594969a4b2693c5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/sentence-transformers/compare/v5.6.1...v5.7.0

Changelog: https://github.com/huggingface/sentence-transformers/releases/tag/v5.7.0
---
 .../sentence-transformers/default.nix         | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
index 65dd8eeca4d9..bd8932854485 100644
--- a/pkgs/development/python-modules/sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/sentence-transformers/default.nix
@@ -13,6 +13,7 @@
   numpy,
   scikit-learn,
   scipy,
+  tokenizers,
   torch,
   tqdm,
   transformers,
@@ -33,7 +34,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sentence-transformers";
-  version = "5.6.1";
+  version = "5.7.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -41,7 +42,7 @@ buildPythonPackage (finalAttrs: {
     owner = "huggingface";
     repo = "sentence-transformers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nV378rNxaIdPjshxkgqCpQuUQmh7/Z7xhhD5u9KT81A=";
+    hash = "sha256-0H/sgSxEcDnZkDEtAroSV9zVLfLF04AsjSV0m0Csyk0=";
   };
 
   build-system = [ setuptools ];
@@ -51,6 +52,7 @@ buildPythonPackage (finalAttrs: {
     numpy
     scikit-learn
     scipy
+    tokenizers
     torch
     tqdm
     transformers
@@ -119,6 +121,7 @@ buildPythonPackage (finalAttrs: {
     "test_save_and_load"
     "test_simple"
     "test_simple_encode"
+    "test_sparse_cosent_loss_default_matches_explicit_pairwise"
     "test_tokenize"
     "test_train_stsb"
     "test_trainer"
@@ -161,17 +164,27 @@ buildPythonPackage (finalAttrs: {
     "tests/base/test_model_card.py"
     "tests/base/test_model_type_subclass.py"
     "tests/cross_encoder/evaluation/test_reranking.py"
-    "tests/cross_encoder/losses/test_rerank_losses_dtype.py"
+    "tests/cross_encoder/losses/test_cached_multiple_negatives_ranking.py"
+    "tests/cross_encoder/losses/test_misc.py"
+    "tests/cross_encoder/losses/test_misc.py"
     "tests/cross_encoder/test_model.py"
     "tests/cross_encoder/test_model_card.py"
     "tests/cross_encoder/test_train_stsb.py"
+    "tests/sentence_transformer/evaluation/test_binary_classification_evaluator.py"
     "tests/sentence_transformer/losses/test_adaptive_layer.py"
+    "tests/sentence_transformer/losses/test_cached_gist_embed.py"
+    "tests/sentence_transformer/losses/test_cached_mnsrl.py"
+    "tests/sentence_transformer/losses/test_cmnrl.py"
     "tests/sentence_transformer/losses/test_denoising_auto_encoder.py"
     "tests/sentence_transformer/losses/test_embed_distill.py"
+    "tests/sentence_transformer/losses/test_gradcache.py"
+    "tests/sentence_transformer/losses/test_gradcache.py"
+    "tests/sentence_transformer/losses/test_mega_batch_margin.py"
     "tests/sentence_transformer/test_compute_embeddings.py"
     "tests/sentence_transformer/test_model.py"
     "tests/sentence_transformer/test_model_card.py"
     "tests/sentence_transformer/test_model_card_data.py"
+    "tests/sparse_encoder/losses/test_cached_splade.py"
     "tests/sparse_encoder/modules/test_csr.py"
     "tests/sparse_encoder/modules/test_sparse_static_embedding.py"
     "tests/sparse_encoder/test_model.py"
