From: "Hendrik Heil" <hendrik@stafftastic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.bertopic: init at 0.17.3
Date: Wed, 06 Aug 2025 09:55:36 +0000
Message-ID: <431406.patch.4bc179241c60@nixpkgs.nixlore.dev>
In-Reply-To: <431406@nixpkgs.nixlore.dev>
References: <431406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431406/commits/4bc179241c606a460045dc26c680bc538c2c7999
X-GitHub-Login: hendrikheil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bertopic/default.nix       | 116 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 118 insertions(+)
 create mode 100644 pkgs/development/python-modules/bertopic/default.nix

diff --git a/pkgs/development/python-modules/bertopic/default.nix b/pkgs/development/python-modules/bertopic/default.nix
new file mode 100644
index 000000000000..38721d0b5e92
--- /dev/null
+++ b/pkgs/development/python-modules/bertopic/default.nix
@@ -0,0 +1,116 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  hdbscan,
+  lib,
+  llvmlite,
+  numpy,
+  pandas,
+  plotly,
+  pytestCheckHook,
+  scikit-learn,
+  sentence-transformers,
+  setuptools,
+  tqdm,
+  umap-learn,
+  writableTmpDirAsHomeHook,
+
+  # extras: datamap
+  datamapplot,
+  matplotlib,
+
+  # extras: fastembed
+  fastembed,
+
+  # extras: gensim
+  gensim,
+
+  # extras: spacy
+  spacy,
+
+  # extras: vision
+  accelerate,
+  pillow,
+}:
+
+buildPythonPackage rec {
+  pname = "bertopic";
+  version = "0.17.3";
+  pyproject = true;
+
+  # pypi does not ship with all test files included
+  src = fetchFromGitHub {
+    owner = "MaartenGr";
+    repo = "BERTopic";
+    tag = "v${version}";
+    hash = "sha256-wtFOe/Y0liEH23PmefRR5aYHsWmvjGZR7rKXUseFpSw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    hdbscan
+    umap-learn
+    numpy
+    pandas
+    plotly
+    scikit-learn
+    sentence-transformers
+    tqdm
+    llvmlite
+  ];
+
+  optional-dependencies = {
+    datamap = [
+      datamapplot
+      matplotlib
+    ];
+    fastembed = [ fastembed ];
+    gensim = [ gensim ];
+    spacy = [ spacy ];
+    vision = [
+      accelerate
+      pillow
+    ];
+  };
+
+  pythonImportsCheck = [ "bertopic" ];
+
+  nativeCheckInputs = [
+    # numba caches some compiled functions in the home dir
+    # See https://github.com/numba/numba/issues/4032#issuecomment-488102702
+    writableTmpDirAsHomeHook
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # network access
+    "tests/test_bertopic.py"
+    "tests/test_plotting/test_approximate.py"
+    "tests/test_plotting/test_bar.py"
+    "tests/test_plotting/test_documents.py"
+    "tests/test_plotting/test_dynamic.py"
+    "tests/test_plotting/test_heatmap.py"
+    "tests/test_plotting/test_term_rank.py"
+    "tests/test_plotting/test_topics.py"
+    "tests/test_reduction/test_merge.py"
+    "tests/test_representation/test_get.py"
+    "tests/test_representation/test_labels.py"
+    "tests/test_representation/test_representations.py"
+    "tests/test_sub_models/test_dim_reduction.py"
+    "tests/test_sub_models/test_embeddings.py"
+    "tests/test_variations/test_class.py"
+    "tests/test_variations/test_dynamic.py"
+    "tests/test_variations/test_hierarchy.py"
+    "tests/test_vectorizers/test_ctfidf.py"
+    "tests/test_vectorizers/test_online_cv.py"
+  ];
+
+  meta = {
+    changelog = "https://github.com/MaartenGr/BERTopic/releases/tag/v${version}";
+    description = "Topic modeling with state-of-the-art transformer models";
+    homepage = "https://maartengr.github.io/BERTopic/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hendrikheil ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 88600e78308e..95feca7717b4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1811,6 +1811,8 @@ self: super: with self; {
 
   berkeleydb = callPackage ../development/python-modules/berkeleydb { };
 
+  bertopic = callPackage ../development/python-modules/bertopic { };
+
   bespon = callPackage ../development/python-modules/bespon { };
 
   betacode = callPackage ../development/python-modules/betacode { };
