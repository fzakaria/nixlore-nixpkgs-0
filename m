From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mrsqm: 4 -> 0.0.7; modernize
Date: Sat, 07 Nov 2026 18:13:09 +0000
Message-ID: <584616.patch.4cecc9da820e@nixpkgs.nixlore.dev>
In-Reply-To: <584616@nixpkgs.nixlore.dev>
References: <584616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584616/commits/4cecc9da820e93cc1a7080c11ee3d3802c6a9cc3
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the package to be in line with modern python packaging, and
updates it to version 0.0.7(the version 4 we had packaged previously is
actually listed as 0.0.5 in the release notes)

Also includes a small patch to fix its compatibility with current
scikit-learn versions
---
 .../python-modules/mrsqm/default.nix          | 42 ++++++++++---------
 .../python-modules/mrsqm/sklearn-fixes.patch  | 31 ++++++++++++++
 2 files changed, 54 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/development/python-modules/mrsqm/sklearn-fixes.patch

diff --git a/pkgs/development/python-modules/mrsqm/default.nix b/pkgs/development/python-modules/mrsqm/default.nix
index e1c70f23bc72..1d3d2760468f 100644
--- a/pkgs/development/python-modules/mrsqm/default.nix
+++ b/pkgs/development/python-modules/mrsqm/default.nix
@@ -13,31 +13,21 @@
   nix-update-script,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mrsqm";
-  version = "4";
+  version = "0.0.7";
   pyproject = true;
 
-  build-system = [
-    setuptools
-  ];
-
   src = fetchFromGitHub {
     owner = "mlgig";
     repo = "mrsqm";
-    tag = "r${version}";
-    hash = "sha256-59f18zItV3K6tXcg1v1q2Z8HYrQB8T0ntaaqjxeAEbM=";
+    tag = "v.${finalAttrs.version}";
+    hash = "sha256-5K6vCU0HExnmYNThZNDCbEtII9bUGauxDtKkJXe/85Q=";
   };
 
-  buildInputs = [ fftw ];
-
-  nativeBuildInputs = [ cython ];
-
-  dependencies = [
-    pandas
-    scikit-learn
-    numpy
-    pip
+  patches = [
+    # Fixes for changes to the SKLearn API
+    ./sklearn-fixes.patch
   ];
 
   postPatch = ''
@@ -47,6 +37,20 @@ buildPythonPackage rec {
       --replace-fail "numpy==" "numpy>="
   '';
 
+  build-system = [
+    setuptools
+    cython
+  ];
+
+  buildInputs = [ fftw ];
+
+  dependencies = [
+    pandas
+    scikit-learn
+    numpy
+    pip
+  ];
+
   preBuild = ''
     export HOME=$(mktemp -d)
   '';
@@ -71,8 +75,8 @@ buildPythonPackage rec {
   meta = {
     description = "MrSQM (Multiple Representations Sequence Miner) is a time series classifier";
     homepage = "https://pypi.org/project/mrsqm";
-    changelog = "https://github.com/mlgig/mrsqm/releases/tag/v.${src.tag}";
+    changelog = "https://github.com/mlgig/mrsqm/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.gpl3Only;
     maintainers = [ ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/mrsqm/sklearn-fixes.patch b/pkgs/development/python-modules/mrsqm/sklearn-fixes.patch
new file mode 100644
index 000000000000..4e559d2bf236
--- /dev/null
+++ b/pkgs/development/python-modules/mrsqm/sklearn-fixes.patch
@@ -0,0 +1,31 @@
+diff --git i/src/mrsqm/mrsqm_wrapper.pyx w/src/mrsqm/mrsqm_wrapper.pyx
+index 8f62970..82147b9 100644
+--- i/src/mrsqm/mrsqm_wrapper.pyx
++++ w/src/mrsqm/mrsqm_wrapper.pyx
+@@ -10,6 +10,8 @@ from sklearn.linear_model import LogisticRegression, RidgeClassifierCV
+ 
+ from sklearn.feature_selection import SelectKBest, chi2, VarianceThreshold
+ 
++from sklearn.base import BaseEstimator
++
+ 
+ 
+ import logging
+@@ -530,7 +532,7 @@ class MrSQMTransformer:
+ 
+ ######################### MrSQM Classifier #########################
+ 
+-class MrSQMClassifier:
++class MrSQMClassifier(BaseEstimator):
+     '''     
+     Overview: MrSQM is an efficient time series classifier utilizing symbolic representations of time series. MrSQM implements four different feature selection strategies (R,S,RS,SR) that can quickly select subsequences from multiple symbolic representations of time series data.
+     def __init__(self, strat = 'RS', features_per_rep = 500, selection_per_rep = 2000, nsax = 1, nsfa = 0, custom_config=None, random_state = None, sfa_norm = True):
+@@ -578,7 +580,7 @@ class MrSQMClassifier:
+         debug_logging("Fit training data.")        
+         train_x = self.transformer.fit_transform(X,y)
+         debug_logging("Fit logistic regression model.")
+-        self.clf = LogisticRegression(solver='newton-cg',multi_class = 'multinomial', class_weight='balanced', random_state=0).fit(train_x, y)        
++        self.clf = LogisticRegression(solver='newton-cg', class_weight='balanced', random_state=0).fit(train_x, y)        
+         # self.clf = RidgeClassifierCV(alphas = np.logspace(-3, 3, 10), normalize = True).fit(train_x, y)        
+         self.classes_ = self.clf.classes_ # shouldn't matter  
+         self.fitted = True
