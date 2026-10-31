From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.posthog: 7.71.0 -> 7.81.1
Date: Sat, 31 Oct 2026 04:44:35 +0000
Message-ID: <581270.patch.8684f1e808c4@nixpkgs.nixlore.dev>
In-Reply-To: <581270@nixpkgs.nixlore.dev>
References: <581270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581270/commits/8684f1e808c469fb6545c7c308feeb4c8df80f9f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PostHog/posthog-python/compare/posthog-v7.71.0...posthog-v7.81.1

Changelog: https://github.com/PostHog/posthog-python/blob/posthog-v7.81.1/posthog/CHANGELOG.md
---
 .../python-modules/posthog/default.nix        | 31 ++++++++++++++++---
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/posthog/default.nix b/pkgs/development/python-modules/posthog/default.nix
index 482c609ad659..86032f64d96d 100644
--- a/pkgs/development/python-modules/posthog/default.nix
+++ b/pkgs/development/python-modules/posthog/default.nix
@@ -3,23 +3,33 @@
   anthropic,
   backoff,
   buildPythonPackage,
+  celery,
   distro,
   django,
   djangorestframework,
+  fastapi,
   fetchFromGitHub,
   flask,
   freezegun,
   google-genai,
+  langchain-core,
   mcp,
-  mock,
   openai,
   opentelemetry-exporter-otlp,
+  opentelemetry-instrumentation,
+  opentelemetry-instrumentation-aiohttp-client,
+  opentelemetry-instrumentation-celery,
+  opentelemetry-instrumentation-django,
+  opentelemetry-instrumentation-flask,
+  opentelemetry-instrumentation-httpx,
+  opentelemetry-instrumentation-requests,
+  opentelemetry-instrumentation-sqlite3,
+  opentelemetry-instrumentation-system-metrics,
   opentelemetry-sdk,
   parameterized,
   pytest-asyncio,
   pytest-bdd,
   pytestCheckHook,
-  pythonAtLeast,
   requests,
   setuptools,
   typing-extensions,
@@ -28,14 +38,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "posthog";
-  version = "7.71.0";
+  version = "7.81.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PostHog";
     repo = "posthog-python";
     tag = "posthog-v${finalAttrs.version}";
-    hash = "sha256-4sc1PZaN/SdUk/akzyHhuPejUEDYyXuHlBxIw2LYOaA=";
+    hash = "sha256-Qeo4ZJ1EfgFNJW6a0u8ulU8VmRWrTn+UQS544Cwy3OI=";
   };
 
   build-system = [ setuptools ];
@@ -49,15 +59,26 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     anthropic
+    celery
     django
     djangorestframework
+    fastapi
     flask
     freezegun
     google-genai
+    langchain-core
     mcp
-    mock
     openai
     opentelemetry-exporter-otlp
+    opentelemetry-instrumentation
+    opentelemetry-instrumentation-aiohttp-client
+    opentelemetry-instrumentation-celery
+    opentelemetry-instrumentation-django
+    opentelemetry-instrumentation-flask
+    opentelemetry-instrumentation-httpx
+    opentelemetry-instrumentation-requests
+    opentelemetry-instrumentation-sqlite3
+    opentelemetry-instrumentation-system-metrics
     opentelemetry-sdk
     parameterized
     pytest-asyncio
