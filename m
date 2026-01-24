From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.langchain: 1.2.0 -> 1.2.7
Date: Sat, 24 Jan 2026 20:15:37 +0000
Message-ID: <483453.patch.b69032501a91@nixpkgs.nixlore.dev>
In-Reply-To: <483453@nixpkgs.nixlore.dev>
References: <483453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483453/commits/b69032501a915e51dc423614405cc5b5d9b2fd6a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain/default.nix      | 75 ++++++++++---------
 1 file changed, 38 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index edd0a43514cf..1282a6a0c1a6 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -2,41 +2,40 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
 
   # build-system
   hatchling,
 
   # dependencies
-  aiohttp,
-  async-timeout,
   langchain-core,
-  langchain-text-splitters,
   langgraph,
-  langsmith,
-  numpy,
   pydantic,
-  pyyaml,
-  requests,
-  sqlalchemy,
-  tenacity,
+
+  # Optional dependencies
+  langchain-anthropic,
+  langchain-aws,
+  langchain-community,
+  langchain-deepseek,
+  langchain-fireworks,
+  langchain-google-genai,
+  langchain-groq,
+  langchain-huggingface,
+  langchain-mistralai,
+  langchain-ollama,
+  langchain-openai,
+  langchain-perplexity,
+  langchain-xai,
 
   # runtime
   runtimeShell,
 
   # tests
-  blockbuster,
-  freezegun,
-  httpx,
   langchain-tests,
-  lark,
-  pandas,
   pytest-asyncio,
   pytest-mock,
   pytest-socket,
+  pytest-xdist,
   pytestCheckHook,
-  requests-mock,
-  responses,
   syrupy,
   toml,
 
@@ -46,14 +45,14 @@
 
 buildPythonPackage rec {
   pname = "langchain";
-  version = "1.2.0";
+  version = "1.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain==${version}";
-    hash = "sha256-DximXCwrDSUVXZenUrubuGcxdnRCPCPMgdW9UJnkGnE=";
+    hash = "sha256-vwd8FoXeMLQyFcEViXx/3LqpNieyp4HHevMAv2AxNVY=";
   };
 
   sourceRoot = "${src.name}/libs/langchain_v1";
@@ -74,37 +73,38 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    aiohttp
     langchain-core
-    langchain-text-splitters
     langgraph
-    langsmith
-    numpy
     pydantic
-    pyyaml
-    requests
-    sqlalchemy
-    tenacity
-  ]
-  ++ lib.optional (pythonOlder "3.11") async-timeout;
+  ];
 
   optional-dependencies = {
-    numpy = [ numpy ];
+    anthropic = [ langchain-anthropic ];
+    aws = [ langchain-aws ];
+    # azure-ai = [langchain-azure-ai];
+    community = [ langchain-community ];
+    deepseek = [ langchain-deepseek ];
+    fireworks = [ langchain-fireworks ];
+    google-genai = [ langchain-google-genai ];
+    # google-vertexai = [langchain-google-vertexai];
+    groq = [ langchain-groq ];
+    huggingface = [ langchain-huggingface ];
+    mistralai = [ langchain-mistralai ];
+    ollama = [ langchain-ollama ];
+    openai = [ langchain-openai ];
+    perplexity = [ langchain-perplexity ];
+    # together = [langchain-together];
+    xai = [ langchain-xai ];
   };
 
   nativeCheckInputs = [
-    blockbuster
-    freezegun
-    httpx
-    lark
     langchain-tests
-    pandas
+    # langchain-openai -- causes recursion error
     pytest-asyncio
     pytest-mock
     pytest-socket
+    pytest-xdist
     pytestCheckHook
-    requests-mock
-    responses
     syrupy
     toml
   ];
@@ -113,6 +113,7 @@ buildPythonPackage rec {
     "--only-core"
   ];
 
+  # Note: Not testing with optional dependencies due to mutual recursion
   enabledTestPaths = [
     # integration_tests require network access, database access and require `OPENAI_API_KEY`, etc.
     "tests/unit_tests"
