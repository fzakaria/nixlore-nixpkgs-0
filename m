From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.dataprep-ml: drop
Date: Mon, 02 Nov 2026 23:06:02 +0000
Message-ID: <582452.patch.92f19ed1b249@nixpkgs.nixlore.dev>
In-Reply-To: <582452@nixpkgs.nixlore.dev>
References: <582452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582452/commits/92f19ed1b249b1a98af6393a26100cfd1f03d803
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dataprep-ml/default.nix    | 83 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 85 deletions(-)
 delete mode 100644 pkgs/development/python-modules/dataprep-ml/default.nix

diff --git a/pkgs/development/python-modules/dataprep-ml/default.nix b/pkgs/development/python-modules/dataprep-ml/default.nix
deleted file mode 100644
index 1fef0c21b590..000000000000
--- a/pkgs/development/python-modules/dataprep-ml/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  colorlog,
-  dataclasses-json,
-  fetchPypi,
-  nltk-data,
-  numpy,
-  pandas,
-  poetry-core,
-  pydantic,
-  pydateinfer,
-  python-dateutil,
-  scipy,
-  symlinkJoin,
-  type-infer,
-}:
-let
-  testNltkData = symlinkJoin {
-    name = "nltk-test-data";
-    paths = [
-      nltk-data.punkt
-      nltk-data.stopwords
-    ];
-  };
-in
-buildPythonPackage rec {
-  pname = "dataprep-ml";
-  version = "25.2.3.0";
-  pyproject = true;
-
-  # using PyPI as github repo does not contain tags or release branches
-  src = fetchPypi {
-    pname = "dataprep_ml";
-    inherit version;
-    hash = "sha256-pULqrPTxGtBLRsKCpSsP3a/QA0O5eXOP6BSI5TbCQWY=";
-  };
-
-  pythonRelaxDeps = [
-    "pydantic"
-    "numpy"
-  ];
-
-  nativeBuildInputs = [
-    poetry-core
-  ];
-
-  propagatedBuildInputs = [
-    colorlog
-    dataclasses-json
-    numpy
-    pandas
-    pydantic
-    pydateinfer
-    python-dateutil
-    scipy
-    type-infer
-  ];
-
-  # PyPI tarball has no tests
-  doCheck = false;
-
-  # Package import requires NLTK data to be downloaded
-  # It is the only way to set NLTK_DATA environment variable,
-  # so that it is available in pythonImportsCheck
-  env.NLTK_DATA = testNltkData;
-  pythonImportsCheck = [
-    "dataprep_ml"
-    "dataprep_ml.cleaners"
-    "dataprep_ml.helpers"
-    "dataprep_ml.imputers"
-    "dataprep_ml.insights"
-    "dataprep_ml.recommenders"
-    "dataprep_ml.splitters"
-  ];
-
-  meta = {
-    description = "Data utilities for Machine Learning pipelines";
-    homepage = "https://github.com/mindsdb/dataprep_ml";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3e438c845776..70d6b8cc3de4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -184,6 +184,7 @@ mapAliases {
   dask-yarn = throw "'dask-yarn' has been removed due to lack of upstream maintenance"; # added 2026-07-06
   databricks-cli = throw "'databricks-cli' has been removed from the Python package set. Use 'pkgs.databricks-cli' instead."; # Added 2026-09-04
   dataclasses-serialization = throw "'dataclasses-serialization' has been removed due to lack of upstream maintenance."; # added 2026-07-14
+  dataprep-ml = throw "'dataprep-ml' has been removed due to lack of upstream maintenance."; # added 2026-11-02
   datashape = throw "'datashape' has been removed as it was unmaintained upstream"; # Added 2026-03-22
   datatable = throw "'datatable' has been removed due to lack of upstream maintenance"; # added 2026-02-02
   datauri = warnAlias "'datauri' has been renamed to by 'python-datauri'" python-datauri; # Added 2026-07-28
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 496fc2593b25..1843bb3c5e4e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4152,8 +4152,6 @@ self: super: with self; {
 
   datapoint = callPackage ../development/python-modules/datapoint { };
 
-  dataprep-ml = callPackage ../development/python-modules/dataprep-ml { };
-
   dataproperty = callPackage ../development/python-modules/dataproperty { };
 
   datasalad = callPackage ../development/python-modules/datasalad { };
