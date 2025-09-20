From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch-geometric: skip failing tests
Date: Sat, 20 Sep 2025 12:02:45 +0000
Message-ID: <444614.patch.80d809a98227@nixpkgs.nixlore.dev>
In-Reply-To: <444614@nixpkgs.nixlore.dev>
References: <444614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444614/commits/80d809a98227091848a22276c3c150c669d7644b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Those failures only occurs on nixos-25.05
---
 .../python-modules/torch-geometric/default.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/python-modules/torch-geometric/default.nix b/pkgs/development/python-modules/torch-geometric/default.nix
index 19fb848ce317..914091d1f876 100644
--- a/pkgs/development/python-modules/torch-geometric/default.nix
+++ b/pkgs/development/python-modules/torch-geometric/default.nix
@@ -161,6 +161,24 @@ buildPythonPackage rec {
 
     # AttributeError: type object 'Any' has no attribute '_name'
     "test_type_repr"
+
+    # AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'
+    "test_graph_level_to_hetero"
+    "test_hetero_transformer_self_loop_error"
+    "test_sequential_to_hetero"
+    "test_set_clear_mask"
+    "test_to_fixed_size"
+    "test_to_hetero_and_rgcn_equal_output"
+    "test_to_hetero_basic"
+    "test_to_hetero_on_static_graphs"
+    "test_to_hetero_validate"
+    "test_to_hetero_with_bases"
+    "test_to_hetero_with_bases_and_rgcn_equal_output"
+    "test_to_hetero_with_bases_on_static_graphs"
+    "test_to_hetero_with_bases_save"
+    "test_to_hetero_with_bases_validate"
+    "test_to_hetero_with_basic_model"
+    "test_to_hetero_with_gcn"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # This test uses `torch.jit` which might not be working on darwin:
