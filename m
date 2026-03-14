From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sentence-transformers: 5.2.3 -> 5.3.0
Date: Sat, 14 Mar 2026 11:42:24 +0000
Message-ID: <499803.patch.6553a155e483@nixpkgs.nixlore.dev>
In-Reply-To: <499803@nixpkgs.nixlore.dev>
References: <499803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499803/commits/6553a155e4835f62871d5e1cd118ce7540d0b015
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/sentence-transformers/compare/v5.2.3...v5.3.0

Changelog: https://github.com/huggingface/sentence-transformers/releases/tag/v5.3.0
---
 .../python-modules/sentence-transformers/default.nix     | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
index 08a3d12074f4..7983ee7d711f 100644
--- a/pkgs/development/python-modules/sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/sentence-transformers/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sentence-transformers";
-  version = "5.2.3";
+  version = "5.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "sentence-transformers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-btbyPSsRAltd/hz5wFx70IKqn72e4VImaSgsqiFzTpM=";
+    hash = "sha256-xf5ujZH7OH81ofavytI/Zd0PCkRf6rIoXzWI9kUjoDE=";
   };
 
   build-system = [ setuptools ];
@@ -100,7 +100,9 @@ buildPythonPackage (finalAttrs: {
     "test_mse_loss_matryoshka"
     "test_nanobeir_evaluator"
     "test_negative_dimension_raises_error"
+    "test_pairwise_angle_sim_even_and_odd_sparse_embeddings"
     "test_paraphrase_mining"
+    "test_pooling_prompt_attention_mask_respects_include_prompt"
     "test_pretrained_model"
     "test_router_as_middle_module"
     "test_router_backwards_compatibility"
@@ -151,14 +153,17 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # Tests require network access
     "tests/cross_encoder/test_cross_encoder.py"
+    "tests/cross_encoder/test_model_card.py"
     "tests/cross_encoder/test_train_stsb.py"
     "tests/evaluation/test_information_retrieval_evaluator.py"
     "tests/sparse_encoder/models/test_csr.py"
     "tests/sparse_encoder/models/test_sparse_static_embedding.py"
+    "tests/sparse_encoder/test_model_card.py"
     "tests/sparse_encoder/test_opensearch_models.py"
     "tests/sparse_encoder/test_pretrained.py"
     "tests/sparse_encoder/test_sparse_encoder.py"
     "tests/test_compute_embeddings.py"
+    "tests/test_model_card.py"
     "tests/test_model_card_data.py"
     "tests/test_multi_process.py"
     "tests/test_pretrained_stsb.py"
