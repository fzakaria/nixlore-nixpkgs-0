From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.reflex: 0.9.7 -> 0.9.12
Date: Fri, 02 Oct 2026 17:30:03 +0000
Message-ID: <569521.patch.181388129f5a@nixpkgs.nixlore.dev>
In-Reply-To: <569521@nixpkgs.nixlore.dev>
References: <569521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569521/commits/181388129f5a46b9dd1e5f5bcfe51f841883c6a3
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/reflex-dev/reflex/releases/tag/v0.9.12
---
 .../python-modules/reflex/default.nix         | 106 ++++++++++++++----
 .../python-modules/ruff-format/default.nix    |   7 --
 2 files changed, 84 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index da6a60cc0aa8..9c90ce1a0f8d 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -24,11 +24,17 @@
   wrapt,
 
   # sub package dependencies
-  pydantic,
+  aiohttp,
   griffelib,
   mistletoe,
+  opentelemetry-api,
+  opentelemetry-instrumentation,
+  opentelemetry-instrumentation-asgi,
   pyyaml,
+  tomli,
+  towncrier,
   typing-inspection,
+  tzdata,
   email-validator,
   ruff-format,
 
@@ -36,6 +42,8 @@
   attrs,
   typer,
   numpy,
+  openai,
+  opentelemetry-sdk,
   pandas,
   pillow,
   playwright,
@@ -50,6 +58,7 @@
   gitMinimal,
   versionCheckHook,
   writableTmpDirAsHomeHook,
+  nodejs-slim,
 }:
 
 let
@@ -75,6 +84,12 @@ let
       pyproject = true;
       sourceRoot = workspace.sourceRoot or "${src.name}/packages/${pname}";
 
+      postPatch = lib.optionalString (pname == "reflex-release") ''
+        substituteInPlace pyproject.toml \
+          --replace-fail '"hatchling == 1.31.0"' '"hatchling"' \
+          --replace-fail '"uv-dynamic-versioning == 0.14.0"' '"uv-dynamic-versioning"'
+      '';
+
       build-system = [
         hatchling
         uv-dynamic-versioning
@@ -101,14 +116,14 @@ in
 
 buildPythonPackage (finalAttrs: {
   pname = "reflex";
-  version = "0.9.7";
+  version = "0.9.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "reflex-dev";
     repo = "reflex";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r7lajRhNXe+cquCT6zzP/0lnnTZ6xN2BFaediUFCafQ=";
+    hash = "sha256-rGwDSaYtkMZH+pxTT8Tee0OqMxAUlJ5Zii7OddeB2J4=";
   };
 
   build-system = [
@@ -131,7 +146,7 @@ buildPythonPackage (finalAttrs: {
         '"redis >=6.4,<8.0"' \
         '"redis >=6.4,<9.0"' \
       --replace-fail \
-        '"wrapt >=1.17.0,<2.2"' \
+        '"wrapt >=1.17.0,<2.4"' \
         '"wrapt >=1.17.0"'
   '';
 
@@ -148,6 +163,7 @@ buildPythonPackage (finalAttrs: {
       requests
       granian
       httpx
+      openai
       packaging
       psutil
       python-multipart
@@ -176,23 +192,33 @@ buildPythonPackage (finalAttrs: {
     ]
     ++ granian.optional-dependencies.reload;
 
-  nativeCheckInputs = [
-    attrs
-    typer
-    numpy
-    pandas
-    pillow
-    playwright
-    pytest-asyncio
-    pytest-mock
-    pytestCheckHook
-    python-dotenv
-    starlette-admin
-    uvicorn
-    versionCheckHook
-    gitMinimal
-    writableTmpDirAsHomeHook
-  ];
+  nativeCheckInputs =
+    let
+      inherit (finalAttrs.passthru) subPkgs;
+    in
+    [
+      attrs
+      typer
+      nodejs-slim
+      numpy
+      pandas
+      pillow
+      playwright
+      opentelemetry-sdk
+      pytest-asyncio
+      pytest-mock
+      pytestCheckHook
+      python-dotenv
+      pyyaml
+      starlette-admin
+      uvicorn
+      versionCheckHook
+      gitMinimal
+      writableTmpDirAsHomeHook
+      subPkgs.reflex-build-sdk
+      subPkgs.reflex-otel
+      subPkgs.reflex-release
+    ];
   versionCheckProgramArg = "--version";
 
   disabledTests = [
@@ -220,6 +246,7 @@ buildPythonPackage (finalAttrs: {
     # circular imports (reflex-docgen)
     "test_compiling_docs_does_not_evaluate_upload"
     "test_enterprise_parent_breadcrumb_uses_overview_route"
+    "test_page_names_the_module_the_class_is_defined_in"
   ];
 
   disabledTestPaths = [
@@ -228,22 +255,37 @@ buildPythonPackage (finalAttrs: {
 
     # unable to import agent_files (should be in docs/app/agent_files/)
     "docs/app/tests/test_agent_files.py"
+    "docs/app/tests/test_rendered_markdown.py"
 
     # circular imports (reflex-docgen)
     "tests/units/docgen/test_class_and_component.py"
     "tests/units/docgen/test_markdown.py"
     "tests/units/docgen/test_reflex_transformer.py"
+    "docs/app/tests/test_api_reference_layout.py"
     "docs/app/tests/test_breadcrumbs.py"
     "docs/app/tests/test_changelogs.py"
     "docs/app/tests/test_doc_description.py"
     "docs/app/tests/test_doc_links.py"
     "docs/app/tests/test_docgen_double_eval.py"
+    "docs/app/tests/test_docpage_pager.py"
+    "docs/app/tests/test_docs_landing_links.py"
+    "docs/app/tests/test_docs_navbar.py"
+    "docs/app/tests/test_frontmatter_meta.py"
+    "docs/app/tests/test_overview_pages.py"
+    "docs/app/tests/test_redirects.py"
+    "docs/app/tests/test_sidebar.py"
+    "docs/app/tests/test_site_quality.py"
 
     # circular imports (reflex-integrations-docs)
     "docs/app/tests/test_integrations.py"
 
+    # circular imports (reflex-components-internal)
+    "tests/units/reflex_components_internal/"
+
     # circular imports (reflex-site-shared)
+    "docs/app/tests/test_config.py"
     "docs/app/tests/test_routes.py"
+    "tests/units/reflex_site_shared/"
   ];
 
   __darwinAllowLocalNetworking = true;
@@ -301,10 +343,14 @@ buildPythonPackage (finalAttrs: {
         reflex-base.dependencies = [
           packaging
           platformdirs
-          pydantic
           rich
           typing-extensions
         ];
+        reflex-build-sdk.dependencies = [
+          aiohttp
+          httpx
+          platformdirs
+        ];
         reflex-components-code.dependencies = [
           subPkgs.reflex-base
           subPkgs.reflex-components-core
@@ -391,6 +437,9 @@ buildPythonPackage (finalAttrs: {
         ];
         reflex-components-recharts.dependencies = [
           subPkgs.reflex-base
+          subPkgs.reflex-components-core
+          subPkgs.reflex-components-lucide
+          subPkgs.reflex-components-sonner
           ruff
         ];
         reflex-components-sonner.dependencies = [
@@ -412,6 +461,18 @@ buildPythonPackage (finalAttrs: {
           platformdirs
           rich
         ];
+        reflex-otel.dependencies = [
+          opentelemetry-api
+          opentelemetry-instrumentation
+          opentelemetry-instrumentation-asgi
+          subPkgs.reflex-base
+        ];
+        reflex-release.dependencies = [
+          packaging
+          tomli
+          towncrier
+          tzdata
+        ];
         reflex-site-shared.dependencies = [
           email-validator
           httpx
@@ -431,6 +492,7 @@ buildPythonPackage (finalAttrs: {
           subPkgs.reflex-components-react-player
           subPkgs.reflex-components-recharts
           subPkgs.reflex-components-sonner
+          subPkgs.reflex-docgen
           subPkgs.reflex-hosting-cli
           subPkgs.reflex-integrations-docs
           ruff
diff --git a/pkgs/development/python-modules/ruff-format/default.nix b/pkgs/development/python-modules/ruff-format/default.nix
index dcb0fbb7b395..91e803cd8f23 100644
--- a/pkgs/development/python-modules/ruff-format/default.nix
+++ b/pkgs/development/python-modules/ruff-format/default.nix
@@ -19,13 +19,6 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-nhcp3FsV0S9MRnoCt5zYrZYoDg6R9ELYTdicLITVmUA=";
   };
 
-  postPatch = ''
-    substituteInPlace Cargo.toml \
-      --replace-fail \
-        'version = "0.5.2"' \
-        'version = "0.5.3"'
-  '';
-
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
     hash = "sha256-UBEH7Wmuf46xS8oGEpdqh9Yq7jcwbZheE96D7rLMoe0=";
