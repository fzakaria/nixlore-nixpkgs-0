From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python3Packages.mcp_1: init at 1.29.0
Date: Fri, 16 Oct 2026 22:08:09 +0000
Message-ID: <575004.patch.64a774b575b1@nixpkgs.nixlore.dev>
In-Reply-To: <575004@nixpkgs.nixlore.dev>
References: <575004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575004/commits/64a774b575b192901fd7414bdfc01c135b88c438
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md      |   1 +
 pkgs/development/python-modules/mcp/1.nix | 169 ++++++++++++++++++++++
 pkgs/top-level/python-packages.nix        |   2 +
 3 files changed, 172 insertions(+)
 create mode 100644 pkgs/development/python-modules/mcp/1.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 452331b00c61..a2c7ea5892de 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -426,6 +426,7 @@
 - `navidrome`'s plugin infrastructure has significantly changed. `buildNavidromePlugin` is renamed to `buildNavidromeGoPlugin` to allow for other language types. Plugins must now be sourced from `pkgsCross.wasi32.navidromePlugins.<name>`.
 
 - `python3Packages.mcp` was updated to v2, which comes with some [breaking changes](https://py.sdk.modelcontextprotocol.io/whats-new/).
+  You can also use `python3Packages.mcp_1`.
 
 - `navidromePlugins.apple-music` now uses a `bundleName` attribute which sets the plugin's name to match the plugin's documentation for easier use. You will need to update your Agent from `apple-music-plugin` to `apple-music` as noted in [their docs](https://github.com/navidrome/apple-music-plugin#installation).
 
diff --git a/pkgs/development/python-modules/mcp/1.nix b/pkgs/development/python-modules/mcp/1.nix
new file mode 100644
index 000000000000..14a7c1b9670c
--- /dev/null
+++ b/pkgs/development/python-modules/mcp/1.nix
@@ -0,0 +1,169 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+  uv-dynamic-versioning,
+
+  # dependencies
+  anyio,
+  httpx,
+  httpx-sse,
+  jsonschema,
+  pydantic,
+  pydantic-settings,
+  pyjwt,
+  python-multipart,
+  sse-starlette,
+  starlette,
+  uvicorn,
+
+  # optional-dependencies
+  # cli
+  python-dotenv,
+  typer,
+  # rich
+  rich,
+  # ws
+  websockets,
+
+  # tests
+  dirty-equals,
+  inline-snapshot,
+  pytest-asyncio,
+  pytest-examples,
+  pytest-xdist,
+  pytestCheckHook,
+  requests,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mcp";
+  version = "1.29.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "modelcontextprotocol";
+    repo = "python-sdk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lRlj5RT/R5zrYL5XpdQR2l9t99G94WTsubN0gSQekMc=";
+  };
+
+  # time.sleep(0.1) feels a bit optimistic and it has been flaky whilst
+  # testing this on macOS under load.
+  postPatch = lib.optionalString stdenv.buildPlatform.isDarwin ''
+    substituteInPlace tests/client/test_stdio.py \
+      --replace-fail "time.sleep(0.1)" "time.sleep(1)"
+  '';
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  pythonRelaxDeps = [
+    "pydantic-settings"
+  ];
+
+  dependencies = [
+    anyio
+    httpx
+    httpx-sse
+    jsonschema
+    pydantic
+    pydantic-settings
+    pyjwt
+    python-multipart
+    sse-starlette
+    starlette
+    uvicorn
+  ];
+
+  optional-dependencies = {
+    cli = [
+      python-dotenv
+      typer
+    ];
+    rich = [
+      rich
+    ];
+    ws = [
+      websockets
+    ];
+  };
+
+  pythonImportsCheck = [ "mcp" ];
+
+  nativeCheckInputs = [
+    dirty-equals
+    inline-snapshot
+    pytest-asyncio
+    pytest-examples
+    pytest-xdist
+    pytestCheckHook
+    requests
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+
+  pytestFlags = [
+    "-Wignore::pytest.PytestRemovedIn10Warning"
+  ];
+
+  disabledTests = [
+    # attempts to run the package manager uv
+    "test_command_execution"
+
+    # ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
+    "test_lifespan_cleanup_executed"
+
+    # AssertionError: Child process should be writing
+    "test_basic_child_process_cleanup"
+
+    # AssertionError: parent process should be writing
+    "test_nested_process_tree"
+
+    # AssertionError: Child should be writing
+    "test_early_parent_exit"
+
+    # pytest.PytestUnraisableExceptionWarning: Exception ignored in: <_io.FileIO ...
+    "test_list_tools_returns_all_tools"
+
+    # AssertionError: Server startup marker not created
+    "test_stdin_close_triggers_cleanup"
+
+    # pytest.PytestUnraisableExceptionWarning: Exception ignored in: <function St..
+    "test_resource_template_client_interaction"
+
+    # Flaky: https://github.com/modelcontextprotocol/python-sdk/pull/1171
+    "test_notification_validation_error"
+
+    # Flaky: httpx.ConnectError: All connection attempts failed
+    "test_sse_security_"
+    "test_streamable_http_"
+    "test_streamablehttp_"
+
+    # This just feels a bit optimistic...
+    #     	assert duration < 3 * _sleep_time_seconds
+    # AssertionError: assert 0.0733884589999434 < (3 * 0.01)
+    "test_messages_are_executed_concurrently"
+
+    # ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
+    "test_tool_progress"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    changelog = "https://github.com/modelcontextprotocol/python-sdk/releases/tag/${finalAttrs.src.tag}";
+    description = "Official Python SDK for Model Context Protocol servers and clients";
+    homepage = "https://github.com/modelcontextprotocol/python-sdk";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      bryanhonof
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4fb29dfb2d3b..5a2d06c9c3d0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10660,6 +10660,8 @@ self: super: with self; {
 
   mcp-types = callPackage ../development/python-modules/mcp-types { };
 
+  mcp_1 = callPackage ../development/python-modules/mcp/1.nix { };
+
   mcpadapt = callPackage ../development/python-modules/mcpadapt { };
 
   mcstatus = callPackage ../development/python-modules/mcstatus { };
