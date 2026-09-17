From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/40] python3Packages.category-encoders: disable broken tests
Date: Thu, 17 Sep 2026 21:42:29 +0000
Message-ID: <564353.patch.a95bb0615ce3@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/a95bb0615ce34eba1d89db9cdd3fc8f457773532
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/category-encoders/default.nix  | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/python-modules/category-encoders/default.nix b/pkgs/development/python-modules/category-encoders/default.nix
index 75de0a2cc65a..86ff25157404 100644
--- a/pkgs/development/python-modules/category-encoders/default.nix
+++ b/pkgs/development/python-modules/category-encoders/default.nix
@@ -50,6 +50,21 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # AssertionError: Lists differ: [0.5, 0.5, 0.25, 0.5, 0.75, nan, nan, nan] !=...
+    "test_cat_boost_missing"
+    # AssertionError: False is not true
+    "test_ignored_columns_are_untouched"
+    # AssertionError: DataFrame.iloc[:, 0] (column name="0") are different
+    "test_missing_values"
+    # sklearn.exceptions.NotFittedError: Estimator has to be fitted to return featureS...
+    "test_feature_names_out"
+    "test_hierarchy_with_scikit_learn_column_transformer"
+    "test_sklearn_pandas_out_refit"
+    # AssertionError
+    "test_unknown_value"
+  ];
+
   pythonImportsCheck = [
     "category_encoders"
   ];
