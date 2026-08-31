From: =?utf-8?q?J=C3=A9r=C3=A9my_Audiger?= <jeremy.audiger@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mistralai: fix test dependencies
Date: Mon, 31 Aug 2026 15:54:47 +0000
Message-ID: <558455.patch.44c51db4d326@nixpkgs.nixlore.dev>
In-Reply-To: <558455@nixpkgs.nixlore.dev>
References: <558455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558455/commits/44c51db4d326f9e2e76b4697bf074627a3e4da69
X-GitHub-Login: jaudiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jérémy Audiger <jeremy.audiger@icloud.com>
---
 .../python-modules/mistralai/default.nix      | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
index 9afe33e5ecbb..56e9cf455aa4 100644
--- a/pkgs/development/python-modules/mistralai/default.nix
+++ b/pkgs/development/python-modules/mistralai/default.nix
@@ -21,11 +21,14 @@
   griffe,
   mcp,
   google-auth,
+  msgpack,
   requests,
   websockets,
+  zstandard,
   opentelemetry-exporter-otlp-proto-http,
 
   # tests
+  opentelemetry-instrumentation-httpx,
   opentelemetry-sdk,
   pytest-asyncio,
   pytestCheckHook,
@@ -83,26 +86,31 @@ buildPythonPackage (finalAttrs: {
       opentelemetry-sdk
       opentelemetry-exporter-otlp-proto-http
     ];
+    workflow_payload_compression = [
+      msgpack
+      zstandard
+    ];
   };
 
   pythonImportsCheck = [ "mistralai" ];
 
   nativeCheckInputs = [
+    opentelemetry-instrumentation-httpx
     pytest-asyncio
     pytestCheckHook
   ]
   ++ finalAttrs.passthru.optional-dependencies.agents
   ++ finalAttrs.passthru.optional-dependencies.gcp
   ++ finalAttrs.passthru.optional-dependencies.realtime
-  ++ finalAttrs.passthru.optional-dependencies.telemetry;
+  ++ finalAttrs.passthru.optional-dependencies.telemetry
+  ++ finalAttrs.passthru.optional-dependencies.workflow_payload_compression;
 
   disabledTestPaths = [
-    # ModuleNotFoundError: No module named 'opentelemetry.instrumentation'
-    "src/mistralai/extra/tests/test_otel_tracing.py"
-    # ModuleNotFoundError: No module named 'msgpack'
-    "src/mistralai/extra/tests/test_workflow_encoding.py"
-    # '062f2cad7f1fee8c3e409b73d431e71b' not found in '00-e5d29cde482d5d796428c10d13e86060-468fe44f7efdb086-01'
-    "src/mistralai/extra/tests/test_traceparent_hook.py::TestTraceparentInjectionHook::test_propagates_sampled_active_span"
+    # Local test servers cannot bind in the Nix sandbox.
+    "src/mistralai/extra/tests/test_otel_tracing.py::TestOtelTracing::test_app_otel_does_not_enable_mistral_span_without_mistral_telemetry"
+    "src/mistralai/extra/tests/test_otel_tracing.py::TestOtelTracing::test_concurrent_async_httpx_auto_instrumented_spans_are_genai_children"
+    "src/mistralai/extra/tests/test_otel_tracing.py::TestOtelTracing::test_httpx_auto_instrumented_span_is_child_of_genai_span"
+    "src/mistralai/extra/tests/test_otel_tracing.py::TestPerInstanceTracerProvider::test_get_telemetry_tracer_dedicated_provider_captures_app_spans"
   ];
 
   meta = {
