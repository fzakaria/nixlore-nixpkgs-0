From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/31] python3Packages.langchain: 0.3.27 -> 1.0.2
Date: Thu, 23 Oct 2025 21:30:09 +0000
Message-ID: <455030.patch.2ad4864f83d5@nixpkgs.nixlore.dev>
In-Reply-To: <455030@nixpkgs.nixlore.dev>
References: <455030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455030/commits/2ad4864f83d59382530f05d77522ee268a26c3ba
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain/default.nix      | 58 +++++--------------
 1 file changed, 16 insertions(+), 42 deletions(-)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 30355d4f18cc..77e77ce0e5e7 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -5,16 +5,14 @@
   pythonOlder,
 
   # build-system
-  pdm-backend,
-
-  # buildInputs
-  bash,
+  hatchling,
 
   # dependencies
   aiohttp,
   async-timeout,
   langchain-core,
   langchain-text-splitters,
+  langgraph,
   langsmith,
   numpy,
   pydantic,
@@ -44,21 +42,19 @@
 
 buildPythonPackage rec {
   pname = "langchain";
-  version = "0.3.27";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain==${version}";
-    hash = "";
+    hash = "sha256-NQra/L7OfnVyFTbGkSDcG30r8W733eAs9abII53wy4g=";
   };
 
-  sourceRoot = "${src.name}/libs/langchain";
-
-  build-system = [ pdm-backend ];
+  sourceRoot = "${src.name}/libs/langchain_v1";
 
-  buildInputs = [ bash ];
+  build-system = [ hatchling ];
 
   pythonRelaxDeps = [
     # Each component release requests the exact latest core.
@@ -72,6 +68,7 @@ buildPythonPackage rec {
     aiohttp
     langchain-core
     langchain-text-splitters
+    langgraph
     langsmith
     numpy
     pydantic
@@ -111,41 +108,19 @@ buildPythonPackage rec {
     "tests/unit_tests"
   ];
 
+  # All pass with sandbox=false
   disabledTests = [
-    # These tests have database access
-    "test_table_info"
-    "test_sql_database_run"
-    # These tests have network access
-    "test_socket_disabled"
-    "test_openai_agent_with_streaming"
-    "test_openai_agent_tools_agent"
-    # This test may require a specific version of langchain-community
-    "test_compatible_vectorstore_documentation"
-    # AssertionErrors
-    "test_callback_handlers"
-    "test_generic_fake_chat_model"
-    # Test is outdated
-    "test_serializable_mapping"
-    "test_person"
-    "test_aliases_hidden"
-    # AssertionError: (failed string match due to terminal control chars in output)
-    # https://github.com/langchain-ai/langchain/issues/32150
-    "test_filecallback"
+    # Depends on shell's truncation style
+    "test_truncation_indicator_present"
+    # Depends on the sleep shell command
+    "test_timeout_returns_error"
+    # Can't see the shell session results when sandboxed
+    "test_startup_and_shutdown_commands"
   ];
 
   disabledTestPaths = [
-    # pydantic.errors.PydanticUserError: `ConversationSummaryMemory` is not fully defined; you should define `BaseCache`, then call `ConversationSummaryMemory.model_rebuild()`.
-    "tests/unit_tests/chains/test_conversation.py"
-    # pydantic.errors.PydanticUserError: `ConversationSummaryMemory` is not fully defined; you should define `BaseCache`, then call `ConversationSummaryMemory.model_rebuild()`.
-    "tests/unit_tests/chains/test_memory.py"
-    # pydantic.errors.PydanticUserError: `ConversationSummaryBufferMemory` is not fully defined; you should define `BaseCache`, then call `ConversationSummaryBufferMemory.model_rebuild()`.
-    "tests/unit_tests/chains/test_summary_buffer_memory.py"
-    "tests/unit_tests/output_parsers/test_fix.py"
-    "tests/unit_tests/chains/test_llm_checker.py"
-    # TypeError: Can't instantiate abstract class RunnableSerializable[RetryOutputParserRetryChainInput, str] without an implementation for abstract method 'invoke'
-    "tests/unit_tests/output_parsers/test_retry.py"
-    # pydantic.errors.PydanticUserError: `LLMSummarizationCheckerChain` is not fully defined; you should define `BaseCache`, then call `LLMSummarizationCheckerChain.model_rebuild()`.
-    "tests/unit_tests/chains/test_llm_summarization_checker.py"
+    # Their configuration tests don't place nicely with nixpkgs
+    "tests/unit_tests/test_pytest_config.py"
   ];
 
   pythonImportsCheck = [ "langchain" ];
@@ -168,6 +143,5 @@ buildPythonPackage rec {
       natsukium
       sarahec
     ];
-    mainProgram = "langchain-server";
   };
 }
