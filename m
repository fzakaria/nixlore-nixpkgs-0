From: "dotlambda" <github@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "[Backport release-25.11] python3Packages.langchain*: security fix and updates; python3Packages.{uuid-utils,pymongo-search-utils}: init"
Date: Sat, 03 Jan 2026 07:14:42 +0000
Message-ID: <476521.patch.a1f553724ace@nixpkgs.nixlore.dev>
In-Reply-To: <476521@nixpkgs.nixlore.dev>
References: <476521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476521/commits/a1f553724acee583e11cb02c39fdf7c890d15176
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/anthropic/default.nix      |  4 +-
 .../python-modules/google-genai/default.nix   |  4 +-
 .../python-modules/groq/default.nix           |  4 +-
 .../langchain-anthropic/default.nix           | 21 ++++---
 .../python-modules/langchain-aws/default.nix  | 13 ++---
 .../langchain-classic/default.nix             | 18 ++----
 .../python-modules/langchain-core/default.nix |  6 +-
 .../langchain-fireworks/default.nix           |  9 +--
 .../langchain-google-genai/default.nix        | 20 +++----
 .../python-modules/langchain-groq/default.nix | 12 +---
 .../langchain-huggingface/default.nix         |  9 +--
 .../langchain-mistralai/default.nix           |  6 +-
 .../langchain-openai/default.nix              | 11 +---
 .../langchain-tests/default.nix               |  4 +-
 .../langchain-text-splitters/default.nix      |  4 +-
 .../python-modules/langchain-xai/default.nix  | 15 ++---
 .../python-modules/langchain/default.nix      |  8 +--
 .../python-modules/langgraph-sdk/default.nix  |  4 +-
 .../python-modules/langgraph/default.nix      |  4 +-
 .../pymongo-search-utils/default.nix          | 43 --------------
 .../python-modules/uuid-utils/default.nix     | 57 -------------------
 pkgs/top-level/python-packages.nix            |  4 --
 22 files changed, 61 insertions(+), 219 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pymongo-search-utils/default.nix
 delete mode 100644 pkgs/development/python-modules/uuid-utils/default.nix

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index 6c1ed7d2b848..696115fc61b9 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage rec {
   pname = "anthropic";
-  version = "0.75.0";
+  version = "0.71.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "anthropic-sdk-python";
     tag = "v${version}";
-    hash = "sha256-wwaH9/o7qr8eXKvmKpj+/ubOdDydcXId/qiA6dXpd2I=";
+    hash = "sha256-n8hu2RFuZN0ojHhhU4qPQaT2DUvqSglFhBo2ORln/mc=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/google-genai/default.nix b/pkgs/development/python-modules/google-genai/default.nix
index 92ce14652cea..39a9ee131d4a 100644
--- a/pkgs/development/python-modules/google-genai/default.nix
+++ b/pkgs/development/python-modules/google-genai/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "google-genai";
-  version = "1.54.0";
+  version = "1.38.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "python-genai";
     tag = "v${version}";
-    hash = "sha256-yN45JvchpG8RJ7p2I5/MQ0gUg7GQDjugP0wrYWWr3ps=";
+    hash = "sha256-gJaLEpNKHl6n1MvQDIUW7ynsHYH2eEPGsYso5jSysNg=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/groq/default.nix b/pkgs/development/python-modules/groq/default.nix
index 5a677192407d..41e47b4a43e2 100644
--- a/pkgs/development/python-modules/groq/default.nix
+++ b/pkgs/development/python-modules/groq/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "groq";
-  version = "1.0.0";
+  version = "0.34.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "groq";
     repo = "groq-python";
     tag = "v${version}";
-    hash = "sha256-M/W06O2xBvn7iU+62AwvyM7W54arxXViPOK4Jj4uje0=";
+    hash = "sha256-PXkql+YE0sXkJrgooGUnIsEnIRvqZ8RZGUx5nRJY6Qw=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/langchain-anthropic/default.nix b/pkgs/development/python-modules/langchain-anthropic/default.nix
index ad359bd41e8a..7c78e8547902 100644
--- a/pkgs/development/python-modules/langchain-anthropic/default.nix
+++ b/pkgs/development/python-modules/langchain-anthropic/default.nix
@@ -12,7 +12,6 @@
   pydantic,
 
   # tests
-  blockbuster,
   langchain,
   langchain-tests,
   pytest-asyncio,
@@ -24,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-anthropic";
-  version = "1.3.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-anthropic==${version}";
-    hash = "sha256-/CqnpeQXYdafkly8shen72dIZU3I9o/2TwM903Nw9DA=";
+    hash = "sha256-3kW5w98t5F199k14MoCY2dZGrC/HdBzKuRpM37EY3LQ=";
   };
 
   sourceRoot = "${src.name}/libs/partners/anthropic";
@@ -44,21 +43,21 @@ buildPythonPackage rec {
     pydantic
   ];
 
+  pythonRelaxDeps = [
+    # Each component release requests the exact latest core.
+    # That prevents us from updating individual components.
+    "langchain-core"
+  ];
+
   nativeCheckInputs = [
-    blockbuster
     langchain
     langchain-tests
     pytest-asyncio
     pytestCheckHook
   ];
 
-  enabledTestPaths = [
-    "tests/unit_tests"
-  ];
-
-  disabledTests = [
-    # Fails when langchain-core gets ahead of this
-    "test_serdes"
+  disabledTestPaths = [
+    "tests/integration_tests"
   ];
 
   pythonImportsCheck = [ "langchain_anthropic" ];
diff --git a/pkgs/development/python-modules/langchain-aws/default.nix b/pkgs/development/python-modules/langchain-aws/default.nix
index 993321ef59fc..5b29a60e1384 100644
--- a/pkgs/development/python-modules/langchain-aws/default.nix
+++ b/pkgs/development/python-modules/langchain-aws/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  hatchling,
+  pdm-backend,
 
   # dependencies
   boto3,
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-aws";
-  version = "1.1.1";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-aws";
     tag = "langchain-aws==${version}";
-    hash = "sha256-tFyVK7IjPy33Az16DhWO6wSL5hBAdyd+urhSvdb18Ww=";
+    hash = "sha256-Y4r9a7EiyOACcU41+1Lo89jguu1QmijWsNeoNqKF3cY=";
   };
 
   postPatch = ''
@@ -41,7 +41,7 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/libs/aws";
 
-  build-system = [ hatchling ];
+  build-system = [ pdm-backend ];
 
   dependencies = [
     boto3
@@ -67,11 +67,6 @@ buildPythonPackage rec {
 
   enabledTestPaths = [ "tests/unit_tests" ];
 
-  disabledTests = [
-    # Fails when langchain-core gets ahead of this package
-    "test_serdes"
-  ];
-
   pythonImportsCheck = [ "langchain_aws" ];
 
   passthru = {
diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
index 55b1d910d58f..18bf037bebc9 100644
--- a/pkgs/development/python-modules/langchain-classic/default.nix
+++ b/pkgs/development/python-modules/langchain-classic/default.nix
@@ -35,21 +35,19 @@
   responses,
   syrupy,
   toml,
-
-  # update
-  gitUpdater,
 }:
 
 buildPythonPackage rec {
   pname = "langchain-classic";
-  version = "1.0.1";
+  version = "1.0.0-unstable-2025-11-11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
-    tag = "langchain-classic==${version}";
-    hash = "sha256-4DlKOxt5OoPm38szMEJpw6gDl247eRsx4LZpofUKpUk=";
+    # no tagged releases avaialble
+    rev = "3dfea96ec1d2dac4e506d287860ee943c183c9f1";
+    hash = "sha256-U3UllSSa4tFz+nXAP6aNoYceU/xCPbwKSP2F2et+qgQ=";
   };
 
   sourceRoot = "${src.name}/libs/langchain";
@@ -105,14 +103,6 @@ buildPythonPackage rec {
     "test_socket_disabled"
   ];
 
-  # Bulk updater selects wrong tag
-  passthru = {
-    skipBulkUpdate = true;
-    updateScript = gitUpdater {
-      rev-prefix = "langchain-classic==";
-    };
-  };
-
   pythonImportsCheck = [ "langchain_classic" ];
 
   meta = {
diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
index 816bffad7642..c7584512fb76 100644
--- a/pkgs/development/python-modules/langchain-core/default.nix
+++ b/pkgs/development/python-modules/langchain-core/default.nix
@@ -15,7 +15,6 @@
   pyyaml,
   tenacity,
   typing-extensions,
-  uuid-utils,
 
   # tests
   blockbuster,
@@ -37,14 +36,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-core";
-  version = "1.2.5";
+  version = "1.0.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-core==${version}";
-    hash = "sha256-gHIJO5O9AxtROdDuo2UhdkW6p3+4dOJaO6iKelA26gE=";
+    hash = "sha256-esMMA9z8z9Q909buPGZP1jujEWzdXT+Mxlwvjz0XqKk=";
   };
 
   sourceRoot = "${src.name}/libs/core";
@@ -59,7 +58,6 @@ buildPythonPackage rec {
     pyyaml
     tenacity
     typing-extensions
-    uuid-utils
   ];
 
   pythonImportsCheck = [ "langchain_core" ];
diff --git a/pkgs/development/python-modules/langchain-fireworks/default.nix b/pkgs/development/python-modules/langchain-fireworks/default.nix
index 44324e662aef..e30ec4de5018 100644
--- a/pkgs/development/python-modules/langchain-fireworks/default.nix
+++ b/pkgs/development/python-modules/langchain-fireworks/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-fireworks";
-  version = "1.1.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-fireworks==${version}";
-    hash = "sha256-gLc3pPxQZTm6PU5r1o7mxlnRI8tCeg/w9jkbbfUCSec=";
+    hash = "sha256-JULxbSSSerM7HifVBRxkv5YgpP5jFdm3XzHIJbM8T1Y=";
   };
 
   sourceRoot = "${src.name}/libs/partners/fireworks";
@@ -60,11 +60,6 @@ buildPythonPackage rec {
 
   enabledTestPaths = [ "tests/unit_tests" ];
 
-  disabledTests = [
-    # Fails when langchain-core gets ahead of this package
-    "test_serdes"
-  ];
-
   pythonImportsCheck = [ "langchain_fireworks" ];
 
   passthru = {
diff --git a/pkgs/development/python-modules/langchain-google-genai/default.nix b/pkgs/development/python-modules/langchain-google-genai/default.nix
index b4fd7b6a4e5b..f89cb6787844 100644
--- a/pkgs/development/python-modules/langchain-google-genai/default.nix
+++ b/pkgs/development/python-modules/langchain-google-genai/default.nix
@@ -4,13 +4,13 @@
   fetchFromGitHub,
 
   # build-system
-  hatchling,
+  pdm-backend,
 
   # dependencies
   filetype,
   google-api-core,
   google-auth,
-  google-genai,
+  google-generativeai,
   langchain-core,
   pydantic,
 
@@ -29,19 +29,19 @@
 
 buildPythonPackage rec {
   pname = "langchain-google-genai";
-  version = "4.1.1";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-google";
     tag = "libs/genai/v${version}";
-    hash = "sha256-PqJyT6Z6XpDvbexLlrrfeeycS4mXNR3vpWz3vSy+iac=";
+    hash = "sha256-9Z0iRSICApA5/iHB7NTVYGpkktaoynG74W2mvn9zeMg=";
   };
 
   sourceRoot = "${src.name}/libs/genai";
 
-  build-system = [ hatchling ];
+  build-system = [ pdm-backend ];
 
   pythonRelaxDeps = [
     # Each component release requests the exact latest core.
@@ -53,7 +53,7 @@ buildPythonPackage rec {
     filetype
     google-api-core
     google-auth
-    google-genai
+    google-generativeai
     langchain-core
     pydantic
   ];
@@ -68,13 +68,7 @@ buildPythonPackage rec {
     syrupy
   ];
 
-  enabledTestPaths = [ "tests/unit_tests" ];
-
-  disabledTests = [
-    # Fails when langchain-core gets ahead of this package
-    "test_serdes"
-    "test_serialize"
-  ];
+  pytestFlagsArray = [ "tests/unit_tests" ];
 
   pythonImportsCheck = [ "langchain_google_genai" ];
 
diff --git a/pkgs/development/python-modules/langchain-groq/default.nix b/pkgs/development/python-modules/langchain-groq/default.nix
index 2d8b16a778c7..da74e64c54a8 100644
--- a/pkgs/development/python-modules/langchain-groq/default.nix
+++ b/pkgs/development/python-modules/langchain-groq/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-groq";
-  version = "1.1.1";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-groq==${version}";
-    hash = "sha256-WpIP41eALPoWuYjm2ygEH7TwClKYwAG0uEd1ZbbqMTY=";
+    hash = "sha256-08dEZI+sI33i4FGSAVvE3i5KIRccdslw0PXqXlMLldE=";
   };
 
   sourceRoot = "${src.name}/libs/partners/groq";
@@ -38,8 +38,6 @@ buildPythonPackage rec {
     # Each component release requests the exact latest core.
     # That prevents us from updating individual components.
     "langchain-core"
-    # Requires groq api < 1.0.0, but 1.0.0 is backwards compatible
-    "groq"
   ];
 
   dependencies = [
@@ -54,12 +52,6 @@ buildPythonPackage rec {
 
   enabledTestPaths = [ "tests/unit_tests" ];
 
-  disabledTests = [
-    # These tests fail when langchain-core gets ahead of the package
-    "test_groq_serialization"
-    "test_serdes"
-  ];
-
   pythonImportsCheck = [ "langchain_groq" ];
 
   passthru = {
diff --git a/pkgs/development/python-modules/langchain-huggingface/default.nix b/pkgs/development/python-modules/langchain-huggingface/default.nix
index 57e10b63dd9d..d66b83373d26 100644
--- a/pkgs/development/python-modules/langchain-huggingface/default.nix
+++ b/pkgs/development/python-modules/langchain-huggingface/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-huggingface";
-  version = "1.2.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-huggingface==${version}";
-    hash = "sha256-ucKhuu8J6XudIyjCniJixFq79wPfoCnNBUd6r1U2ieI=";
+    hash = "sha256-SPWGPwOphT0ewgLYIhFdbNtzCI2wFhmsBlxYxNjswOY=";
   };
 
   sourceRoot = "${src.name}/libs/partners/huggingface";
@@ -78,11 +78,6 @@ buildPythonPackage rec {
 
   enabledTestPaths = [ "tests/unit_tests" ];
 
-  disabledTests = [
-    # Requires a circular dependency on langchain
-    "test_init_chat_model_huggingface"
-  ];
-
   pythonImportsCheck = [ "langchain_huggingface" ];
 
   passthru = {
diff --git a/pkgs/development/python-modules/langchain-mistralai/default.nix b/pkgs/development/python-modules/langchain-mistralai/default.nix
index d387144d2a53..78984d407e34 100644
--- a/pkgs/development/python-modules/langchain-mistralai/default.nix
+++ b/pkgs/development/python-modules/langchain-mistralai/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-mistralai";
-  version = "1.1.1";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-mistralai==${version}";
-    hash = "sha256-cdUl6LusttH6c0tBvaxQR5UGHjwyubKELCDv61VQ6Qo=";
+    hash = "sha256-o9xIIcqsuTgWMeluk3EMY3hbB3wGjhYYfzbHizpNTo8=";
   };
 
   sourceRoot = "${src.name}/libs/partners/mistralai";
@@ -57,8 +57,6 @@ buildPythonPackage rec {
   disabledTests = [
     # Comparison error due to message formatting differences
     "test__convert_dict_to_message_tool_call"
-    # Fails when langchain-core gets ahead of this package
-    "test_serdes"
   ];
 
   pythonImportsCheck = [ "langchain_mistralai" ];
diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
index ca02978305cf..6aa836529f8c 100644
--- a/pkgs/development/python-modules/langchain-openai/default.nix
+++ b/pkgs/development/python-modules/langchain-openai/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-openai";
-  version = "1.1.6";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-openai==${version}";
-    hash = "sha256-Y+GV48rlqMfT4TrmoJFGqbHKfc8gxq61NhcUpwSsOwk=";
+    hash = "sha256-6xJEzwJlKGJg6LBQdKIt1E0dkSJcnocUOXq+NzUVEEc=";
   };
 
   sourceRoot = "${src.name}/libs/partners/openai";
@@ -80,13 +80,6 @@ buildPythonPackage rec {
     "test_get_num_tokens_from_messages"
     "test_get_token_ids"
     "test_embeddings_respects_token_limit"
-
-    # Fail when langchain-core gets ahead of this package
-    "test_serdes"
-    "test_loads_openai_llm"
-    "test_load_openai_llm"
-    "test_loads_openai_chat"
-    "test_load_openai_chat"
   ];
 
   pythonImportsCheck = [ "langchain_openai" ];
diff --git a/pkgs/development/python-modules/langchain-tests/default.nix b/pkgs/development/python-modules/langchain-tests/default.nix
index 526ca96776a3..84f368fa507d 100644
--- a/pkgs/development/python-modules/langchain-tests/default.nix
+++ b/pkgs/development/python-modules/langchain-tests/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-tests";
-  version = "1.1.2";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-tests==${version}";
-    hash = "sha256-g5s7zL4l/kIUoIu7/3+Ve3SXW3O9tj8f2N3bZ0gbBts=";
+    hash = "sha256-t+3o7XoemvEALVYMx+FpkGQVx2c/npRrK3cNDp3bp9A=";
   };
 
   sourceRoot = "${src.name}/libs/standard-tests";
diff --git a/pkgs/development/python-modules/langchain-text-splitters/default.nix b/pkgs/development/python-modules/langchain-text-splitters/default.nix
index 242c1e726c5c..2740e682a1c8 100644
--- a/pkgs/development/python-modules/langchain-text-splitters/default.nix
+++ b/pkgs/development/python-modules/langchain-text-splitters/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-text-splitters";
-  version = "1.1.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-text-splitters==${version}";
-    hash = "sha256-/mhgWYmnzzCnAlBzPFHo4yZLxgHIzmvxjS2BilGxww8=";
+    hash = "sha256-DOWd94Vx61OS1OI2uIZVonf6BiXkjbS2pTrzleKvifM=";
   };
 
   sourceRoot = "${src.name}/libs/text-splitters";
diff --git a/pkgs/development/python-modules/langchain-xai/default.nix b/pkgs/development/python-modules/langchain-xai/default.nix
index f9cec82314a6..439645e39337 100644
--- a/pkgs/development/python-modules/langchain-xai/default.nix
+++ b/pkgs/development/python-modules/langchain-xai/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-xai";
-  version = "1.1.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-xai==${version}";
-    hash = "sha256-bm7sIa62CIvsYNDdaN+XZKpRnCv5bg9kPZ1Ym8utFcM=";
+    hash = "sha256-engdUNTT3KsAGrJ93PiFQoI6jbBFPAqavDsrD073484=";
   };
 
   sourceRoot = "${src.name}/libs/partners/xai";
@@ -61,11 +61,12 @@ buildPythonPackage rec {
 
   enabledTestPaths = [ "tests/unit_tests" ];
 
-  disabledTests = [
-    # Breaks when langchain-core is updated
-    # Also: Compares a diff to a string literal and misses platform differences (aarch64-linux)
-    "test_serdes"
-  ];
+  disabledTests =
+    lib.optionals (stdenvNoCC.hostPlatform.isLinux && stdenvNoCC.hostPlatform.isAarch64)
+      [
+        # Compares a diff to a string literal and misses platform differences
+        "test_serdes"
+      ];
 
   pythonImportsCheck = [ "langchain_xai" ];
 
diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index edd0a43514cf..47e9dbbf61d7 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -28,7 +28,6 @@
   blockbuster,
   freezegun,
   httpx,
-  langchain-tests,
   lark,
   pandas,
   pytest-asyncio,
@@ -46,14 +45,14 @@
 
 buildPythonPackage rec {
   pname = "langchain";
-  version = "1.2.0";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain==${version}";
-    hash = "sha256-DximXCwrDSUVXZenUrubuGcxdnRCPCPMgdW9UJnkGnE=";
+    hash = "sha256-NQra/L7OfnVyFTbGkSDcG30r8W733eAs9abII53wy4g=";
   };
 
   sourceRoot = "${src.name}/libs/langchain_v1";
@@ -97,7 +96,6 @@ buildPythonPackage rec {
     freezegun
     httpx
     lark
-    langchain-tests
     pandas
     pytest-asyncio
     pytest-mock
@@ -126,8 +124,6 @@ buildPythonPackage rec {
     "test_timeout_returns_error"
     # Can't see the shell session results when sandboxed
     "test_startup_and_shutdown_commands"
-    # Timing sensitive tests
-    "test_tool_retry_constant_backoff"
   ];
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/langgraph-sdk/default.nix b/pkgs/development/python-modules/langgraph-sdk/default.nix
index 37c75b631fe8..94bf3ba3c234 100644
--- a/pkgs/development/python-modules/langgraph-sdk/default.nix
+++ b/pkgs/development/python-modules/langgraph-sdk/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "langgraph-sdk";
-  version = "0.3.1";
+  version = "0.2.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "sdk==${version}";
-    hash = "sha256-pIQuvOYyjXajPxqoRDHuolxNgaBeSmJvPRskinXkkDo=";
+    hash = "sha256-aEvZFF1bTRAZ7EQ6YL7p1OcQJmdysKYtTZJVPcsNU50=";
   };
 
   sourceRoot = "${src.name}/libs/sdk-py";
diff --git a/pkgs/development/python-modules/langgraph/default.nix b/pkgs/development/python-modules/langgraph/default.nix
index b72307792d0d..8c0ac5e6875a 100644
--- a/pkgs/development/python-modules/langgraph/default.nix
+++ b/pkgs/development/python-modules/langgraph/default.nix
@@ -40,14 +40,14 @@
 }:
 buildPythonPackage rec {
   pname = "langgraph";
-  version = "1.0.5";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = version;
-    hash = "sha256-QvnBb69JxOVfZ/22igX+WVatJNAUrHUrh3aIpztYmmc=";
+    hash = "sha256-YjO8KfDx7lZOps+dG7CPsY7LOqhKIBdfCXexPsR2pB4=";
   };
 
   postgresqlTestSetupPost = ''
diff --git a/pkgs/development/python-modules/pymongo-search-utils/default.nix b/pkgs/development/python-modules/pymongo-search-utils/default.nix
deleted file mode 100644
index 5702d09294f0..000000000000
--- a/pkgs/development/python-modules/pymongo-search-utils/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
-  pymongo,
-}:
-
-buildPythonPackage rec {
-  pname = "pymongo-search-utils";
-  version = "0.1.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "mongodb-labs";
-    repo = "pymongo-search-utils";
-    tag = version;
-    hash = "sha256-R0GYfVeLc0zfzfEGBil/AHyt20Y0bEo+eQ9wtdNwJL8=";
-  };
-
-  build-system = [
-    hatchling
-  ];
-
-  dependencies = [
-    pymongo
-  ];
-
-  # tests require mongodb running in the background
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "pymongo_search_utils"
-  ];
-
-  meta = {
-    description = "Vector Search utilities for PyMongo";
-    homepage = "https://github.com/mongodb-labs/pymongo-search-utils/";
-    changelog = "https://github.com/mongodb-labs/pymongo-search-utils/releases/tag/${src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ sarahec ];
-  };
-}
diff --git a/pkgs/development/python-modules/uuid-utils/default.nix b/pkgs/development/python-modules/uuid-utils/default.nix
deleted file mode 100644
index 122b3ee47087..000000000000
--- a/pkgs/development/python-modules/uuid-utils/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  maturin,
-  pytestCheckHook,
-  rustPlatform,
-}:
-
-buildPythonPackage rec {
-  pname = "uuid-utils";
-  version = "0.12.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "aminalaee";
-    repo = "uuid-utils";
-    tag = version;
-    hash = "sha256-oH+TA4UWet3ES247cQbl77hImcO5onfdn7uOIh2To4g=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname src version;
-    hash = "sha256-go032hrp47RlCIMkpUu8trIIRJX6g5yMHELH5l/KG7E=";
-  };
-
-  nativeBuildInputs = with rustPlatform; [
-    cargoSetupHook
-    maturinBuildHook
-  ];
-
-  build-system = [
-    maturin
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  disabledTests = [
-    # AssertionError comparing node numbers
-    # https://github.com/aminalaee/uuid-utils/issues/99
-    "test_getnode"
-  ];
-
-  pythonImportsCheck = [
-    "uuid_utils"
-  ];
-
-  meta = {
-    description = "Python bindings to Rust UUID";
-    homepage = "https://github.com/aminalaee/uuid-utils";
-    changelog = "https://github.com/aminalaee/uuid-utils/releases/tag/${src.tag}";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ sarahec ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5b959bdb60d8..52f5c37edf5f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13774,8 +13774,6 @@ self: super: with self; {
 
   pymongo-inmemory = callPackage ../development/python-modules/pymongo-inmemory { };
 
-  pymongo-search-utils = callPackage ../development/python-modules/pymongo-search-utils { };
-
   pymonoprice = callPackage ../development/python-modules/pymonoprice { };
 
   pymoo = callPackage ../development/python-modules/pymoo { };
@@ -19983,8 +19981,6 @@ self: super: with self; {
 
   utitools = callPackage ../development/python-modules/utitools { };
 
-  uuid-utils = callPackage ../development/python-modules/uuid-utils { };
-
   uuid6 = callPackage ../development/python-modules/uuid6 { };
 
   uv = callPackage ../development/python-modules/uv { inherit (pkgs) uv; };
