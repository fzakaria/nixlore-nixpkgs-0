From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-core: 0.14.19 -> 0.14.23
Date: Tue, 30 Jun 2026 08:13:39 +0000
Message-ID: <536934.patch.d11e5fc5b0ca@nixpkgs.nixlore.dev>
In-Reply-To: <536934@nixpkgs.nixlore.dev>
References: <536934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536934/commits/d11e5fc5b0ca2e6409683b032311e340210f325b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/run-llama/llama_index/blob/v0.14.23/CHANGELOG.md
---
 .../python-modules/llama-index-core/default.nix    | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-core/default.nix b/pkgs/development/python-modules/llama-index-core/default.nix
index 141c9b2fe5a9..ed4611027500 100644
--- a/pkgs/development/python-modules/llama-index-core/default.nix
+++ b/pkgs/development/python-modules/llama-index-core/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-core";
-  version = "0.14.19";
+  version = "0.14.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "run-llama";
     repo = "llama_index";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xcssJPBXq3bjSD13nsR6jRTmTWPVks8aKHZCZ3lSKY4=";
+    hash = "sha256-JH8J8lnW3QNMWUV5MD4zWoc9zaXfvGRxVXtI47sPg2o=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
@@ -112,29 +112,31 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # Tests require network access
     "tests/agent/"
+    "tests/base/llms/"
     "tests/callbacks/"
     "tests/chat_engine/"
     "tests/evaluation/"
     "tests/indices/"
     "tests/ingestion/"
+    "tests/llms/"
     "tests/memory/"
+    "tests/multi_modal_llms/"
     "tests/node_parser/"
     "tests/objects/"
     "tests/playground/"
     "tests/postprocessor/"
+    "tests/prompts/"
     "tests/query_engine/"
     "tests/question_gen/"
     "tests/response_synthesizers/"
     "tests/retrievers/"
+    "tests/schema/"
     "tests/selectors/"
+    "tests/test_prompt_helper_empty_input.py"
     "tests/test_utils.py"
     "tests/text_splitter/"
     "tests/token_predictor/"
     "tests/tools/"
-    "tests/schema/"
-    "tests/multi_modal_llms/"
-    "tests/prompts/"
-    "tests/base/llms/"
   ];
 
   disabledTests = [
