From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torch-geometric: disable tests that fail while calling Metal on Darwin
Date: Wed, 17 Dec 2025 00:45:48 +0000
Message-ID: <471507.patch.694b45b66cb2@nixpkgs.nixlore.dev>
In-Reply-To: <471507@nixpkgs.nixlore.dev>
References: <471507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471507/commits/694b45b66cb2791f653f1751b5e56750333b318f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch-geometric/default.nix      | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/torch-geometric/default.nix b/pkgs/development/python-modules/torch-geometric/default.nix
index 2f8e90f876f6..06ebacdca490 100644
--- a/pkgs/development/python-modules/torch-geometric/default.nix
+++ b/pkgs/development/python-modules/torch-geometric/default.nix
@@ -251,6 +251,19 @@ buildPythonPackage rec {
     "test_feature_store"
   ];
 
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # MPS (Metal) tests are failing when using `libtorch_cpu`.
+    # Crashes in `structured_cat_out_mps`
+    "test/nn/models/test_deep_graph_infomax.py::test_infomax_predefined_model[mps]"
+    "test/nn/norm/test_instance_norm.py::test_instance_norm[True-mps]"
+    "test/nn/norm/test_instance_norm.py::test_instance_norm[False-mps]"
+    "test/nn/norm/test_layer_norm.py::test_layer_norm[graph-True-mps]"
+    "test/nn/norm/test_layer_norm.py::test_layer_norm[graph-False-mps]"
+    "test/nn/norm/test_layer_norm.py::test_layer_norm[node-True-mps]"
+    "test/nn/norm/test_layer_norm.py::test_layer_norm[node-False-mps]"
+    "test/utils/test_scatter.py::test_group_cat[mps]"
+  ];
+
   meta = {
     description = "Graph Neural Network Library for PyTorch";
     homepage = "https://github.com/pyg-team/pytorch_geometric";
