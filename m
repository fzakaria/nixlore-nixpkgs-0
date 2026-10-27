From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.docling-serve: 1.29.0 -> 1.38.2
Date: Tue, 27 Oct 2026 01:06:34 +0000
Message-ID: <579475.patch.fff1256a27ab@nixpkgs.nixlore.dev>
In-Reply-To: <579475@nixpkgs.nixlore.dev>
References: <579475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579475/commits/fff1256a27ab57c053388df8272161bb1e0ccf49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/docling-serve/default.nix  | 42 ++++++++++++-------
 1 file changed, 26 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/docling-serve/default.nix b/pkgs/development/python-modules/docling-serve/default.nix
index bde5bc7cc9fe..d0847b84d712 100644
--- a/pkgs/development/python-modules/docling-serve/default.nix
+++ b/pkgs/development/python-modules/docling-serve/default.nix
@@ -2,9 +2,12 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchNpmDeps,
+  nodejs,
+  npmHooks,
 
   # build-system
-  hatchling,
+  setuptools,
 
   # dependencies
   docling-core,
@@ -28,8 +31,6 @@
   websockets,
 
   # optional-dependencies
-  # ui:
-  gradio,
   # tesserocr:
   tesserocr,
   # easyocr:
@@ -50,7 +51,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "docling-serve";
-  version = "1.29.0";
+  version = "1.38.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -58,17 +59,11 @@ buildPythonPackage (finalAttrs: {
     owner = "docling-project";
     repo = "docling-serve";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sYpi7vgeUH2xw2Jq8Rgou8SsS8aq+TWgq29gqv/xNnU=";
+    hash = "sha256-B71HuMIUQG+tSogW1pPlMtcBtZQ8kkWppKNdZDFwgEM=";
   };
 
-  pythonRelaxDeps = [
-    "fastapi"
-    "opentelemetry-instrumentation-fastapi"
-    "websockets"
-  ];
-
   build-system = [
-    hatchling
+    setuptools
   ];
 
   dependencies = [
@@ -103,14 +98,10 @@ buildPythonPackage (finalAttrs: {
   ++ docling-jobkit.optional-dependencies.gdrive
   ++ fastapi.optional-dependencies.standard
   ++ uvicorn.optional-dependencies.standard
-  ++ lib.optionals withUI finalAttrs.passthru.optional-dependencies.ui
   ++ lib.optionals withTesserocr finalAttrs.passthru.optional-dependencies.tesserocr
   ++ lib.optionals withRapidocr finalAttrs.passthru.optional-dependencies.rapidocr;
 
   optional-dependencies = {
-    ui = [
-      gradio
-    ];
     tesserocr = [
       tesserocr
     ];
@@ -126,6 +117,25 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
+  # Web UI bundle, served when DOCLING_SERVE_ENABLE_UI is set
+  nativeBuildInputs = lib.optionals withUI [
+    nodejs
+    npmHooks.npmConfigHook
+  ];
+  npmRoot = "ui";
+  npmDeps =
+    if withUI then
+      fetchNpmDeps {
+        name = "docling-serve-ui-${finalAttrs.version}-npm-deps";
+        src = "${finalAttrs.src}/ui";
+        hash = "sha256-lEKhwvkVMGuMVjk87/u19ridN/dQnFRh+I9G6s4eMBQ=";
+      }
+    else
+      null;
+  preBuild = lib.optionalString withUI ''
+    npm --prefix ui run build
+  '';
+
   pythonImportsCheck = [
     "docling_serve"
   ];
