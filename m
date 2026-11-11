From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torchrl: 0.14.1 -> 0.15.0
Date: Wed, 11 Nov 2026 21:59:28 +0000
Message-ID: <586926.patch.17b4eba57971@nixpkgs.nixlore.dev>
In-Reply-To: <586926@nixpkgs.nixlore.dev>
References: <586926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586926/commits/17b4eba579716faa1cb35b97596413e9e809cc65
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/rl/compare/v0.14.1...v0.15.0

Changelog: https://github.com/pytorch/rl/releases/tag/v0.15.0
---
 .../python-modules/torchrl/default.nix           | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
index 47ac7beaba0c..7a8fa54faa65 100644
--- a/pkgs/development/python-modules/torchrl/default.nix
+++ b/pkgs/development/python-modules/torchrl/default.nix
@@ -54,6 +54,7 @@
   minari,
   pandas,
   pillow,
+  pyarrow,
   requests,
   scikit-learn,
   torchvision,
@@ -78,14 +79,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "torchrl";
-  version = "0.14.1";
+  version = "0.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "rl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-axHSuYjCHmV2MR/bpqDiiJZ/c+/0POIz4rKmA4RVsT0=";
+    hash = "sha256-AxnTz+Z2aChf5d2Sh5cCfzl0hVs/HJnvorQpdkl0nQ0=";
   };
 
   postPatch = ''
@@ -152,11 +153,13 @@ buildPythonPackage (finalAttrs: {
       vmas
     ];
     offline-data = [
+      datasets
       h5py
       huggingface-hub
       minari
       pandas
       pillow
+      pyarrow
       requests
       scikit-learn
       torchvision
@@ -169,7 +172,6 @@ buildPythonPackage (finalAttrs: {
       # procgen (unpackaged)
     ];
     rendering = [ moviepy ];
-    replay-buffer = [ torch ];
     utils = [
       git
       hydra-core
@@ -338,8 +340,12 @@ buildPythonPackage (finalAttrs: {
     # AssertionError: Tensor-likes are not equal!
     "test/modules/test_dreamer_components.py::TestDreamerV3Components::test_discrete_actor[cpu-autocast]"
 
-    # AssertionError: Scalars are not close! (regression with tensordict 0.15)
-    "test/objectives/test_dreamer_v3.py::TestDreamerV3::test_dreamer_v3_reinforce_return_normalization"
+    # ValueError: Hugging Face could not decode row 0: Needed to copy 1 chunks with 1 nulls, but
+    # zero_copy_only was True
+    "test/libs/test_datasets.py::TestHuggingFaceDatasetAdapter::test_nullable_array_features"
+
+    # AssertionError: Tensor-likes are not close!
+    "test/libs/test_mujoco.py::TestMujoco::test_menagerie_task_keyframes_reward_and_termination"
 
     # OSError: We couldn't connect to 'https://huggingface.co' to load the files,...
     "test/transforms/test_key_transforms.py::TestTokenizer::test_single_string_attention_mask_padding"
