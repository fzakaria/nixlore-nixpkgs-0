From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.mlflow: 3.11.1 -> 3.12.0
Date: Wed, 06 May 2026 11:12:11 +0000
Message-ID: <517275.patch.1f778585143e@nixpkgs.nixlore.dev>
In-Reply-To: <517275@nixpkgs.nixlore.dev>
References: <517275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517275/commits/1f778585143ea1c29d70408d3a19a8738e7ba9e9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mlflow/mlflow/compare/v3.11.1...v3.12.0

Changelog: https://github.com/mlflow/mlflow/blob/v3.12.0/CHANGELOG.md
---
 .../python-modules/mlflow/default.nix         | 73 ++++---------------
 1 file changed, 15 insertions(+), 58 deletions(-)

diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index 85d5b0a56be0..f935d7ab2903 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -9,39 +9,25 @@
   # dependencies
   aiohttp,
   alembic,
-  cachetools,
-  click,
-  cloudpickle,
   cryptography,
-  databricks-sdk,
   docker,
-  fastapi,
   flask,
   flask-cors,
-  gitpython,
   graphene,
   gunicorn,
   huey,
-  importlib-metadata,
-  jinja2,
-  markdown,
   matplotlib,
+  mlflow-skinny,
+  mlflow-tracing,
   numpy,
-  opentelemetry-api,
-  opentelemetry-proto,
-  opentelemetry-sdk,
-  packaging,
   pandas,
-  protobuf,
   pyarrow,
-  python-dotenv,
-  pyyaml,
-  requests,
   scikit-learn,
   scipy,
   skops,
   sqlalchemy,
   sqlparse,
+  starlette,
   uvicorn,
 
   # tests
@@ -61,13 +47,10 @@
   moto,
   opentelemetry-exporter-otlp,
   optuna,
-  pydantic,
   pyspark,
   pytestCheckHook,
   pytorch-lightning,
   sentence-transformers,
-  shap,
-  starlette,
   statsmodels,
   tensorflow,
   torch,
@@ -75,75 +58,50 @@
   xgboost,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mlflow";
-  version = "3.11.1";
+  version = "3.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mlflow";
     repo = "mlflow";
-    tag = "v${version}";
-    hash = "sha256-Oe6nBnnOz7MvGUNCcCGhHl6ZbyDfAhQ0LlfMBF4p6Hc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OxhM+KCem0sb9cwtyzrUD/MGfoiiCfgU47qipYRDaFk=";
   };
 
-  pythonRelaxDeps = [
-    "cryptography"
-    "gunicorn"
-    "importlib_metadata"
-    "packaging"
-    "protobuf"
-    "pytz"
-    "pyarrow"
-  ];
+  # ppyproject.release.toml is the one shipped in the Pypi package, so we use it too.
+  postPatch = ''
+    mv pyproject.release.toml pyproject.toml
+  '';
 
   build-system = [ setuptools ];
 
   dependencies = [
     aiohttp
     alembic
-    cachetools
-    click
-    cloudpickle
     cryptography
-    databricks-sdk
     docker
-    fastapi
     flask
     flask-cors
-    gitpython
     graphene
     gunicorn
     huey
-    importlib-metadata
-    jinja2
-    markdown
     matplotlib
+    mlflow-skinny
+    mlflow-tracing
     numpy
-    opentelemetry-api
-    opentelemetry-proto
-    opentelemetry-sdk
-    packaging
     pandas
-    protobuf
     pyarrow
-    pydantic
-    python-dotenv
-    pyyaml
-    requests
     scikit-learn
     scipy
-    shap
     skops
     sqlalchemy
-    sqlparse
-    uvicorn
   ];
 
   pythonImportsCheck = [ "mlflow" ];
 
   nativeCheckInputs = [
-    aiohttp
     azure-core
     azure-storage-blob
     azure-storage-file
@@ -165,7 +123,6 @@ buildPythonPackage rec {
     pytestCheckHook
     pytorch-lightning
     sentence-transformers
-    starlette
     statsmodels
     tensorflow
     torch
@@ -208,8 +165,8 @@ buildPythonPackage rec {
     description = "Open source platform for the machine learning lifecycle";
     mainProgram = "mlflow";
     homepage = "https://github.com/mlflow/mlflow";
-    changelog = "https://github.com/mlflow/mlflow/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/mlflow/mlflow/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
