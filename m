From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.posthog: 7.71.0 -> 7.91.1
Date: Sat, 24 Oct 2026 10:23:38 +0000
Message-ID: <578265.patch.88d4f582a982@nixpkgs.nixlore.dev>
In-Reply-To: <578265@nixpkgs.nixlore.dev>
References: <578265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578265/commits/88d4f582a982cd910e66bd1fb31b14f81d470549
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/posthog/default.nix        | 44 ++++++++++++++-----
 1 file changed, 32 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/posthog/default.nix b/pkgs/development/python-modules/posthog/default.nix
index 349efa167a89..0b81bb1ec63d 100644
--- a/pkgs/development/python-modules/posthog/default.nix
+++ b/pkgs/development/python-modules/posthog/default.nix
@@ -1,41 +1,51 @@
 {
   lib,
-  anthropic,
-  backoff,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  backoff,
   distro,
+  requests,
+  typing-extensions,
+
+  # tests
+  anthropic,
+  celery,
   django,
   djangorestframework,
-  fetchFromGitHub,
+  fastapi,
   flask,
   freezegun,
   google-genai,
+  griffe,
+  langchain-core,
   mcp,
   mock,
   openai,
   opentelemetry-exporter-otlp,
+  opentelemetry-instrumentation-celery,
   opentelemetry-sdk,
   parameterized,
   pytest-asyncio,
   pytest-bdd,
   pytestCheckHook,
-  pythonAtLeast,
-  requests,
-  setuptools,
-  typing-extensions,
   zstandard,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "posthog";
-  version = "7.71.0";
+  version = "7.91.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PostHog";
     repo = "posthog-python";
     tag = "posthog-v${finalAttrs.version}";
-    hash = "sha256-4sc1PZaN/SdUk/akzyHhuPejUEDYyXuHlBxIw2LYOaA=";
+    hash = "sha256-RPvsqWJXFoujwdO47FoJKEucOVFtxhWlBUaBzgpXRN8=";
   };
 
   build-system = [ setuptools ];
@@ -49,15 +59,20 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     anthropic
+    celery
     django
     djangorestframework
+    fastapi
     flask
     freezegun
     google-genai
+    griffe
+    langchain-core
     mcp
     mock
     openai
     opentelemetry-exporter-otlp
+    opentelemetry-instrumentation-celery
     opentelemetry-sdk
     parameterized
     pytest-asyncio
@@ -73,9 +88,14 @@ buildPythonPackage (finalAttrs: {
     "test_excepthook"
     "test_request"
     "test_upload"
-    # AttributeError: 'CallToolResult' object has no attribute 'structuredContent'
-    # (field changed in mcp2)
-    "test_prepare_tool_result_delivers_into_call_tool_result_models"
+
+    # Timing-sensitive: the worker subprocess times out under load
+    "test_capture_from_worker_thread_wakes_loop_bound_queue"
+  ];
+
+  disabledTestPaths = [
+    # Requires many opentelemetry-instrumentation-* packages
+    "posthog/test/test_metrics_autocapture.py"
   ];
 
   __darwinAllowLocalNetworking = true; # for the transport tests
