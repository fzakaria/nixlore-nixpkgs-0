From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.pydantic-ai-slim: add optional dependencies
Date: Sun, 27 Sep 2026 22:39:46 +0000
Message-ID: <567684.patch.48d874f86878@nixpkgs.nixlore.dev>
In-Reply-To: <567684@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684/commits/48d874f86878ddf380b5ad29f24a45eca01f4222
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pydantic-ai-slim/default.nix              | 130 ++++++++++++++++++
 1 file changed, 130 insertions(+)

diff --git a/pkgs/development/python-modules/pydantic-ai-slim/default.nix b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
index 01e4fd58c2c0..172849f79381 100644
--- a/pkgs/development/python-modules/pydantic-ai-slim/default.nix
+++ b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   nix-update,
@@ -19,6 +20,37 @@
   pydantic,
   typing-inspection,
 
+  # optional-dependencies
+  anthropic,
+  argcomplete,
+  boto3,
+  botocore,
+  cohere,
+  ddgs,
+  exa-py,
+  fastmcp-slim,
+  google-genai,
+  groq,
+  huggingface-hub,
+  hf-xet,
+  httpx,
+  logfire,
+  markdownify,
+  mistralai,
+  openai,
+  opentelemetry-instrumentation-httpx,
+  prefect,
+  prompt-toolkit,
+  pyperclip,
+  pyyaml,
+  rich,
+  sentence-transformers,
+  starlette,
+  tenacity,
+  temporalio,
+  tiktoken,
+  uvicorn,
+  websockets,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -51,6 +83,104 @@ buildPythonPackage (finalAttrs: {
     typing-inspection
   ];
 
+  optional-dependencies = {
+    ag-ui = [
+      # ag-ui-protocol is not packaged yet
+      starlette
+    ];
+    anthropic = [ anthropic ];
+    bedrock = [ boto3 ];
+    bedrock-mantle = [
+      botocore
+      openai
+    ];
+    cerebras = [ openai ];
+    cli = [
+      argcomplete
+      prompt-toolkit
+      pyperclip
+      pyyaml
+      rich
+    ];
+    cohere = [ cohere ];
+    crusoe = [ openai ];
+    dbos = [
+      # dbos is not packaged yet
+    ];
+    duckduckgo = [ ddgs ];
+    evals = [
+      # pydantic-evals is not packaged yet
+    ];
+    exa = [ exa-py ];
+    google = [ google-genai ];
+    google-realtime =
+      finalAttrs.passthru.optional-dependencies.google
+      ++ finalAttrs.passthru.optional-dependencies.realtime;
+    groq = [ groq ];
+    huggingface = [
+      huggingface-hub
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64) [
+      hf-xet
+    ];
+    logfire = [
+      logfire
+      opentelemetry-instrumentation-httpx
+    ]
+    ++ logfire.optional-dependencies.httpx;
+    mcp = [ fastmcp-slim ] ++ fastmcp-slim.optional-dependencies.client;
+    mcp-tasks = [
+      # fastmcp-tasks is not packaged yet (requires FastMCP 4)
+      fastmcp-slim
+    ]
+    ++ fastmcp-slim.optional-dependencies.client;
+    mistral = [ mistralai ];
+    openai = [
+      openai
+      tiktoken
+    ];
+    openai-realtime =
+      finalAttrs.passthru.optional-dependencies.openai
+      ++ finalAttrs.passthru.optional-dependencies.realtime;
+    openrouter = [ openai ];
+    prefect = [ prefect ];
+    realtime = [ websockets ];
+    retries = [
+      httpx
+      tenacity
+    ];
+    sentence-transformers = [ sentence-transformers ];
+    snowflake = [ openai ];
+    spec = [
+      # pydantic-handlebars is not packaged yet
+      pyyaml
+    ];
+    tavily = [
+      # tavily-python is not packaged yet
+    ];
+    temporal = [ temporalio ];
+    typesafe = [
+      # typesafe-sdk is not packaged yet
+    ];
+    ui = [ starlette ];
+    voyageai = [
+      # voyageai is not packaged yet
+    ];
+    web = [
+      starlette
+      uvicorn
+    ];
+    web-fetch = [ markdownify ];
+    xai = [
+      # xai-sdk is not packaged yet
+    ];
+    xai-realtime =
+      finalAttrs.passthru.optional-dependencies.xai
+      ++ finalAttrs.passthru.optional-dependencies.openai
+      ++ finalAttrs.passthru.optional-dependencies.realtime;
+    zai = [ openai ];
+  };
+
   pythonImportsCheck = [
     "pydantic_ai"
   ];
