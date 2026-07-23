From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sentence-transformers: 5.4.1 -> 5.6.1
Date: Thu, 23 Jul 2026 17:36:19 +0000
Message-ID: <544940.patch.0bab11e5982f@nixpkgs.nixlore.dev>
In-Reply-To: <544940@nixpkgs.nixlore.dev>
References: <544940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544940/commits/0bab11e5982fc2d79e0464198c7af87342bb5006
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/sentence-transformers/compare/v5.4.1...v5.6.1

Changelog: https://github.com/huggingface/sentence-transformers/releases/tag/v5.6.1
---
 .../python-modules/sentence-transformers/default.nix  | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
index e9e46a0ca2d2..65dd8eeca4d9 100644
--- a/pkgs/development/python-modules/sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/sentence-transformers/default.nix
@@ -20,7 +20,6 @@
 
   # optional-dependencies
   # image
-  pillow,
   # train
   accelerate,
   datasets,
@@ -34,14 +33,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sentence-transformers";
-  version = "5.4.1";
+  version = "5.6.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "sentence-transformers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VZu50DVuU0P7o3+iKVWougui7nWSrnP/eza0Rqtt7ZU=";
+    hash = "sha256-nV378rNxaIdPjshxkgqCpQuUQmh7/Z7xhhD5u9KT81A=";
   };
 
   build-system = [ setuptools ];
@@ -159,10 +159,15 @@ buildPythonPackage (finalAttrs: {
     "tests/base/modules/"
     "tests/base/test_model.py"
     "tests/base/test_model_card.py"
+    "tests/base/test_model_type_subclass.py"
     "tests/cross_encoder/evaluation/test_reranking.py"
+    "tests/cross_encoder/losses/test_rerank_losses_dtype.py"
     "tests/cross_encoder/test_model.py"
     "tests/cross_encoder/test_model_card.py"
     "tests/cross_encoder/test_train_stsb.py"
+    "tests/sentence_transformer/losses/test_adaptive_layer.py"
+    "tests/sentence_transformer/losses/test_denoising_auto_encoder.py"
+    "tests/sentence_transformer/losses/test_embed_distill.py"
     "tests/sentence_transformer/test_compute_embeddings.py"
     "tests/sentence_transformer/test_model.py"
     "tests/sentence_transformer/test_model_card.py"
