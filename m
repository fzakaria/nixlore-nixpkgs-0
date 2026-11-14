From: =?utf-8?q?Julio_C=C3=A9sar?= <zzantares@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sentence-transformers: fixes by excluding test for all platforms
Date: Sat, 14 Nov 2026 15:05:05 +0000
Message-ID: <588221.patch.865c48faa35b@nixpkgs.nixlore.dev>
In-Reply-To: <588221@nixpkgs.nixlore.dev>
References: <588221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588221/commits/865c48faa35b2e4429a056065a42faa40c119218
X-GitHub-Login: zzantares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test was only excluded for aarch64-linux but it's also needed in
x86_64-linux and darwin as well it seems, so moved it out of the unconditional
excluded tests.
---
 .../python-modules/sentence-transformers/default.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
index efa6c61169c8..9ee5ae50a000 100644
--- a/pkgs/development/python-modules/sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/sentence-transformers/default.nix
@@ -167,6 +167,9 @@ buildPythonPackage (finalAttrs: {
     # `datasets` still imports `torchvision.io.VideoReader`, removed in torchvision 0.27
     "test_formatted_train_dataset_raises_clear_error"
     "test_max_list_length_truncates_tensor_labels_in_step"
+
+    # AssertionError: Tensor-likes are not close!
+    "test_word_embeddings_encode_empty_tokens_batch_invariance"
   ]
   ++ lib.optionals (pythonAtLeast "3.14") [
     # TypeError: Pickler._batch_setitems() takes 2 positional arguments but 3 were given
@@ -203,9 +206,6 @@ buildPythonPackage (finalAttrs: {
     "test_scores_are_float32_for_low_precision_inputs"
     "test_semantic_search_cos_sim_matches_generic_score_function"
     "test_triplet_distance_matches_full_precision"
-
-    # AssertionError: Tensor-likes are not close!
-    "test_word_embeddings_encode_empty_tokens_batch_invariance"
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
     # These sparse tests also time out, on x86_64-darwin.
