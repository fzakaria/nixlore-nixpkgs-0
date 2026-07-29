From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.crewai: 1.14.4 -> 1.15.10
Date: Wed, 29 Jul 2026 14:04:04 +0000
Message-ID: <547095.patch.3799a22c5154@nixpkgs.nixlore.dev>
In-Reply-To: <547095@nixpkgs.nixlore.dev>
References: <547095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547095/commits/3799a22c5154ce3684d9f1d6bc84ec1caef8461f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/crewAIInc/crewAI/compare/1.14.4...1.15.10

Changelog: https://github.com/crewAIInc/crewAI/releases/tag/1.15.10
---
 .../python-modules/crewai/default.nix         | 77 ++++++++-----------
 1 file changed, 34 insertions(+), 43 deletions(-)

diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
index 204551a50f69..7e500de2cb1c 100644
--- a/pkgs/development/python-modules/crewai/default.nix
+++ b/pkgs/development/python-modules/crewai/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
   nix-update-script,
 
   # build-system
@@ -11,14 +10,17 @@
   aiofiles,
   aiosqlite,
   appdirs,
+  cel-python,
   chromadb,
   click,
+  crewai-cli,
+  crewai-core,
+  httpx,
   instructor,
   json-repair,
   json5,
   jsonref,
   lancedb,
-  litellm,
   mcp,
   openai,
   opentelemetry-api,
@@ -31,12 +33,14 @@
   pydantic-settings,
   pyjwt,
   python-dotenv,
+  pyyaml,
   regex,
-  textual,
   tokenizers,
   tomli,
   tomli-w,
-  uv,
+
+  # optional-dependencies
+  litellm,
 
   # tests
   a2a-sdk,
@@ -50,34 +54,24 @@
   pytestCheckHook,
   qdrant-client,
   vcrpy,
-  versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai";
-  version = "1.14.4";
+  version = "1.15.10";
   pyproject = true;
+  __structuredAttrs = true;
 
-  src = fetchFromGitHub {
-    owner = "crewAIInc";
-    repo = "crewAI";
-    tag = finalAttrs.version;
-    hash = "sha256-QrJM2oVoqos8GMhrn9E6i1m1O1guP/q+51b8NYtJA5Q=";
-  };
+  inherit (crewai-core) src;
 
-  postPatch = ''
-    substituteInPlace ../../conftest.py \
-      --replace-fail \
-        "import vcr.stubs.httpx_stubs as httpx_stubs" \
-        "import vcr.stubs.httpcore_stubs as httpx_stubs" \
-      --replace-fail \
-        "def _patched_make_vcr_request(httpx_request: Any, **kwargs: Any) -> Any:" \
-        "def _patched_make_vcr_request(httpx_request: Any, request_body: Any = None, **kwargs: Any) -> Any:" \
-      --replace-fail \
-        "raw_body = httpx_request.read()" \
-        "raw_body = request_body if request_body is not None else httpx_request.read()"
-  '';
+  postPatch =
+    # The crewai executable is provided by the crewai-cli package (a dependency);
+    # drop the duplicate entry point to avoid a file collision in shared environments.
+    ''
+      substituteInPlace pyproject.toml \
+        --replace-fail 'crewai = "crewai_cli.cli:crewai"' ""
+    '';
 
   sourceRoot = "${finalAttrs.src.name}/lib/crewai";
 
@@ -90,7 +84,6 @@ buildPythonPackage (finalAttrs: {
     "json-repair"
     "json5"
     "lancedb"
-    "litellm"
     "mcp"
     "openai"
     "opentelemetry-api"
@@ -106,21 +99,23 @@ buildPythonPackage (finalAttrs: {
     "tokenizers"
     "tomli"
     "tomli-w"
-    "uv"
   ];
 
   dependencies = [
     aiofiles
     aiosqlite
     appdirs
+    cel-python
     chromadb
     click
+    crewai-cli
+    crewai-core
+    httpx
     instructor
     json-repair
     json5
     jsonref
     lancedb
-    litellm
     mcp
     openai
     opentelemetry-api
@@ -133,19 +128,21 @@ buildPythonPackage (finalAttrs: {
     pydantic-settings
     pyjwt
     python-dotenv
+    pyyaml
     regex
-    textual
     tokenizers
     tomli
     tomli-w
-    uv
   ];
 
+  optional-dependencies = {
+    litellm = [ litellm ];
+  };
+
   pythonImportsCheck = [ "crewai" ];
 
   disabledTestPaths = [
     # Ignore tests that require {chromadb, telemetry, security, test_agent}
-    "tests/cli/test_git.py" # require git
     "tests/test_crew.py" # require require API keys
     "tests/rag/chromadb/test_client.py" # issue with chromadb
     "tests/telemetry/test_telemetry.py" # telemetry need network access
@@ -180,6 +177,7 @@ buildPythonPackage (finalAttrs: {
     "tests/agents/test_lite_agent.py"
 
     # Tests requiring crewai-files
+    "tests/agents/test_agent_executor.py"
     "tests/llms/test_multimodal.py"
     "tests/llms/test_multimodal_integration.py"
     "tests/test_agent_multimodal.py"
@@ -476,16 +474,9 @@ buildPythonPackage (finalAttrs: {
     "test_areset_wrong_client_type"
     "test_adelete_collection"
 
-    # Tests requiring litellm
-    "test_litellm_anthropic_error_handling"
-    "test_litellm_auth_error_handling"
-    "test_crew_agent_executor_litellm_auth_error"
-    "test_agent_with_callbacks"
-    "test_crew_memoization"
-    "test_task_guardrail"
-    "test_crew_name"
-    "test_get_conversion_instructions_non_gpt"
-    "test_supports_function_calling_false"
+    # Tests requiring crewai-tools
+    "test_non_ok_response_becomes_a_tool_failure"
+    "test_ok_response_still_returns_json"
 
     # Tests requiring network
     "test_agent_events_have_event_ids"
@@ -546,13 +537,14 @@ buildPythonPackage (finalAttrs: {
     anthropic
     boto3
     google-genai
-    pytestCheckHook
+    # litellm is an optional dependency upstream, but the test suite requires it
+    litellm
     pytest-asyncio
     pytest-recording
     pytest-xdist
+    pytestCheckHook
     qdrant-client
     vcrpy
-    versionCheckHook
     writableTmpDirAsHomeHook
   ];
 
@@ -574,6 +566,5 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ liberodark ];
     platforms = lib.platforms.linux;
-    mainProgram = "crewai";
   };
 })
