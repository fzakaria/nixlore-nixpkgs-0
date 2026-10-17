From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.posthog: 7.62.0 -> 7.71.0
Date: Sat, 17 Oct 2026 21:50:38 +0000
Message-ID: <575415.patch.1dba0a952ca9@nixpkgs.nixlore.dev>
In-Reply-To: <575415@nixpkgs.nixlore.dev>
References: <575415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575415/commits/1dba0a952ca9131be7240013e16b72e8055f90b4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PostHog/posthog-python/compare/posthog-v7.62.0...posthog-v7.71.0

Changelog: https://github.com/PostHog/posthog-python/blob/posthog-v7.71.0/posthog/CHANGELOG.md
---
 .../python-modules/posthog/default.nix           | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/posthog/default.nix b/pkgs/development/python-modules/posthog/default.nix
index 800b382f6566..e9d28b593cbd 100644
--- a/pkgs/development/python-modules/posthog/default.nix
+++ b/pkgs/development/python-modules/posthog/default.nix
@@ -5,12 +5,13 @@
   buildPythonPackage,
   distro,
   django,
+  djangorestframework,
   fetchFromGitHub,
+  flask,
   freezegun,
   google-genai,
   mcp,
   mock,
-  monotonic,
   openai,
   opentelemetry-exporter-otlp,
   opentelemetry-sdk,
@@ -18,25 +19,23 @@
   pytest-asyncio,
   pytest-bdd,
   pytestCheckHook,
-  python-dateutil,
   pythonAtLeast,
   requests,
   setuptools,
-  six,
   typing-extensions,
   zstandard,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "posthog";
-  version = "7.62.0";
+  version = "7.71.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PostHog";
     repo = "posthog-python";
     tag = "posthog-v${finalAttrs.version}";
-    hash = "sha256-C7RrufEgplFZjCttg5eFNfCjhGUEWw5XQE4U9I8NPA8=";
+    hash = "sha256-4sc1PZaN/SdUk/akzyHhuPejUEDYyXuHlBxIw2LYOaA=";
   };
 
   build-system = [ setuptools ];
@@ -44,16 +43,15 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     backoff
     distro
-    monotonic
-    python-dateutil
     requests
-    six
     typing-extensions
   ];
 
   nativeCheckInputs = [
     anthropic
     django
+    djangorestframework
+    flask
     freezegun
     google-genai
     mcp
@@ -80,7 +78,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Module for interacting with PostHog";
     homepage = "https://github.com/PostHog/posthog-python";
-    changelog = "https://github.com/PostHog/posthog-python/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/PostHog/posthog-python/blob/${finalAttrs.src.tag}/posthog/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ happysalada ];
   };
