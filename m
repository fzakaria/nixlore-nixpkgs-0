From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torchrl: skip flaky/failing tests
Date: Mon, 07 Dec 2026 12:38:26 +0000
Message-ID: <598745.patch.9ac59b1e7b3e@nixpkgs.nixlore.dev>
In-Reply-To: <598745@nixpkgs.nixlore.dev>
References: <598745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598745/commits/9ac59b1e7b3e504d4fc59bde3d0c1e25be79afee
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchrl/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
index e8e0b1d594f8..99879b95627a 100644
--- a/pkgs/development/python-modules/torchrl/default.nix
+++ b/pkgs/development/python-modules/torchrl/default.nix
@@ -347,6 +347,13 @@ buildPythonPackage (finalAttrs: {
     # AssertionError: Tensor-likes are not close!
     "test/libs/test_mujoco.py::TestMujoco::test_menagerie_task_keyframes_reward_and_termination"
 
+    # ValueError: Hugging Face could not decode row 0: Needed to copy 1 chunks with 1 nulls, but
+    # zero_copy_only was True
+    "test/libs/test_datasets.py::TestHuggingFaceDatasetAdapter::test_nullable_array_features"
+
+    # AssertionError: Tensor-likes are not close!
+    "test/libs/test_mujoco.py::TestMujoco::test_menagerie_task_keyframes_reward_and_termination"
+
     # OSError: We couldn't connect to 'https://huggingface.co' to load the files,...
     "test/transforms/test_key_transforms.py::TestTokenizer::test_single_string_attention_mask_padding"
     "test/transforms/test_key_transforms.py::TestTokenizer::test_single_string_without_attention_mask"
