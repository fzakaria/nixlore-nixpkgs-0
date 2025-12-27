From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.outlines: 1.2.3 -> 1.2.9
Date: Sat, 27 Dec 2025 17:58:09 +0000
Message-ID: <474607.patch.1a748ec92a0f@nixpkgs.nixlore.dev>
In-Reply-To: <474607@nixpkgs.nixlore.dev>
References: <474607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474607/commits/1a748ec92a0f39fad3f6be0e842f8bcb48235b34
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/outlines-dev/outlines/compare/1.2.3...1.2.9

Changelog: https://github.com/dottxt-ai/outlines/releases/tag/1.2.9
---
 .../python-modules/outlines/default.nix       | 40 ++++++++++++++-----
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/outlines/default.nix b/pkgs/development/python-modules/outlines/default.nix
index dc5721df96f6..59c56755ce5c 100644
--- a/pkgs/development/python-modules/outlines/default.nix
+++ b/pkgs/development/python-modules/outlines/default.nix
@@ -8,13 +8,11 @@
   setuptools-scm,
 
   # dependencies
-  airportsdata,
   cloudpickle,
   datasets,
   diskcache,
   genson,
   interegular,
-  iso3166,
   jinja2,
   jsonschema,
   lark,
@@ -23,16 +21,17 @@
   outlines-core,
   pycountry,
   pydantic,
-  referencing,
-  requests,
   torch,
   transformers,
 
   # tests
+  airportsdata,
   anthropic,
   google-genai,
+  iso3166,
   jax,
   llama-cpp-python,
+  mistralai,
   ollama,
   openai,
   pytest-asyncio,
@@ -43,14 +42,14 @@
 
 buildPythonPackage rec {
   pname = "outlines";
-  version = "1.2.3";
+  version = "1.2.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "outlines-dev";
     repo = "outlines";
     tag = version;
-    hash = "sha256-t1YSkFC56De9HkdDJN9WIpKDdHxZRfGRbFOtAiJxKUI=";
+    hash = "sha256-QuS8IokiOPJeh59+W4FLoE9dvBCChf2li70+Ex3aIwg=";
   };
 
   build-system = [
@@ -59,13 +58,11 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    airportsdata
     cloudpickle
     datasets
     diskcache
     genson
     interegular
-    iso3166
     jinja2
     jsonschema
     lark
@@ -74,8 +71,6 @@ buildPythonPackage rec {
     outlines-core
     pycountry
     pydantic
-    referencing
-    requests
     torch
     transformers
   ];
@@ -83,10 +78,13 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "outlines" ];
 
   nativeCheckInputs = [
+    airportsdata
     anthropic
     google-genai
+    iso3166
     jax
     llama-cpp-python
+    mistralai
     ollama
     openai
     pytest-asyncio
@@ -171,6 +169,28 @@ buildPythonPackage rec {
     "test_openai_simple_vision"
     "test_openai_simple_vision_pydantic"
     "test_openai_streaming"
+
+    # RuntimeError: Mistral API error: [Errno -3] Temporary failure in name resolution
+    "test_mistral_async_call"
+    "test_mistral_async_call_model_name"
+    "test_mistral_async_chat"
+    "test_mistral_async_json_schema"
+    "test_mistral_async_multiple_samples"
+    "test_mistral_async_pydantic"
+    "test_mistral_async_pydantic_refusal"
+    "test_mistral_async_streaming"
+    "test_mistral_async_vision"
+    "test_mistral_async_vision_pydantic"
+    "test_mistral_call"
+    "test_mistral_call_model_name"
+    "test_mistral_chat"
+    "test_mistral_json_schema"
+    "test_mistral_multiple_samples"
+    "test_mistral_pydantic"
+    "test_mistral_pydantic_refusal"
+    "test_mistral_streaming"
+    "test_mistral_vision"
+    "test_mistral_vision_pydantic"
   ];
 
   disabledTestPaths = [
