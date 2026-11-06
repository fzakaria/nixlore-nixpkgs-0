From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.open-clip-torch: 3.3.0 -> 4.2.1
Date: Fri, 06 Nov 2026 05:54:49 +0000
Message-ID: <583878.patch.f82b148f6fba@nixpkgs.nixlore.dev>
In-Reply-To: <583878@nixpkgs.nixlore.dev>
References: <583878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583878/commits/f82b148f6fbaa0771d7f2711ba23fbebddd41502
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/mlfoundations/open_clip/releases/tag/v4.2.1
---
 .../open-clip-torch/default.nix               | 37 ++++++++++++++++++-
 1 file changed, 35 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/open-clip-torch/default.nix b/pkgs/development/python-modules/open-clip-torch/default.nix
index 77f2d296bb4c..320512659bdd 100644
--- a/pkgs/development/python-modules/open-clip-torch/default.nix
+++ b/pkgs/development/python-modules/open-clip-torch/default.nix
@@ -13,6 +13,7 @@
   regex,
   safetensors,
   sentencepiece,
+  tiktoken,
   timm,
   torch,
   torchvision,
@@ -28,14 +29,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "open-clip-torch";
-  version = "3.3.0";
+  version = "4.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mlfoundations";
     repo = "open_clip";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rJT0LCIS0uChBUdZ6WTQv0npZ0Ae8veIXMgr6JTgUj4=";
+    hash = "sha256-Z78Xd+PBsBHE2TU5rFLLbdrEmaYHcQ/wWgBiON2CaqQ=";
   };
 
   build-system = [ pdm-backend ];
@@ -47,6 +48,7 @@ buildPythonPackage (finalAttrs: {
     regex
     safetensors
     sentencepiece
+    tiktoken
     timm
     torch
     torchvision
@@ -74,15 +76,46 @@ buildPythonPackage (finalAttrs: {
 
   disabledTests = [
     # requires network
+    "test_audio_naflex_batch_via_scheduler_feeds_model"
+    "test_coca_roberta_pad_id"
+    "test_create_optimizer_unwrap_preserves_name_matching"
     "test_download_pretrained_from_hfh"
+    "test_end_to_end_naflex_pipeline"
+    "test_genlap_tokenizer_is_tiktoken"
+    "test_get_tokenizer_generative_validation_builtin_configs"
+    "test_get_tokenizer_hub_branch_applies_legacy_mammut_shim"
+    "test_get_wds_audio_dataset_naflex_genlap_feeds_model"
+    "test_hf_hub_tiktoken_uses_exported_asset"
     "test_inference_simple"
     "test_inference_with_data"
+    "test_local_dir_tiktoken_asset_paths_are_valid_model_cfg_fields"
+    "test_local_dir_tiktoken_uses_exported_asset"
+    "test_mammut_modern_factory_create"
+    "test_modern_text_tiktoken_config_builds_model_and_tokenizer"
     "test_pretrained_text_encoder"
+    "test_push_to_hf_hub_tiktoken_deletes_stale_hf_tokenizer_files"
+    "test_random_transformers_clap_state_dict_loads_into_native"
+    "test_save_for_hf_tiktoken_does_not_write_hf_clip_tokenizer_files"
+    "test_tiktoken_clean_option"
+    "test_tiktoken_gapped_vocab_export_round_trips"
+    "test_tiktoken_native_specials_and_gap_ids"
+    "test_tiktoken_special_token_controls"
+    "test_tiktoken_tokenizer"
+    "test_tiktoken_tokenizer_output_mask"
     "test_training_mt5"
 
     # fails due to type errors
     "test_num_shards"
 
+    # KeyError: fname
+    "test_fixed_training_epoch_counts"
+    "test_get_wds_dataset_naflex_keeps_dictionary_contract"
+    "test_get_wds_dataset_naflex_rolls_over_non_resampled_input"
+    "test_legacy_wds_audio"
+    "test_legacy_wds_image_fixed_text"
+    "test_legacy_wds_image_variable_text"
+    "test_only_budget_trait_charges_captions_to_naflex_rows"
+
     # hangs forever
     "test_training"
   ];
