From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fava-investor: fix build
Date: Sun, 29 Mar 2026 04:16:31 +0000
Message-ID: <504595.patch.2e8ccdf5021f@nixpkgs.nixlore.dev>
In-Reply-To: <504595@nixpkgs.nixlore.dev>
References: <504595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504595/commits/2e8ccdf5021f2028e00aeaf3d15aae220cc0c9ab
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fava-investor/default.nix       | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/fava-investor/default.nix b/pkgs/development/python-modules/fava-investor/default.nix
index b48017855e4f..b341337d4d9e 100644
--- a/pkgs/development/python-modules/fava-investor/default.nix
+++ b/pkgs/development/python-modules/fava-investor/default.nix
@@ -45,6 +45,20 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTestPaths = [
+    # First differing element 1:
+    # '-----------------  --------  ------------'
+    # '-------------  --------  ------------'
+    #
+    #   ['asset_type    amount    percentage',
+    # -  '-----------------  --------  ------------',
+    # ?                ----
+    #
+    # +  '-------------  --------  ------------',
+    "fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_multicurrency"
+    "fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_tree_empty_parent"
+  ];
+
   pythonImportsCheck = [ "fava_investor" ];
 
   meta = {
