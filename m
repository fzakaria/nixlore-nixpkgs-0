From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] python3Packages.docling-serve: 1.10.0 -> 1.29.0
Date: Tue, 04 Aug 2026 09:36:33 +0000
Message-ID: <549079.patch.4297ba42da54@nixpkgs.nixlore.dev>
In-Reply-To: <549079@nixpkgs.nixlore.dev>
References: <549079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549079/commits/4297ba42da541409cc22ae17e911d4a79ad6109c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/docling-project/docling-serve/compare/v1.10.0...v1.29.0

Changelog: https://github.com/docling-project/docling-serve/blob/v1.29.0/CHANGELOG.md
---
 .../python-modules/docling-jobkit/default.nix |   2 +
 .../python-modules/docling-serve/default.nix  | 104 ++++++++++++------
 2 files changed, 72 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/python-modules/docling-jobkit/default.nix b/pkgs/development/python-modules/docling-jobkit/default.nix
index 20277e7b59b5..e6ddff51f826 100644
--- a/pkgs/development/python-modules/docling-jobkit/default.nix
+++ b/pkgs/development/python-modules/docling-jobkit/default.nix
@@ -136,6 +136,8 @@ buildPythonPackage (finalAttrs: {
     "test_options_validator"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Running a distributed job processing documents with Docling";
     homepage = "https://github.com/docling-project/docling-jobkit";
diff --git a/pkgs/development/python-modules/docling-serve/default.nix b/pkgs/development/python-modules/docling-serve/default.nix
index 199d12993e35..0048ace5cd1e 100644
--- a/pkgs/development/python-modules/docling-serve/default.nix
+++ b/pkgs/development/python-modules/docling-serve/default.nix
@@ -2,65 +2,88 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   hatchling,
-  setuptools-scm,
-  # python dependencies
-  docling,
+
+  # dependencies
+  docling-core,
   docling-jobkit,
   docling-mcp,
+  docling-slim,
   fastapi,
   httpx,
+  opentelemetry-api,
+  opentelemetry-exporter-otlp,
+  opentelemetry-exporter-prometheus,
+  opentelemetry-instrumentation-fastapi,
+  opentelemetry-sdk,
+  prometheus-client,
+  pydantic,
   pydantic-settings,
   python-multipart,
   scalar-fastapi,
+  typer,
   uvicorn,
   websockets,
+
+  # optional-dependencies
+  # ui:
+  gradio,
+  # tesserocr:
   tesserocr,
-  typer,
+  # easyocr:
+  easyocr,
+  # rapidocr:
   rapidocr,
   onnxruntime,
-  torch,
-  torchvision,
-  gradio,
-  nodejs,
-  which,
+  # flash-attn:
+  flash-attn,
+
+  # tests
+  versionCheckHook,
+
   withUI ? false,
   withTesserocr ? false,
   withRapidocr ? false,
   withCPU ? false,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "docling-serve";
-  version = "1.10.0";
+  version = "1.29.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling-serve";
-    tag = "v${version}";
-    hash = "sha256-g0ATehTRtrqgTjvMTs+yvFdFwXTZ8AWsO+Hljwlcbto=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sYpi7vgeUH2xw2Jq8Rgou8SsS8aq+TWgq29gqv/xNnU=";
   };
 
   build-system = [
     hatchling
-    setuptools-scm
   ];
 
   pythonRelaxDeps = [
-    "websockets"
-  ];
-
-  pythonRemoveDeps = [
-    "mlx-vlm" # not yet available on nixpkgs
+    "fastapi"
+    "opentelemetry-instrumentation-fastapi"
   ];
-
   dependencies = [
-    docling
+    docling-core
     docling-jobkit
     docling-mcp
+    docling-slim
     fastapi
     httpx
+    opentelemetry-api
+    opentelemetry-exporter-otlp
+    opentelemetry-exporter-prometheus
+    opentelemetry-instrumentation-fastapi
+    opentelemetry-sdk
+    prometheus-client
+    pydantic
     pydantic-settings
     python-multipart
     scalar-fastapi
@@ -68,27 +91,38 @@ buildPythonPackage rec {
     uvicorn
     websockets
   ]
-  ++ lib.optionals withUI optional-dependencies.ui
-  ++ lib.optionals withTesserocr optional-dependencies.tesserocr
-  ++ lib.optionals withRapidocr optional-dependencies.rapidocr
-  ++ lib.optionals withCPU optional-dependencies.cpu;
+  ++ docling-slim.optional-dependencies.standard
+  ++ docling-slim.optional-dependencies.service-client
+  ++ docling-slim.optional-dependencies.models-remote
+  ++ docling-slim.optional-dependencies.format-opendocument
+  ++ docling-jobkit.optional-dependencies.rq
+  ++ docling-jobkit.optional-dependencies.ray
+  ++ docling-jobkit.optional-dependencies.azure
+  ++ docling-jobkit.optional-dependencies.gcloudstorage
+  ++ docling-jobkit.optional-dependencies.gdrive
+  ++ fastapi.optional-dependencies.standard
+  ++ uvicorn.optional-dependencies.standard
+  ++ lib.optionals withUI finalAttrs.passthru.optional-dependencies.ui
+  ++ lib.optionals withTesserocr finalAttrs.passthru.optional-dependencies.tesserocr
+  ++ lib.optionals withRapidocr finalAttrs.passthru.optional-dependencies.rapidocr
+  ++ lib.optionals withCPU finalAttrs.passthru.optional-dependencies.cpu;
 
   optional-dependencies = {
     ui = [
       gradio
-      nodejs
-      which
     ];
     tesserocr = [
       tesserocr
     ];
+    easyocr = [
+      easyocr
+    ];
     rapidocr = [
       rapidocr
       onnxruntime
     ];
-    cpu = [
-      torch
-      torchvision
+    flash-attn = [
+      flash-attn
     ];
   };
 
@@ -96,15 +130,17 @@ buildPythonPackage rec {
     "docling_serve"
   ];
 
-  # Require network
-  doCheck = false;
+  # Python tests require network
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
 
   meta = {
-    changelog = "https://github.com/docling-project/docling-serve/blob/${src.tag}/CHANGELOG.md";
     description = "Running Docling as an API service";
     homepage = "https://github.com/docling-project/docling-serve";
+    changelog = "https://github.com/docling-project/docling-serve/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     mainProgram = "docling-serve";
     maintainers = [ ];
   };
-}
+})
