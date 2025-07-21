From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] python3Packages.langchain: disable tests that break under new -core
Date: Mon, 21 Jul 2025 17:49:33 +0000
Message-ID: <427212.patch.90c66e88c3aa@nixpkgs.nixlore.dev>
In-Reply-To: <427212@nixpkgs.nixlore.dev>
References: <427212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427212/commits/90c66e88c3aa228defa822d66ad6ac72de813fa7
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

langchain-core has gotten ahead of langchain, and deprecated code is
causing langchain's tests to break. Disabled with a note to fix on
update.
---
 .../development/python-modules/langchain/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 414d16e2e99e..ac73d2b7f764 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -128,6 +128,9 @@ buildPythonPackage rec {
     "test_serializable_mapping"
     "test_person"
     "test_aliases_hidden"
+    # AssertionError: (failed string match due to terminal control chars in output)
+    # https://github.com/langchain-ai/langchain/issues/32150
+    "test_filecallback"
   ];
 
   disabledTestPaths = [
@@ -143,6 +146,13 @@ buildPythonPackage rec {
     "tests/unit_tests/output_parsers/test_retry.py"
     # pydantic.errors.PydanticUserError: `LLMSummarizationCheckerChain` is not fully defined; you should define `BaseCache`, then call `LLMSummarizationCheckerChain.model_rebuild()`.
     "tests/unit_tests/chains/test_llm_summarization_checker.py"
+
+    # TODO Remove on next update
+    # NotImplemented Error / AssertionError re: _HashedDocument
+    # HashedDocument was removed as a public entry in langchain-core > 0.3.66
+    # and langchain is still using the old code. (Will be fixed on next update)
+    "tests/unit_tests/indexes/test_hashed_document.py"
+    "tests/unit_tests/indexes/test_indexing.py"
   ];
 
   pythonImportsCheck = [ "langchain" ];
@@ -151,6 +161,8 @@ buildPythonPackage rec {
     rev-prefix = "langchain==";
   };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Building applications with LLMs through composability";
     homepage = "https://github.com/langchain-ai/langchain";
