From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/31] python312Packages.langchain-openai: 0.3.28 -> 1.0.1
Date: Thu, 23 Oct 2025 21:30:10 +0000
Message-ID: <455030.patch.768ba4e12994@nixpkgs.nixlore.dev>
In-Reply-To: <455030@nixpkgs.nixlore.dev>
References: <455030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455030/commits/768ba4e129942a46df9ce5abc79e2fb1d9bfcb2f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langchain-openai/default.nix              | 26 +++++++------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
index 2e6bb2ab23fe..8d3d8fe6c6d7 100644
--- a/pkgs/development/python-modules/langchain-openai/default.nix
+++ b/pkgs/development/python-modules/langchain-openai/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  pdm-backend,
+  hatchling,
 
   # dependencies
   langchain-core,
@@ -13,6 +13,7 @@
 
   # tests
   freezegun,
+  langchain,
   langchain-tests,
   lark,
   pandas,
@@ -32,19 +33,19 @@
 
 buildPythonPackage rec {
   pname = "langchain-openai";
-  version = "0.3.28";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-openai==${version}";
-    hash = "sha256-HpAdCHxmfGJcqXArvtlYagNuEBGBjrbICIwh9nI0qMQ=";
+    hash = "sha256-lKZZw9kMV3oM7fNpVvofZJfOcyoUdqByWQmBV5MTFZo=";
   };
 
   sourceRoot = "${src.name}/libs/partners/openai";
 
-  build-system = [ pdm-backend ];
+  build-system = [ hatchling ];
 
   pythonRelaxDeps = [
     # Each component release requests the exact latest core.
@@ -60,6 +61,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     freezegun
+    langchain
     langchain-tests
     lark
     pandas
@@ -78,26 +80,16 @@ buildPythonPackage rec {
 
   disabledTests = [
     # These tests require network access
-    "test__convert_dict_to_message_tool_call"
     "test__get_encoding_model"
-    "test_azure_openai_api_key_is_secret_string"
-    "test_azure_openai_api_key_masked_when_passed_from_env"
-    "test_azure_openai_api_key_masked_when_passed_via_constructor"
-    "test_azure_openai_secrets"
-    "test_azure_openai_uses_actual_secret_value_from_secretstr"
-    "test_azure_serialized_secrets"
     "test_chat_openai_get_num_tokens"
     "test_embed_documents_with_custom_chunk_size"
     "test_get_num_tokens_from_messages"
     "test_get_token_ids"
     "test_init_o1"
-    "test_openai_get_num_tokens"
-  ];
 
-  disabledTestPaths = [
-    # TODO recheck on next update. Langchain has been working on Pydantic errors.
-    # ValidationError from pydantic
-    "tests/unit_tests/chat_models/test_responses_stream.py"
+    # TypeError: exceptions must be derived from Warning, not <class 'NoneType'>
+    # https://github.com/langchain-ai/langchain/issues/33705
+    "test_init_minimal_reasoning_effort"
   ];
 
   pythonImportsCheck = [ "langchain_openai" ];
