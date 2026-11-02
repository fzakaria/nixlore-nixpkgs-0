From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ha-mcp: 8.7.0 -> 9.0.0, run tests
Date: Mon, 02 Nov 2026 00:58:02 +0000
Message-ID: <582035.patch.68ec4c156244@nixpkgs.nixlore.dev>
In-Reply-To: <582035@nixpkgs.nixlore.dev>
References: <582035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582035/commits/68ec4c156244c14e54d634b8845f8dd719961bf1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/homeassistant-ai/ha-mcp/compare/v8.7.0...v9.0.0

Changelog: https://github.com/homeassistant-ai/ha-mcp/releases/tag/v9.0.0
---
 .../python-modules/ha-mcp/default.nix         | 131 ++++++++++++++++--
 .../ha_mcp_tools/package.nix                  |   2 +
 2 files changed, 125 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
index 6cb70b1c3f3c..89c8d205bcdd 100644
--- a/pkgs/development/python-modules/ha-mcp/default.nix
+++ b/pkgs/development/python-modules/ha-mcp/default.nix
@@ -3,23 +3,60 @@
   buildPythonPackage,
   fetchFromGitHub,
   uv-build,
+  anyio,
+  authlib,
+  bash,
   cryptography,
-  fastmcp,
+  cyclopts,
+  exceptiongroup,
+  gitMinimal,
+  griffelib,
   httpx,
   httpx2,
+  joserfc,
+  jsonref,
+  jsonschema,
+  jsonschema-path,
+  openapi-pydantic,
+  opentelemetry-api,
   packaging,
+  platformdirs,
+  probatio,
   psutil,
+  py-key-value-aio,
   pydantic,
   pydantic-monty,
+  pydantic-settings,
+  pyjwt,
+  pyperclip,
+  pytest-asyncio,
+  pytest-timeout,
+  pytest-xdist,
+  pytestCheckHook,
   python-dotenv,
+  python-multipart,
+  pyyaml,
+  quickjs,
+  rich,
+  ruamel-yaml,
+  sse-starlette,
+  starlette,
+  testcontainers,
   truststore,
+  typing-extensions,
+  typing-inspection,
   tzdata,
+  uncalled-for,
+  uvicorn,
+  voluptuous,
+  watchfiles,
+  websockets,
   nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "ha-mcp";
-  version = "8.7.0";
+  version = "9.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -27,12 +64,12 @@ buildPythonPackage (finalAttrs: {
     repo = "ha-mcp";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-UQ6mUpVYWnQCOav8zzjwArmeHfdeh1g5GNFKQHRrO9U=";
+    hash = "sha256-aLLnVVMvJ30OIIAQVxFc5x/TJly6DWaw8Ni/QweBwYY=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.12.17,<0.13" "uv_build"
+      --replace-fail "uv_build>=0.12.17,<0.14" "uv_build"
   '';
 
   build-system = [
@@ -42,22 +79,100 @@ buildPythonPackage (finalAttrs: {
   pythonRelaxDeps = true;
 
   dependencies = [
+    anyio
+    authlib
     cryptography
-    fastmcp
+    cyclopts
+    exceptiongroup
+    griffelib
     httpx
     httpx2
+    joserfc
+    jsonref
+    jsonschema
+    jsonschema-path
+    openapi-pydantic
+    opentelemetry-api
     packaging
+    platformdirs
     psutil
     pydantic
     pydantic-monty
+    pydantic-settings
+    py-key-value-aio
+    pyjwt
+    pyperclip
     python-dotenv
+    python-multipart
+    pyyaml
+    rich
+    sse-starlette
+    starlette
     truststore
+    typing-extensions
+    typing-inspection
     tzdata
+    uncalled-for
+    uvicorn
+    watchfiles
   ]
+  ++ py-key-value-aio.optional-dependencies.filetree
+  ++ py-key-value-aio.optional-dependencies.keyring
+  ++ py-key-value-aio.optional-dependencies.memory
   ++ httpx.optional-dependencies.socks;
 
-  # Tests require a running Home Assistant instance
-  doCheck = false;
+  nativeCheckInputs = [
+    bash
+    gitMinimal
+    httpx
+    probatio
+    pytest-asyncio
+    pytest-timeout
+    pytest-xdist
+    pytestCheckHook
+    quickjs
+    ruamel-yaml
+    testcontainers
+    voluptuous
+    websockets
+  ];
+
+  pytestFlags = [
+    "tests/src/unit/"
+  ];
+
+  disabledTestPaths = [
+    # requires internet
+    "tests/src/unit/test_agent_docs_structure.py::test_tracked_markdown_local_links_resolve"
+    "tests/src/unit/test_e2e_boot_knobs.py"
+    "tests/src/unit/test_ha_release_inputs.py"
+    # Requires Codex
+    "tests/src/unit/test_codex_workflow_contracts.py"
+    # tests changelog generation
+    "tests/src/unit/test_changelog_template.py"
+    # Our git repo does not match what upstream wants
+    "tests/src/unit/test_duplicate_code_ratchet.py::test_repository_matches_the_baseline"
+    "tests/src/unit/test_module_size_ratchet.py::test_repository_matches_the_baseline"
+    "tests/src/unit/test_supply_chain_workflow_shape.py"
+    # we can trust that pytest-xdist works
+    "tests/src/unit/test_doomed_run.py::test_xdist_abort_retains_first_shared_fixture_failure"
+    # Don't test home-assistant version requirements
+    "tests/src/unit/test_ha_constraint_alignment.py::TestParseRequirementLines::test_parses_names_canonically_and_skips_noise"
+    # requires mcp<2
+    "tests/src/unit/test_llm_api.py"
+    "tests/src/unit/test_llm_tool_metadata.py::TestCoreToolMetadata"
+    # requires uv
+    "tests/src/unit/test_resources.py::TestWheelContents"
+    # hardcodes PATH in tests
+    "tests/src/unit/test_mirror_sync_workflow_shape.py"
+    # changes PYTHONPATH
+    "tests/src/unit/test_locale_parity.py"
+    # error is slightly worded differently
+    "tests/src/unit/test_oauth_dcr.py::test_register_rejects_deeply_nested_json_body"
+    "tests/src/unit/test_webhook_proxy_oauth_unified.py::test_dcr_register_rejects_deeply_nested_json"
+    # error count is lightly different
+    "tests/src/unit/test_bulk_device_control.py::TestRegisteredBulkToolCompatibility::test_mixed_schema_invalid_rows_are_reported_without_aborting"
+  ];
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
@@ -71,7 +186,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "MCP server for controlling Home Assistant via natural language";
     homepage = "https://github.com/homeassistant-ai/ha-mcp";
-    changelog = "https://github.com/homeassistant-ai/ha-mcp/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/homeassistant-ai/ha-mcp/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jamiemagee ];
     mainProgram = "ha-mcp";
diff --git a/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix b/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
index 3fe84cf417c0..490a89017be4 100644
--- a/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ha_mcp_tools/package.nix
@@ -1,6 +1,7 @@
 {
   buildHomeAssistantComponent,
   ha-mcp,
+  mcp,
   nix-update-script,
   ruamel-yaml,
   voluptuous-openapi,
@@ -13,6 +14,7 @@ buildHomeAssistantComponent {
 
   dependencies = [
     ha-mcp
+    mcp
     ruamel-yaml
     voluptuous-openapi
   ];
