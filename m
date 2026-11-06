From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.mistralai: 2.10.1 -> 3.6.0
Date: Fri, 06 Nov 2026 00:27:39 +0000
Message-ID: <583829.patch.67a3295cbeb1@nixpkgs.nixlore.dev>
In-Reply-To: <583829@nixpkgs.nixlore.dev>
References: <583829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583829/commits/67a3295cbeb11893665c8844c001c3fa4b441824
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mistralai/client-python/blob/main/RELEASES.md

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 681bbb99b7c616186473670d33e3e388de775644)
---
 pkgs/by-name/la/lasuite-docs/package.nix      | 25 ++++++++++++
 .../python-modules/mistralai/default.nix      | 38 ++++++++++---------
 2 files changed, 45 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
index 6584ead2daa5..07c43b581b99 100644
--- a/pkgs/by-name/la/lasuite-docs/package.nix
+++ b/pkgs/by-name/la/lasuite-docs/package.nix
@@ -40,6 +40,31 @@ let
 
     dontInstall = true;
   };
+
+  python3Packages' = python3Packages.overrideScope (
+    self: super: {
+      django-treebeard = super.django-treebeard.overridePythonAttrs (
+        finalAttrs: { src, ... }: {
+          version = "4.8.0";
+          src = src.override {
+            hash = "sha256-DrjI0HlrJhNqrYul3SO0xkkFwjWRn94OgvTA/Z3wv84=";
+          };
+        }
+      );
+      mcp = self.mcp_1;
+      # mistralai's MCP integration (unused here) requires mcp>=2
+      mistralai = super.mistralai.overridePythonAttrs (old: {
+        disabledTestPaths = old.disabledTestPaths or [ ] ++ [
+          "src/mistralai/extra/tests/test_connectors_gateway.py"
+          "src/mistralai/extra/tests/test_mcp_streamable_http.py"
+        ];
+      });
+    }
+  );
+in
+let
+  # Prevent using the wrong one.
+  python3Packages = python3Packages';
 in
 
 python3Packages.buildPythonApplication (finalAttrs: {
diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
index 7fc33720d0a2..79a777a4b700 100644
--- a/pkgs/development/python-modules/mistralai/default.nix
+++ b/pkgs/development/python-modules/mistralai/default.nix
@@ -1,14 +1,14 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchPypi,
 
   # build-system
   hatchling,
 
   # dependencies
   eval-type-backport,
-  httpx,
+  httpx2,
   jsonpath-python,
   opentelemetry-api,
   opentelemetry-semantic-conventions,
@@ -30,21 +30,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mistralai";
-  version = "2.4.4";
+  version = "3.6.0";
   pyproject = true;
   __structuredAttrs = true;
 
-  src = fetchFromGitHub {
-    owner = "mistralai";
-    repo = "client-python";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-e2G/bqU45hCfcPEhj4zf5X7EKjs/zWhxCkn9J0u4F7U=";
+  # Upstream stopped tagging releases on GitHub after v3.2.0
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-HNEw2gGXnY7Nw3Soi7eogFJLMYor40tuaQE8ozHenXA=";
   };
 
-  preBuild = ''
-    python scripts/prepare_readme.py
-  '';
-
   build-system = [
     hatchling
   ];
@@ -54,7 +49,7 @@ buildPythonPackage (finalAttrs: {
   ];
   dependencies = [
     eval-type-backport
-    httpx
+    httpx2
     jsonpath-python
     opentelemetry-api
     opentelemetry-semantic-conventions
@@ -69,6 +64,9 @@ buildPythonPackage (finalAttrs: {
       griffe
       mcp
     ];
+    mcp = [
+      mcp
+    ];
     gcp = [
       google-auth
       requests
@@ -78,21 +76,25 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "mistralai" ];
 
   nativeCheckInputs = [
-    opentelemetry-sdk
+    pytest-asyncio
     pytestCheckHook
   ]
   ++ finalAttrs.passthru.optional-dependencies.agents
   ++ finalAttrs.passthru.optional-dependencies.gcp;
 
-  disabledTests = [
-    # AssertionError: <Response [200 OK]> is not an instance of <class 'mistralai.extra.observability.otel.TracedResponse'>
-    "TestOtelTracing"
+  disabledTestPaths = [
+    # ImportError: cannot import name 'HTTPX2ClientInstrumentor' from 'opentelemetry.instrumentation.httpx'
+    # (requires opentelemetry-instrumentation-httpx>=0.65b0)
+    "src/mistralai/extra/tests/test_otel_tracing.py"
+
+    # ModuleNotFoundError: No module named 'livekit'
+    "src/mistralai/extra/tests/voice_agents/"
   ];
 
   meta = {
     description = "Python client library for Mistral AI platform";
     homepage = "https://github.com/mistralai/client-python";
-    changelog = "https://github.com/mistralai/client-python/blob/${finalAttrs.src.tag}/RELEASES.md";
+    changelog = "https://github.com/mistralai/client-python/blob/main/RELEASES.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       GaetanLepage
