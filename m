From: "Ninja3047" <1284324+Ninja3047@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlflow: 3.3.1 -> 3.6.0
Date: Tue, 25 Nov 2025 19:47:24 +0000
Message-ID: <465040.patch.eb4a178ffed4@nixpkgs.nixlore.dev>
In-Reply-To: <465040@nixpkgs.nixlore.dev>
References: <465040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465040/commits/eb4a178ffed463098f5acc819507253aebe45b9d
X-GitHub-Login: Ninja3047
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlflow-server/package.nix     | 24 +++--------
 .../python-modules/mlflow/default.nix         | 43 +++++++++++++++++--
 .../python-modules/mlflow/missing-hashes.json | 12 ++++++
 3 files changed, 57 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/python-modules/mlflow/missing-hashes.json

diff --git a/pkgs/by-name/ml/mlflow-server/package.nix b/pkgs/by-name/ml/mlflow-server/package.nix
index 8155f9b5c0c5..5b9c226c11af 100644
--- a/pkgs/by-name/ml/mlflow-server/package.nix
+++ b/pkgs/by-name/ml/mlflow-server/package.nix
@@ -1,16 +1,10 @@
-{ python3Packages, writers }:
+{ python3Packages, python3 }:
 
 let
   py = python3Packages;
-
-  gunicornScript = writers.writePython3 "gunicornMlflow" { } ''
-    import re
-    import sys
-    from gunicorn.app.wsgiapp import run
-    if __name__ == '__main__':
-        sys.argv[0] = re.sub(r'(-script\.pyw|\.exe)?$', ''', sys.argv[0])
-        sys.exit(run())
-  '';
+  mlflowPythonEnv = python3.withPackages (ps: [
+    ps.mlflow
+  ]);
 in
 py.toPythonApplication (
   py.mlflow.overridePythonAttrs (old: {
@@ -21,17 +15,9 @@ py.toPythonApplication (
     ];
 
     postPatch = (old.postPatch or "") + ''
-      cat mlflow/utils/process.py
-
       substituteInPlace mlflow/utils/process.py --replace-fail \
         "process = subprocess.Popen(" \
-        "cmd[0]='${gunicornScript}'; process = subprocess.Popen("
-    '';
-
-    postInstall = ''
-      gpath=$out/bin/gunicornMlflow
-      cp ${gunicornScript} $gpath
-      chmod 555 $gpath
+        "cmd[0]='${mlflowPythonEnv.interpreter}'; process = subprocess.Popen("
     '';
   })
 )
diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index 79cee0a8c20e..497260b2afcd 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -3,6 +3,10 @@
   buildPythonPackage,
   fetchFromGitHub,
 
+  # frontend deps
+  yarn-berry_4,
+  nodejs,
+
   # build-system
   setuptools,
 
@@ -16,20 +20,24 @@
   docker,
   fastapi,
   flask,
+  flask-cors,
   gitpython,
   graphene,
   gunicorn,
+  huey,
   importlib-metadata,
   jinja2,
   markdown,
   matplotlib,
   numpy,
   opentelemetry-api,
+  opentelemetry-proto,
   opentelemetry-sdk,
   packaging,
   pandas,
   protobuf,
   pyarrow,
+  python-dotenv,
   pyyaml,
   requests,
   scikit-learn,
@@ -69,17 +77,19 @@
   transformers,
   xgboost,
 }:
-
+let
+  yarn-berry = yarn-berry_4;
+in
 buildPythonPackage rec {
   pname = "mlflow";
-  version = "3.3.1";
+  version = "3.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mlflow";
     repo = "mlflow";
     tag = "v${version}";
-    hash = "sha256-5zObSnGx7+cCrqRfvcnprQN05NqVBCeWcAZEE1Jpeuo=";
+    hash = "sha256-+5r/ddXetFDleAru3d6Cl3t6HhrX1Juf0DoI4JawdMU=";
   };
 
   pythonRelaxDeps = [
@@ -104,21 +114,25 @@ buildPythonPackage rec {
     docker
     fastapi
     flask
+    flask-cors
     gitpython
     graphene
     gunicorn
+    huey
     importlib-metadata
     jinja2
     markdown
     matplotlib
     numpy
     opentelemetry-api
+    opentelemetry-proto
     opentelemetry-sdk
     packaging
     pandas
     protobuf
     pyarrow
     pydantic
+    python-dotenv
     pyyaml
     requests
     scikit-learn
@@ -131,6 +145,29 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "mlflow" ];
 
+  nativeBuildInputs = [
+    nodejs
+    yarn-berry.yarnBerryConfigHook
+    yarn-berry
+  ];
+
+  missingHashes = ./missing-hashes.json;
+
+  preConfigure = ''
+    pushd mlflow/server/js;
+  '';
+
+  offlineCache = yarn-berry.fetchYarnBerryDeps {
+    inherit src missingHashes;
+    sourceRoot = "${src.name}/mlflow/server/js";
+    hash = "sha256-pz30tdN4QrskYduA/OrPlcf+wJTOvW6hHWkQOraTVOA=";
+  };
+
+  preBuild = ''
+    yarn build
+    popd
+  '';
+
   nativeCheckInputs = [
     aiohttp
     azure-core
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
