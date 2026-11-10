From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich: 3.3.6 -> 3.4.0
Date: Tue, 10 Nov 2026 18:53:59 +0000
Message-ID: <586324.patch.0a38e3418c75@nixpkgs.nixlore.dev>
In-Reply-To: <586324@nixpkgs.nixlore.dev>
References: <586324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586324/commits/0a38e3418c751313678623ee5711d539c4807919
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/immich-app/immich/compare/v3.3.6...v3.4.0

Changelog: https://github.com/immich-app/immich/releases/tag/v3.4.0
---
 .../immich-machine-learning/immich-model.nix  |  6 +++---
 .../im/immich-machine-learning/package.nix    | 19 +++++++++++--------
 pkgs/by-name/im/immich/package.nix            |  6 +++---
 3 files changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/im/immich-machine-learning/immich-model.nix b/pkgs/by-name/im/immich-machine-learning/immich-model.nix
index 571c5f9e0b15..9cd2e6f0a14f 100644
--- a/pkgs/by-name/im/immich-machine-learning/immich-model.nix
+++ b/pkgs/by-name/im/immich-machine-learning/immich-model.nix
@@ -14,14 +14,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "immich-model";
-  version = "0-unstable-2026-10-06";
+  version = "0-unstable-2026-10-20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "immich-app";
     repo = "ml-models";
-    rev = "8bf3fd1b44b0c8608f52fb6e50ddff52826576d8";
-    hash = "sha256-HkgA6o3AM7evoMn86y+v/eGmQaPiE1nvnxWWgGIg4YQ=";
+    rev = "a1eeff2c2118d76067efecf4cc4630998eac519a";
+    hash = "sha256-q6J+QxyqQACkjoqEQk4YoKR0eP8vSzkihu5R+5oTXE0=";
   };
 
   pythonRelaxDeps = [
diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index 9b1e29fff117..922b092ae09e 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -6,6 +6,7 @@
   python3,
   nixosTests,
   stdenv,
+  yq,
 }:
 let
   python = python3.override {
@@ -22,12 +23,18 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     substituteInPlace immich_ml/sessions/ort.py \
       --replace-fail 'Path(ort.__file__).parent / "capi" / "libopenvino_c.so"' '"${lib.getLib openvino}/lib/libopenvino_c.so"' \
       --replace-fail '"libOpenCL.so.1"' '"${lib.getLib ocl-icd}/lib/libOpenCL.so.1"'
+
+    immich_model_rev=$(tomlq -r '.tool.uv.sources."immich-model".rev' pyproject.toml)
+    test $immich_model_rev = ${finalAttrs.passthru.immich-model.src.rev} \
+      || (echo "error: immich-model needs to updated to rev $immich_model_rev" && exit 1)
   '';
 
+  nativeBuildInputs = [
+    yq
+  ];
+
   pythonRelaxDeps = [
     "huggingface-hub"
-    "onnx"
-    "pillow"
   ];
 
   build-system = with python.pkgs; [
@@ -37,7 +44,6 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   dependencies =
     with python.pkgs;
     [
-      aiocache
       fastapi
       gunicorn
       huggingface-hub
@@ -46,6 +52,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
       opencv-python-headless
       orjson
       pillow
+      pillow-jxl-plugin
       pydantic
       pydantic-settings
       python-multipart
@@ -70,9 +77,6 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   postInstall = ''
-    mkdir -p $out/share/immich
-    cp immich_ml/log_conf.json $out/share/immich
-
     cp -r ann $out/${python.sitePackages}/
 
     makeWrapper ${lib.getExe python.pkgs.gunicorn} "''${!outputBin}"/bin/machine-learning \
@@ -85,8 +89,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
       --add-flags "immich_ml.main:app -k immich_ml.config.CustomUvicornWorker \
         -w \"\$MACHINE_LEARNING_WORKERS\" \
         -b \"\$IMMICH_HOST:\$IMMICH_PORT\" \
-        -t \"\$MACHINE_LEARNING_WORKER_TIMEOUT\"
-        --log-config-json $out/share/immich/log_conf.json"
+        -t \"\$MACHINE_LEARNING_WORKER_TIMEOUT\""
   '';
 
   passthru = {
diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 698f0dc28898..57777d64313a 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -112,7 +112,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "immich";
-  version = "3.3.6";
+  version = "3.4.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -121,14 +121,14 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "immich-app";
     repo = "immich";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SI2iucNKHU19db62KLYn8+JRf8DaqO7BDMapDv0cXwg=";
+    hash = "sha256-JnFhVuMekKDvmxE7X2gngAfmAOHiu6WyhjNSACpT3Vw=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-7xUH5b64QfrgWBe32WSFXXNTbjXx6Po6D6L5hbHTHE0=";
+    hash = "sha256-nFNLPAhC7wkgqHfXfXywASAAF7lIO6xxFp3cHYHCWZ8=";
   };
 
   postPatch = ''
