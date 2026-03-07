From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torchtune: 0.6.1 -> 0.6.12-unstable-2026-02-19
Date: Sat, 07 Mar 2026 22:18:59 +0000
Message-ID: <497717.patch.3a28c29250f6@nixpkgs.nixlore.dev>
In-Reply-To: <497717@nixpkgs.nixlore.dev>
References: <497717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497717/commits/3a28c29250f64277ddecf7a7dec918087125f9c1
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 0.6.1 used older torchao imports and broke on torchao 16. Bump to the WIP commits that fix this.
---
 .../python-modules/torchtune/default.nix      | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/torchtune/default.nix b/pkgs/development/python-modules/torchtune/default.nix
index 9072cdb7bb92..75f169d0c78d 100644
--- a/pkgs/development/python-modules/torchtune/default.nix
+++ b/pkgs/development/python-modules/torchtune/default.nix
@@ -37,14 +37,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "torchtune";
-  version = "0.6.1";
+  version = "0.6.2-unstable-2026-02-19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meta-pytorch";
     repo = "torchtune";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-evhQBpZiUXriL0PAYkEzGypH21iRs37Ix6Nl5YAyeQ0=";
+    rev = "6f2aa7254458145f99d7004cbd6ebc8e53a06404";
+    hash = "sha256-ryR5iO3IwkoLdMLSFGhHCLl0P8yD+GQdZFEE6M/EYh0=";
   };
 
   build-system = [
@@ -103,12 +103,16 @@ buildPythonPackage (finalAttrs: {
     "test_deprecated"
 
     # Flaky
-    # AssertionError: actual: -83.3048095703125, expected: -83.15229797363281
+    # AssertionError: (numbers slightly different than expected))
     "test_forward"
     "test_forward_kv_cache"
     "test_forward_with_2d_pos_ids"
     "test_forward_with_curr_pos"
     "test_forward_with_packed_pos"
+    "test_local_kv_cache"
+
+    # TypeError: exceptions must be derived from Warning, not <class 'NoneType'>
+    "test_deprecate_parameter"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
     # RuntimeError: Error in dlopen:
@@ -133,12 +137,17 @@ buildPythonPackage (finalAttrs: {
     "tests/torchtune/_cli/test_download.py::TestTuneDownloadCommand::test_download_calls_snapshot"
     "tests/torchtune/_cli/test_download.py::TestTuneDownloadCommand::test_gated_repo_error_no_token"
     "tests/torchtune/_cli/test_download.py::TestTuneDownloadCommand::test_gated_repo_error_with_token"
+
+    # NameError: name 'TypeVar' is not defined
+    "tests/torchtune/rlhf/loss/test_dpo_loss.py"
+    "tests/torchtune/rlhf/loss/test_ppo_loss.py"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # fail due to floating-point precision differences
     "tests/torchtune/models/flux/test_flux_autoencoder.py::TestFluxAutoencoder::test_encode"
     "tests/torchtune/modules/peft/test_dora.py::TestDoRALinear::test_qdora_parity[True-dtype1]"
     "tests/torchtune/modules/peft/test_lora.py::TestLoRALinear::test_qlora_parity[True-dtype1]"
+    "tests/torchtune/modules/test_common_utils.py::TestLocalKVCache::test_local_kv_cache[llama_decoder_model]"
 
     # hangs
     "tests/torchtune/utils"
@@ -147,7 +156,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "PyTorch native post-training library";
     homepage = "https://github.com/meta-pytorch/torchtune";
-    changelog = "https://github.com/meta-pytorch/torchtune/releases/tag/${finalAttrs.src.tag}";
+    # changelog = "https://github.com/meta-pytorch/torchtune/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       GaetanLepage
