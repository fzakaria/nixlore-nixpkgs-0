From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.crewai: 0.203.1 -> 1.7.2
Date: Fri, 26 Dec 2025 08:55:42 +0000
Message-ID: <474280.patch.7753a031f612@nixpkgs.nixlore.dev>
In-Reply-To: <474280@nixpkgs.nixlore.dev>
References: <474280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474280/commits/7753a031f612214cffe80e03a2419c596f689101
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/crewai/default.nix         | 79 +++++++++++++++++--
 1 file changed, 71 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
index e128cba62b36..3f2abc025855 100644
--- a/pkgs/development/python-modules/crewai/default.nix
+++ b/pkgs/development/python-modules/crewai/default.nix
@@ -7,8 +7,8 @@
   hatchling,
 
   # dependencies
+  aiosqlite,
   appdirs,
-  blinker,
   chromadb,
   click,
   instructor,
@@ -16,6 +16,7 @@
   json5,
   jsonref,
   litellm,
+  mcp,
   openai,
   opentelemetry-api,
   opentelemetry-exporter-otlp-proto-http,
@@ -27,8 +28,6 @@
   pydantic-settings,
   pyjwt,
   python-dotenv,
-  pyvis,
-  qdrant-client,
   regex,
   tokenizers,
   tomli,
@@ -37,37 +36,56 @@
 
   # tests
   pytestCheckHook,
+  pytest-asyncio,
   pytest-xdist,
+  qdrant-client,
+  vcrpy,
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "crewai";
-  version = "0.203.1";
+  version = "1.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "crewAIInc";
     repo = "crewAI";
     tag = version;
-    hash = "sha256-vy3JdJjuiFbi66IDNo+dQ7MZqlHqvHt/zUb6eblPT7A=";
+    hash = "sha256-liJS3hrNsyAt49ROUi3/pWXfMP2wA/bFyy6yEOV6Rrk=";
   };
 
+  sourceRoot = "${src.name}/lib/crewai";
+
   build-system = [ hatchling ];
 
   pythonRelaxDeps = [
     "chromadb"
+    "click"
     "json-repair"
+    "json5"
     "litellm"
+    "mcp"
+    "openai"
+    "opentelemetry-api"
+    "opentelemetry-exporter-otlp-proto-http"
+    "opentelemetry-sdk"
+    "pdfplumber"
     "portalocker"
     "pydantic"
-    "pyvis"
+    "pydantic-settings"
+    "pyjwt"
+    "regex"
+    "tokenizers"
+    "tomli"
+    "tomli-w"
+    "uv"
   ];
 
   dependencies = [
+    aiosqlite
     appdirs
-    blinker
     chromadb
     click
     instructor
@@ -75,6 +93,7 @@ buildPythonPackage rec {
     json5
     jsonref
     litellm
+    mcp
     openai
     opentelemetry-api
     opentelemetry-exporter-otlp-proto-http
@@ -86,7 +105,6 @@ buildPythonPackage rec {
     pydantic-settings
     pyjwt
     python-dotenv
-    pyvis
     regex
     tokenizers
     tomli
@@ -108,6 +126,27 @@ buildPythonPackage rec {
 
     # ImportError: cannot import name 'InitFrom' from 'qdrant_client.models'
     "tests/rag/qdrant/test_client.py"
+
+    # Tests requiring optional dependencies
+    "tests/llms/anthropic"
+    "tests/llms/azure"
+    "tests/llms/bedrock"
+    "tests/llms/google"
+    "tests/llms/litellm"
+    "tests/llms/hooks/test_anthropic_interceptor.py"
+    "tests/llms/hooks/test_unsupported_providers.py"
+
+    # Tests requiring network/API access
+    "tests/llms/openai"
+    "tests/telemetry"
+    "tests/tracing"
+    "tests/test_streaming_integration.py"
+    "tests/hooks"
+    "tests/llms/hooks/test_openai_interceptor.py"
+    "tests/test_llm.py"
+
+    # Tests requiring crewai-tools
+    "tests/agents/test_lite_agent.py"
   ];
 
   disabledTests = [
@@ -372,16 +411,40 @@ buildPythonPackage rec {
     "test_asearch_wrong_client_type"
     "test_areset_wrong_client_type"
     "test_adelete_collection"
+
+    # Tests requiring litellm
+    "test_litellm_anthropic_error_handling"
+    "test_litellm_auth_error_handling"
+    "test_crew_agent_executor_litellm_auth_error"
+    "test_agent_with_callbacks"
+    "test_crew_memoization"
+    "test_task_guardrail"
+    "test_crew_name"
+    "test_get_conversion_instructions_non_gpt"
+    "test_supports_function_calling_false"
+
+    # Tests requiring network
+    "test_agent_max_iterations_stops_loop"
+    "test_task_output_includes_messages"
+
+    # Not work with nixpkgs-review
+    "test_concurrent_ainvoke_calls"
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-asyncio
     pytest-xdist
     qdrant-client
+    vcrpy
     versionCheckHook
     writableTmpDirAsHomeHook
   ];
 
+  pytestFlagsArray = [
+    "--override-ini=addopts="
+  ];
+
   versionCheckProgramArg = "--version";
 
   meta = {
