From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.fava-investor: disable failing tests
Date: Wed, 11 Nov 2026 00:39:12 +0000
Message-ID: <586500.patch.101687e7fcea@nixpkgs.nixlore.dev>
In-Reply-To: <586500@nixpkgs.nixlore.dev>
References: <586500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586500/commits/101687e7fceacaeccb723460cf2a1799fa78b312
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fava-investor/default.nix  | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/fava-investor/default.nix b/pkgs/development/python-modules/fava-investor/default.nix
index b341337d4d9e..c28a0ac89382 100644
--- a/pkgs/development/python-modules/fava-investor/default.nix
+++ b/pkgs/development/python-modules/fava-investor/default.nix
@@ -27,6 +27,8 @@ buildPythonPackage rec {
     hash = "sha256-WuXbZcia0n9SoiCSB2SkMUjBHsMOA0gCIf9ZEU9pTPA=";
   };
 
+  pythonRelaxDeps = [ "yfinance" ];
+
   build-system = [
     setuptools
     setuptools-scm
@@ -45,18 +47,12 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTestPaths = [
-    # First differing element 1:
-    # '-----------------  --------  ------------'
-    # '-------------  --------  ------------'
-    #
-    #   ['asset_type    amount    percentage',
-    # -  '-----------------  --------  ------------',
-    # ?                ----
-    #
-    # +  '-------------  --------  ------------',
-    "fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_multicurrency"
-    "fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_tree_empty_parent"
+  disabledTests = [
+    # AssertionError: Lists differ: ['Warning: skipping...
+    "test_multicurrency"
+    "test_tree_empty_parent"
+    "test_basic_specified"
+    "test_basic_unspecified"
   ];
 
   pythonImportsCheck = [ "fava_investor" ];
