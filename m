From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch-geometric: disable tests that fail on Darwin
Date: Sun, 05 Oct 2025 21:55:31 +0000
Message-ID: <448961.patch.6417b7a0887c@nixpkgs.nixlore.dev>
In-Reply-To: <448961@nixpkgs.nixlore.dev>
References: <448961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448961/commits/6417b7a0887ca85d3a6a298f11bf0af45a31fc88
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"RuntimeError: no response from torch_shm_manager".
---
 .../python-modules/torch-geometric/default.nix        | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/torch-geometric/default.nix b/pkgs/development/python-modules/torch-geometric/default.nix
index 4557ecfe0648..96236ce22b5d 100644
--- a/pkgs/development/python-modules/torch-geometric/default.nix
+++ b/pkgs/development/python-modules/torch-geometric/default.nix
@@ -191,6 +191,17 @@ buildPythonPackage rec {
     # This test uses `torch.jit` which might not be working on darwin:
     # RuntimeError: required keyword attribute 'value' has the wrong type
     "test_traceable_my_conv_with_self_loops"
+
+    # RuntimeError: no response from torch_shm_manager
+    "test_data_loader"
+    "test_data_share_memory"
+    "test_dataloader"
+    "test_edge_index_dataloader"
+    "test_heterogeneous_dataloader"
+    "test_index_dataloader"
+    "test_multiprocessing"
+    "test_share_memory"
+    "test_storage_tensor_methods"
   ]
   ++ lib.optionals (pythonAtLeast "3.13") [
     # RuntimeError: Dynamo is not supported on Python 3.13+
