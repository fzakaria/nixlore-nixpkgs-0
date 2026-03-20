From: "Lars Jellema" <lars.jellema@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mlflow: package frontend
Date: Fri, 20 Mar 2026 13:54:18 +0000
Message-ID: <501641.patch.621c08992e02@nixpkgs.nixlore.dev>
In-Reply-To: <501641@nixpkgs.nixlore.dev>
References: <501641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501641/commits/621c08992e02432941fd339c608f1fa0203dace5
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mlflow/default.nix         | 297 ++++++++++--------
 .../python-modules/mlflow/missing-hashes.json |  12 +
 2 files changed, 182 insertions(+), 127 deletions(-)
 create mode 100644 pkgs/development/python-modules/mlflow/missing-hashes.json

diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index 413b7d058ce1..cc68c9bf60c8 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -3,6 +3,12 @@
   buildPythonPackage,
   fetchFromGitHub,
 
+  # frontend
+  enableFrontend ? true,
+  nodejs,
+  stdenvNoCC,
+  yarn-berry,
+
   # build-system
   setuptools,
 
@@ -74,10 +80,8 @@
   xgboost,
 }:
 
-buildPythonPackage rec {
-  pname = "mlflow";
+let
   version = "3.8.1";
-  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mlflow";
@@ -86,127 +90,166 @@ buildPythonPackage rec {
     hash = "sha256-QjRFQRShVjTnCN7/+LJ0iiB/h0+P4GJJV4RaviQdS2U=";
   };
 
-  pythonRelaxDeps = [
-    "cryptography"
-    "gunicorn"
-    "importlib-metadata"
-    "packaging"
-    "protobuf"
-    "pytz"
-    "pyarrow"
-  ];
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    alembic
-    cachetools
-    click
-    cloudpickle
-    cryptography
-    databricks-sdk
-    docker
-    fastapi
-    flask
-    flask-cors
-    gitpython
-    graphene
-    gunicorn
-    huey
-    importlib-metadata
-    jinja2
-    markdown
-    matplotlib
-    numpy
-    opentelemetry-api
-    opentelemetry-proto
-    opentelemetry-sdk
-    packaging
-    pandas
-    protobuf
-    pyarrow
-    pydantic
-    python-dotenv
-    pyyaml
-    requests
-    scikit-learn
-    scipy
-    shap
-    sqlalchemy
-    sqlparse
-    uvicorn
-  ];
-
-  pythonImportsCheck = [ "mlflow" ];
-
-  nativeCheckInputs = [
-    aiohttp
-    azure-core
-    azure-storage-blob
-    azure-storage-file
-    boto3
-    botocore
-    catboost
-    datasets
-    google-cloud-storage
-    httpx
-    jwt
-    keras
-    langchain
-    librosa
-    moto
-    opentelemetry-exporter-otlp
-    optuna
-    pydantic
-    pyspark
-    pytestCheckHook
-    pytorch-lightning
-    sentence-transformers
-    starlette
-    statsmodels
-    tensorflow
-    torch
-    transformers
-    uvicorn
-    xgboost
-  ];
-
-  disabledTestPaths = [
-    # Requires unpackaged `autogen`
-    "tests/autogen/test_autogen_autolog.py"
-
-    # Requires unpackaged `diviner`
-    "tests/diviner/test_diviner_model_export.py"
-
-    # Requires unpackaged `sktime`
-    "examples/sktime/test_sktime_model_export.py"
-
-    # Requires `fastai` which would cause a circular dependency
-    "tests/fastai/test_fastai_autolog.py"
-    "tests/fastai/test_fastai_model_export.py"
-
-    # Requires `spacy` which would cause a circular dependency
-    "tests/spacy/test_spacy_model_export.py"
-
-    # Requires `tensorflow.keras` which is not included in our outdated version of `tensorflow` (2.13.0)
-    "tests/gateway/providers/test_ai21labs.py"
-    "tests/tensorflow/test_keras_model_export.py"
-    "tests/tensorflow/test_keras_pyfunc_model_works_with_all_input_types.py"
-    "tests/tensorflow/test_mlflow_callback.py"
-  ];
-
-  # I (@GaetanLepage) gave up at enabling tests:
-  # - They require a lot of dependencies (some unpackaged);
-  # - Many errors occur at collection time;
-  # - Most (all ?) tests require internet access anyway.
-  doCheck = false;
-
-  meta = {
-    description = "Open source platform for the machine learning lifecycle";
-    mainProgram = "mlflow";
-    homepage = "https://github.com/mlflow/mlflow";
-    changelog = "https://github.com/mlflow/mlflow/blob/${src.tag}/CHANGELOG.md";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-  };
-}
+  frontend = stdenvNoCC.mkDerivation (finalAttrs: {
+    name = "mlflow-frontend";
+    src = "${src}/mlflow/server/js";
+
+    nativeBuildInputs = [
+      nodejs
+      yarn-berry
+      yarn-berry.yarnBerryConfigHook
+    ];
+
+    missingHashes = ./missing-hashes.json;
+    yarnOfflineCache = yarn-berry.fetchYarnBerryDeps {
+      inherit (finalAttrs) src missingHashes;
+      hash = "sha256-bW+JKk3JcC7RueYIgvzJU8pPR7+VtC8nwjgL7Y6FZjk=";
+    };
+
+    buildPhase = ''
+      yarn run build
+    '';
+
+    installPhase = ''
+      cp -r build $out
+    '';
+  });
+
+in
+buildPythonPackage (
+  {
+    pname = "mlflow";
+    inherit src version;
+    pyproject = true;
+
+    pythonRelaxDeps = [
+      "cryptography"
+      "gunicorn"
+      "importlib-metadata"
+      "packaging"
+      "protobuf"
+      "pytz"
+      "pyarrow"
+    ];
+
+    build-system = [ setuptools ];
+
+    dependencies = [
+      alembic
+      cachetools
+      click
+      cloudpickle
+      cryptography
+      databricks-sdk
+      docker
+      fastapi
+      flask
+      flask-cors
+      gitpython
+      graphene
+      gunicorn
+      huey
+      importlib-metadata
+      jinja2
+      markdown
+      matplotlib
+      numpy
+      opentelemetry-api
+      opentelemetry-proto
+      opentelemetry-sdk
+      packaging
+      pandas
+      protobuf
+      pyarrow
+      pydantic
+      python-dotenv
+      pyyaml
+      requests
+      scikit-learn
+      scipy
+      shap
+      sqlalchemy
+      sqlparse
+      uvicorn
+    ];
+
+    pythonImportsCheck = [ "mlflow" ];
+
+    nativeCheckInputs = [
+      aiohttp
+      azure-core
+      azure-storage-blob
+      azure-storage-file
+      boto3
+      botocore
+      catboost
+      datasets
+      google-cloud-storage
+      httpx
+      jwt
+      keras
+      langchain
+      librosa
+      moto
+      opentelemetry-exporter-otlp
+      optuna
+      pydantic
+      pyspark
+      pytestCheckHook
+      pytorch-lightning
+      sentence-transformers
+      starlette
+      statsmodels
+      tensorflow
+      torch
+      transformers
+      uvicorn
+      xgboost
+    ];
+
+    disabledTestPaths = [
+      # Requires unpackaged `autogen`
+      "tests/autogen/test_autogen_autolog.py"
+
+      # Requires unpackaged `diviner`
+      "tests/diviner/test_diviner_model_export.py"
+
+      # Requires unpackaged `sktime`
+      "examples/sktime/test_sktime_model_export.py"
+
+      # Requires `fastai` which would cause a circular dependency
+      "tests/fastai/test_fastai_autolog.py"
+      "tests/fastai/test_fastai_model_export.py"
+
+      # Requires `spacy` which would cause a circular dependency
+      "tests/spacy/test_spacy_model_export.py"
+
+      # Requires `tensorflow.keras` which is not included in our outdated version of `tensorflow` (2.13.0)
+      "tests/gateway/providers/test_ai21labs.py"
+      "tests/tensorflow/test_keras_model_export.py"
+      "tests/tensorflow/test_keras_pyfunc_model_works_with_all_input_types.py"
+      "tests/tensorflow/test_mlflow_callback.py"
+    ];
+
+    # I (@GaetanLepage) gave up at enabling tests:
+    # - They require a lot of dependencies (some unpackaged);
+    # - Many errors occur at collection time;
+    # - Most (all ?) tests require internet access anyway.
+    doCheck = false;
+
+    meta = {
+      description = "Open source platform for the machine learning lifecycle";
+      mainProgram = "mlflow";
+      homepage = "https://github.com/mlflow/mlflow";
+      changelog = "https://github.com/mlflow/mlflow/blob/${src.tag}/CHANGELOG.md";
+      license = lib.licenses.asl20;
+      maintainers = [ ];
+    };
+  }
+  // lib.optionalAttrs enableFrontend {
+    inherit frontend;
+    preBuild = ''
+      ln -s $frontend mlflow/server/js/build
+    '';
+  }
+)
diff --git a/pkgs/development/python-modules/mlflow/missing-hashes.json b/pkgs/development/python-modules/mlflow/missing-hashes.json
new file mode 100644
index 000000000000..859cbc0e8340
--- /dev/null
+++ b/pkgs/development/python-modules/mlflow/missing-hashes.json
@@ -0,0 +1,12 @@
+{
+  "@napi-rs/canvas-android-arm64@npm:0.1.73": "15b281b1d486561a5715a0b4ff7f2fce67984b3b6864f40645c49caa250724c1b82551c264f471be9fff4f83d38ef101222928533c3dc42a10d95b9b9ebb1a34",
+  "@napi-rs/canvas-darwin-arm64@npm:0.1.73": "c1e02452a1cbf35e092879806666cf56e964525a9ac1059905fc6a9c722cd97f4fb7fc2af5277a1e53eb635ce4f07c6bcaff143cc3182e2b3a31a7fdc46014ad",
+  "@napi-rs/canvas-darwin-x64@npm:0.1.73": "66cec85b1019b30822551bd2370508f346628e93149e2292d076fd46ca2500b224712466793c695ee35e8b87308c8cb41cbd6e3621fc3641b36425594ee181b8",
+  "@napi-rs/canvas-linux-arm-gnueabihf@npm:0.1.73": "60c24f4bf9e140e2d168ca6d90be9d56d2b90881380dd63254c00775c467640616de6ff1a7c7a870488913930f43544ebcb62caf7b7725cf87e3f7aa3020db61",
+  "@napi-rs/canvas-linux-arm64-gnu@npm:0.1.73": "aa1a8fed6ead4c2baf4f726f15888bdb2bff425778611f0b6ed737fef2e40f245e786d671a4b5cda137ee13f2b0081aca66fa89b297222915351119d4668a178",
+  "@napi-rs/canvas-linux-arm64-musl@npm:0.1.73": "5dd35a2e0040767ddf85708f4c7dfe19611fa7177afdcdc03293b87c764545e0b8139c75727b93cd6c44441ba789c58cd26f14f98db3c85676b7b6c2cc9d89fd",
+  "@napi-rs/canvas-linux-riscv64-gnu@npm:0.1.73": "927ddd2f5011cbf424d6223c7e66f84bb471e29937be3960efe2cffa44fef9cccae2efd2d255e50b63f06801fb92c72f10af5c85d6c91b6be3a8d7c5d0741b3a",
+  "@napi-rs/canvas-linux-x64-gnu@npm:0.1.73": "343b352371fc91edf4730084a652671f86cace707e86cd6e0d48803f32070534940fc92846845f253d6985ae5697e738ac69524436435c9bb216917889d71acd",
+  "@napi-rs/canvas-linux-x64-musl@npm:0.1.73": "6c5e48b2c53d1ca33f1e895abfd8f0d37f0bbec5858ce21e1cd0169e9183be3603b7cfcb51556341e81dc3dde629a4eb54daddfae6c006f9a7472a711ff9cb18",
+  "@napi-rs/canvas-win32-x64-msvc@npm:0.1.73": "bbea8048cd3e3c4e2a0e9553b47230519b530878ffa0032be019f458bd124552c5307599bab5d367f44ba09d50c11a458b565f915fdfb419b4cf1c83c8b561f5"
+}
