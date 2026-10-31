From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.mistralai: 2.10.1 -> 3.6.0
Date: Sat, 31 Oct 2026 11:34:07 +0000
Message-ID: <581376.patch.681bbb99b7c6@nixpkgs.nixlore.dev>
In-Reply-To: <581376@nixpkgs.nixlore.dev>
References: <581376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581376/commits/681bbb99b7c616186473670d33e3e388de775644
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mistralai/client-python/blob/main/RELEASES.md

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/la/lasuite-docs/package.nix      |  7 ++++
 .../python-modules/mistralai/default.nix      | 39 +++++++++----------
 2 files changed, 25 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
index c26b859eaa5f..bb35377b0080 100644
--- a/pkgs/by-name/la/lasuite-docs/package.nix
+++ b/pkgs/by-name/la/lasuite-docs/package.nix
@@ -52,6 +52,13 @@ let
         }
       );
       mcp = self.mcp_1;
+      # mistralai's MCP integration (unused here) requires mcp>=2
+      mistralai = super.mistralai.overridePythonAttrs (old: {
+        disabledTestPaths = old.disabledTestPaths or [ ] ++ [
+          "src/mistralai/extra/tests/test_connectors_gateway.py"
+          "src/mistralai/extra/tests/test_mcp_streamable_http.py"
+        ];
+      });
     }
   );
 in
diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
index 5203b261ebac..0e32469df6c2 100644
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
@@ -28,7 +28,6 @@
   opentelemetry-exporter-otlp-proto-http,
 
   # tests
-  opentelemetry-instrumentation-httpx,
   opentelemetry-sdk,
   pytest-asyncio,
   pytestCheckHook,
@@ -36,21 +35,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mistralai";
-  version = "2.10.1";
+  version = "3.6.0";
   pyproject = true;
   __structuredAttrs = true;
 
-  src = fetchFromGitHub {
-    owner = "mistralai";
-    repo = "client-python";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-T3B2fzhL63ttPWAJ3+/3B/+g1Qqk7bGKGY+ZnC/OChg=";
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
@@ -60,7 +54,7 @@ buildPythonPackage (finalAttrs: {
   ];
   dependencies = [
     eval-type-backport
-    httpx
+    httpx2
     jsonpath-python
     opentelemetry-api
     opentelemetry-semantic-conventions
@@ -75,6 +69,9 @@ buildPythonPackage (finalAttrs: {
       griffe
       mcp
     ];
+    mcp = [
+      mcp
+    ];
     gcp = [
       google-auth
       requests
@@ -95,7 +92,6 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "mistralai" ];
 
   nativeCheckInputs = [
-    opentelemetry-instrumentation-httpx
     pytest-asyncio
     pytestCheckHook
   ]
@@ -106,17 +102,18 @@ buildPythonPackage (finalAttrs: {
   ++ finalAttrs.passthru.optional-dependencies.workflow_payload_compression;
 
   disabledTestPaths = [
-    # Local test servers cannot bind in the Nix sandbox.
-    "src/mistralai/extra/tests/test_otel_tracing.py::TestOtelTracing::test_app_otel_does_not_enable_mistral_span_without_mistral_telemetry"
-    "src/mistralai/extra/tests/test_otel_tracing.py::TestOtelTracing::test_concurrent_async_httpx_auto_instrumented_spans_are_genai_children"
-    "src/mistralai/extra/tests/test_otel_tracing.py::TestOtelTracing::test_httpx_auto_instrumented_span_is_child_of_genai_span"
-    "src/mistralai/extra/tests/test_otel_tracing.py::TestPerInstanceTracerProvider::test_get_telemetry_tracer_dedicated_provider_captures_app_spans"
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
