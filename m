From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] python3Packages.mcp: 1.29.0 -> 2.2.0
Date: Fri, 16 Oct 2026 22:08:05 +0000
Message-ID: <575004.patch.b9d5e6607198@nixpkgs.nixlore.dev>
In-Reply-To: <575004@nixpkgs.nixlore.dev>
References: <575004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575004/commits/b9d5e66071985f62bf60920921e5c36c3321b486
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |   2 +
 pkgs/by-name/le/lean-lsp-mcp/package.nix      |   2 +-
 pkgs/by-name/ma/markitdown-mcp/package.nix    |   2 +-
 .../mi/minimax-coding-plan-mcp/package.nix    |   2 +-
 pkgs/by-name/mi/minimax-mcp/package.nix       |   2 +-
 .../python-modules/mcp-types/default.nix      |   8 +-
 pkgs/development/python-modules/mcp/2.nix     | 145 ------------------
 .../development/python-modules/mcp/common.nix |  12 --
 .../python-modules/mcp/default.nix            | 104 ++++++-------
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 -
 11 files changed, 54 insertions(+), 228 deletions(-)
 delete mode 100644 pkgs/development/python-modules/mcp/2.nix
 delete mode 100644 pkgs/development/python-modules/mcp/common.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index dbbeee9e7f41..452331b00c61 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -425,6 +425,8 @@
 
 - `navidrome`'s plugin infrastructure has significantly changed. `buildNavidromePlugin` is renamed to `buildNavidromeGoPlugin` to allow for other language types. Plugins must now be sourced from `pkgsCross.wasi32.navidromePlugins.<name>`.
 
+- `python3Packages.mcp` was updated to v2, which comes with some [breaking changes](https://py.sdk.modelcontextprotocol.io/whats-new/).
+
 - `navidromePlugins.apple-music` now uses a `bundleName` attribute which sets the plugin's name to match the plugin's documentation for easier use. You will need to update your Agent from `apple-music-plugin` to `apple-music` as noted in [their docs](https://github.com/navidrome/apple-music-plugin#installation).
 
 ### Deprecations {#sec-nixpkgs-release-26.11-lib-deprecations}
diff --git a/pkgs/by-name/le/lean-lsp-mcp/package.nix b/pkgs/by-name/le/lean-lsp-mcp/package.nix
index 85157e653529..5c4641507e51 100644
--- a/pkgs/by-name/le/lean-lsp-mcp/package.nix
+++ b/pkgs/by-name/le/lean-lsp-mcp/package.nix
@@ -22,7 +22,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dependencies = with python3Packages; [
     leanclient
-    mcp_2
+    mcp
     orjson
     certifi
   ];
diff --git a/pkgs/by-name/ma/markitdown-mcp/package.nix b/pkgs/by-name/ma/markitdown-mcp/package.nix
index a1dc6eba4b14..4ba8157451bb 100644
--- a/pkgs/by-name/ma/markitdown-mcp/package.nix
+++ b/pkgs/by-name/ma/markitdown-mcp/package.nix
@@ -27,7 +27,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     with python3Packages;
     [
       markitdown
-      mcp_2
+      mcp
       requests
     ]
     ++ markitdown.optional-dependencies.all;
diff --git a/pkgs/by-name/mi/minimax-coding-plan-mcp/package.nix b/pkgs/by-name/mi/minimax-coding-plan-mcp/package.nix
index 0f8e7284ac37..bde291317948 100644
--- a/pkgs/by-name/mi/minimax-coding-plan-mcp/package.nix
+++ b/pkgs/by-name/mi/minimax-coding-plan-mcp/package.nix
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   build-system = [ python3Packages.setuptools ];
 
   dependencies = with python3Packages; [
-    mcp_2
+    mcp
     python-dotenv
     requests
   ];
diff --git a/pkgs/by-name/mi/minimax-mcp/package.nix b/pkgs/by-name/mi/minimax-mcp/package.nix
index 593ec5929327..06a5abdddf80 100644
--- a/pkgs/by-name/mi/minimax-mcp/package.nix
+++ b/pkgs/by-name/mi/minimax-mcp/package.nix
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   build-system = [ python3Packages.setuptools ];
 
   dependencies = with python3Packages; [
-    mcp_2
+    mcp
     fastapi
     uvicorn
     python-dotenv
diff --git a/pkgs/development/python-modules/mcp-types/default.nix b/pkgs/development/python-modules/mcp-types/default.nix
index 214ca8b36216..0d7c85819fe8 100644
--- a/pkgs/development/python-modules/mcp-types/default.nix
+++ b/pkgs/development/python-modules/mcp-types/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  mcp_2,
+  mcp,
 
   # build-system
   hatchling,
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mcp-types";
-  inherit (mcp_2) version src;
+  inherit (mcp) version src;
   pyproject = true;
   __structuredAttrs = true;
 
@@ -32,12 +32,12 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "mcp_types" ];
 
-  # tested by mcp_2
+  # tested by mcp
   doCheck = false;
 
   meta = {
     description = "Model Context Protocol wire types";
     homepage = "https://github.com/modelcontextprotocol/python-sdk/tree/main/src/mcp-types";
-    inherit (mcp_2.meta) changelog license maintainers;
+    inherit (mcp.meta) changelog license maintainers;
   };
 })
diff --git a/pkgs/development/python-modules/mcp/2.nix b/pkgs/development/python-modules/mcp/2.nix
deleted file mode 100644
index a043609de6cc..000000000000
--- a/pkgs/development/python-modules/mcp/2.nix
+++ /dev/null
@@ -1,145 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  hatchling,
-  uv-dynamic-versioning,
-
-  # dependencies
-  anyio,
-  httpx2,
-  jsonschema,
-  mcp-types,
-  opentelemetry-api,
-  pydantic,
-  pyjwt,
-  python-multipart,
-  sse-starlette,
-  starlette,
-  typing-extensions,
-  typing-inspection,
-  uvicorn,
-
-  # optional-dependencies
-  # cli
-  python-dotenv,
-  typer,
-  # rich
-  rich,
-
-  # tests
-  coverage,
-  dirty-equals,
-  griffelib,
-  inline-snapshot,
-  logfire,
-  opentelemetry-sdk,
-  pytest-asyncio,
-  pytest-examples,
-  pytest-xdist,
-  pytestCheckHook,
-  pyyaml,
-  trio,
-  zensical,
-}:
-
-let
-  common = import ./common.nix { inherit lib; };
-in
-buildPythonPackage (finalAttrs: {
-  pname = "mcp";
-  version = "2.2.0";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "modelcontextprotocol";
-    repo = "python-sdk";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-nnpNXnQiFSGx5KQBDXHCOH0wE3cznlmI6s7vtchcj3A=";
-  };
-
-  build-system = [
-    hatchling
-    uv-dynamic-versioning
-  ];
-
-  dependencies = [
-    anyio
-    httpx2
-    jsonschema
-    mcp-types
-    opentelemetry-api
-    pydantic
-    pyjwt
-    python-multipart
-    sse-starlette
-    starlette
-    typing-extensions
-    typing-inspection
-    uvicorn
-  ]
-  ++ pyjwt.optional-dependencies.crypto;
-
-  optional-dependencies = {
-    cli = [
-      python-dotenv
-      typer
-    ];
-    rich = [
-      rich
-    ];
-  };
-
-  pythonImportsCheck = [ "mcp" ];
-
-  nativeCheckInputs = [
-    coverage
-    dirty-equals
-    griffelib
-    inline-snapshot
-    logfire
-    opentelemetry-sdk
-    pytest-asyncio
-    pytest-examples
-    pytest-xdist
-    pytestCheckHook
-    pyyaml
-    trio
-    zensical
-  ]
-  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
-
-  # tests import examples/stories
-  preCheck = ''
-    export PYTHONPATH="$PWD/examples:$PYTHONPATH"
-  '';
-
-  disabledTests = [
-    # spawned server doesn't inherit PYTHONPATH
-    "test_client_with_stdio_parameters_launches_the_server_as_a_subprocess"
-    "test_tool_call_and_notification_round_trip_over_a_stdio_subprocess"
-    "test_a_tool_spawned_childs_stdout_writes_never_reach_the_wire"
-
-    # Flaky: https://github.com/modelcontextprotocol/python-sdk/pull/1171
-    "test_notification_validation_error"
-
-    # Flaky: httpx.ConnectError: All connection attempts failed
-    "test_sse_security_"
-    "test_streamable_http_"
-    "test_streamablehttp_"
-
-    # This just feels a bit optimistic...
-    #     	assert duration < 3 * _sleep_time_seconds
-    # AssertionError: assert 0.0733884589999434 < (3 * 0.01)
-    "test_messages_are_executed_concurrently"
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  meta = common.meta // {
-    changelog = "https://github.com/modelcontextprotocol/python-sdk/releases/tag/${finalAttrs.src.tag}";
-  };
-})
diff --git a/pkgs/development/python-modules/mcp/common.nix b/pkgs/development/python-modules/mcp/common.nix
deleted file mode 100644
index 4bb9fddff2c7..000000000000
--- a/pkgs/development/python-modules/mcp/common.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ lib }:
-{
-  meta = {
-    description = "Official Python SDK for Model Context Protocol servers and clients";
-    homepage = "https://github.com/modelcontextprotocol/python-sdk";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      anish
-      bryanhonof
-    ];
-  };
-}
diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index 044065644d35..75ae4998e1f1 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -10,15 +9,17 @@
 
   # dependencies
   anyio,
-  httpx,
-  httpx-sse,
+  httpx2,
   jsonschema,
+  mcp-types,
+  opentelemetry-api,
   pydantic,
-  pydantic-settings,
   pyjwt,
   python-multipart,
   sse-starlette,
   starlette,
+  typing-extensions,
+  typing-inspection,
   uvicorn,
 
   # optional-dependencies
@@ -27,25 +28,26 @@
   typer,
   # rich
   rich,
-  # ws
-  websockets,
 
   # tests
+  coverage,
   dirty-equals,
+  griffelib,
   inline-snapshot,
+  logfire,
+  opentelemetry-sdk,
   pytest-asyncio,
   pytest-examples,
   pytest-xdist,
   pytestCheckHook,
-  requests,
+  pyyaml,
+  trio,
+  zensical,
 }:
 
-let
-  common = import ./common.nix { inherit lib; };
-in
 buildPythonPackage (finalAttrs: {
   pname = "mcp";
-  version = "1.29.0";
+  version = "2.2.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -53,38 +55,30 @@ buildPythonPackage (finalAttrs: {
     owner = "modelcontextprotocol";
     repo = "python-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lRlj5RT/R5zrYL5XpdQR2l9t99G94WTsubN0gSQekMc=";
+    hash = "sha256-nnpNXnQiFSGx5KQBDXHCOH0wE3cznlmI6s7vtchcj3A=";
   };
 
-  # time.sleep(0.1) feels a bit optimistic and it has been flaky whilst
-  # testing this on macOS under load.
-  postPatch = lib.optionalString stdenv.buildPlatform.isDarwin ''
-    substituteInPlace tests/client/test_stdio.py \
-      --replace-fail "time.sleep(0.1)" "time.sleep(1)"
-  '';
-
   build-system = [
     hatchling
     uv-dynamic-versioning
   ];
 
-  pythonRelaxDeps = [
-    "pydantic-settings"
-  ];
-
   dependencies = [
     anyio
-    httpx
-    httpx-sse
+    httpx2
     jsonschema
+    mcp-types
+    opentelemetry-api
     pydantic
-    pydantic-settings
     pyjwt
     python-multipart
     sse-starlette
     starlette
+    typing-extensions
+    typing-inspection
     uvicorn
-  ];
+  ]
+  ++ pyjwt.optional-dependencies.crypto;
 
   optional-dependencies = {
     cli = [
@@ -94,52 +88,37 @@ buildPythonPackage (finalAttrs: {
     rich = [
       rich
     ];
-    ws = [
-      websockets
-    ];
   };
 
   pythonImportsCheck = [ "mcp" ];
 
   nativeCheckInputs = [
+    coverage
     dirty-equals
+    griffelib
     inline-snapshot
+    logfire
+    opentelemetry-sdk
     pytest-asyncio
     pytest-examples
     pytest-xdist
     pytestCheckHook
-    requests
+    pyyaml
+    trio
+    zensical
   ]
   ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
-  pytestFlags = [
-    "-Wignore::pytest.PytestRemovedIn10Warning"
-  ];
+  # tests import examples/stories
+  preCheck = ''
+    export PYTHONPATH="$PWD/examples:$PYTHONPATH"
+  '';
 
   disabledTests = [
-    # attempts to run the package manager uv
-    "test_command_execution"
-
-    # ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
-    "test_lifespan_cleanup_executed"
-
-    # AssertionError: Child process should be writing
-    "test_basic_child_process_cleanup"
-
-    # AssertionError: parent process should be writing
-    "test_nested_process_tree"
-
-    # AssertionError: Child should be writing
-    "test_early_parent_exit"
-
-    # pytest.PytestUnraisableExceptionWarning: Exception ignored in: <_io.FileIO ...
-    "test_list_tools_returns_all_tools"
-
-    # AssertionError: Server startup marker not created
-    "test_stdin_close_triggers_cleanup"
-
-    # pytest.PytestUnraisableExceptionWarning: Exception ignored in: <function St..
-    "test_resource_template_client_interaction"
+    # spawned server doesn't inherit PYTHONPATH
+    "test_client_with_stdio_parameters_launches_the_server_as_a_subprocess"
+    "test_tool_call_and_notification_round_trip_over_a_stdio_subprocess"
+    "test_a_tool_spawned_childs_stdout_writes_never_reach_the_wire"
 
     # Flaky: https://github.com/modelcontextprotocol/python-sdk/pull/1171
     "test_notification_validation_error"
@@ -153,14 +132,17 @@ buildPythonPackage (finalAttrs: {
     #     	assert duration < 3 * _sleep_time_seconds
     # AssertionError: assert 0.0733884589999434 < (3 * 0.01)
     "test_messages_are_executed_concurrently"
-
-    # ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
-    "test_tool_progress"
   ];
 
   __darwinAllowLocalNetworking = true;
 
-  meta = common.meta // {
+  meta = {
     changelog = "https://github.com/modelcontextprotocol/python-sdk/releases/tag/${finalAttrs.src.tag}";
+    description = "Official Python SDK for Model Context Protocol servers and clients";
+    homepage = "https://github.com/modelcontextprotocol/python-sdk";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      bryanhonof
+    ];
   };
 })
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b5b75aed9ef5..5e4435b7d678 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -414,6 +414,7 @@ mapAliases {
   mathlibtools = throw "mathlibtools has been removed because the upstream repository was archived in 2023"; # added 2025-07-09
   matlink-gpapi = throw "'matlink-gpapi' has been removed as it was broken and unmaintained"; # Added 2025-11-09
   maubot = throw "'maubot' has been promoted to a top-level attribute: `pkgs.maubot`"; # added 2026-07-12
+  mcp_2 = mcp; # added 2026-10-16
   mdformat-tables = throw "'mdformat-tables' has been archived and replaced by 'mdformat-gfm"; # added 2025-01-25
   MDP = throw "'MDP' has been renamed to/replaced by 'mdp'"; # Converted to throw 2025-10-29
   MechanicalSoup = throw "'MechanicalSoup' has been renamed to/replaced by 'mechanicalsoup'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9caef2cbfdbd..4fb29dfb2d3b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10660,8 +10660,6 @@ self: super: with self; {
 
   mcp-types = callPackage ../development/python-modules/mcp-types { };
 
-  mcp_2 = callPackage ../development/python-modules/mcp/2.nix { };
-
   mcpadapt = callPackage ../development/python-modules/mcpadapt { };
 
   mcstatus = callPackage ../development/python-modules/mcstatus { };
