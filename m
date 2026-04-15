From: "squat" <lserven@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fastmcp: 3.2.3 -> 3.2.4
Date: Wed, 15 Apr 2026 16:13:13 +0000
Message-ID: <510339.patch.2bffbd8db2f7@nixpkgs.nixlore.dev>
In-Reply-To: <510339@nixpkgs.nixlore.dev>
References: <510339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510339/commits/2bffbd8db2f7f1acb33d974df0f12b0a6ba6fca4
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit updates fastmcp to the 3.2.4. This
version introduces several new dependencies as well as new CLI for the
project. As a part of the update work, this commit re-examines all of
the failures in the test suite and disabled only those that really
cannot be satisfied due to missing dependenciees in Nixpkgs.

One notable change is that I debugged the actualy underlying root cause
of most of the failures and found that there was one real issue:
the tests spawned MCP servers over STDIO that ran a Python
sub-process, which in turn attempted to import fastmcp; this import
would fail due to improper PYTHONPATH settings; the derivation
includes patches to fix the sub-process environments to make the
imports work.
---
 doc/release-notes/rl-2605.section.md          |  2 +
 pkgs/by-name/fa/fastmcp/package.nix           |  1 +
 .../python-modules/fastmcp/default.nix        | 99 ++++++++-----------
 3 files changed, 42 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/fa/fastmcp/package.nix

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index c535f35d21d6..9387735efc49 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -113,6 +113,8 @@
 
 - `requireFile` now treats any `message` or `url` argument as a literal string, rather than subjecting it to Bash here-doc expansion.  This allows including strings like `$PWD` in the message without needing to know about and handle the undocumented Bash expansion.
 
+- `python3Packaged.fastcmp` has been updated from `2.14.5` to `3.2.4`. The 3.0.0 upgrade includes breaking changes. For more information read the [upgrade guide](https://gofastmcp.com/getting-started/upgrading/from-fastmcp-2).
+
 - `nodePackages.browserify` has been removed, as it was unmaintained within nixpkgs.
 
 - `command-not-found` package will be enabled by default if the source of nixpkgs contains the file `programs.sqlite`. This is the case if a nixpkgs tarball from https://channels.nixos.org is used. This usage will also make the database of `command-no-found` stateless.
diff --git a/pkgs/by-name/fa/fastmcp/package.nix b/pkgs/by-name/fa/fastmcp/package.nix
new file mode 100644
index 000000000000..80a24717c431
--- /dev/null
+++ b/pkgs/by-name/fa/fastmcp/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication fastmcp
diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index 5a82e61c88cf..0db79f07d235 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -15,6 +15,7 @@
   azure-identity,
   cyclopts,
   exceptiongroup,
+  griffelib,
   httpx,
   jsonref,
   jsonschema-path,
@@ -49,20 +50,23 @@
   opentelemetry-sdk,
   psutil,
   pytest-asyncio,
+  pytest-examples,
   pytest-httpx,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "fastmcp";
-  version = "3.2.3";
+  version = "3.2.4";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
-    owner = "jlowin";
+    owner = "PrefectHQ";
     repo = "fastmcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YfFAJvfKLOgfGFWyQmR4FGHrRc066Y0mAYhXJqJ9vyw=";
+    hash = "sha256-rJpxPvqAaa6/vXhG1+R9dI32cY/54e6I+F/zyBVoqBM=";
   };
 
   build-system = [
@@ -70,14 +74,11 @@ buildPythonPackage (finalAttrs: {
     uv-dynamic-versioning
   ];
 
-  pythonRelaxDeps = [
-    "py-key-value-aio"
-    "pydocket"
-  ];
   dependencies = [
     authlib
     cyclopts
     exceptiongroup
+    griffelib
     httpx
     jsonref
     jsonschema-path
@@ -118,8 +119,22 @@ buildPythonPackage (finalAttrs: {
     ++ fakeredis.optional-dependencies.lua;
   };
 
+  pythonRelaxDeps = [ "py-key-value-aio" ];
+
   pythonImportsCheck = [ "fastmcp" ];
 
+  # The mcp library spawns subprocess servers with a minimal environment
+  # (HOME, LOGNAME, PATH, SHELL, TERM, USER) that excludes PYTHONPATH.
+  # This means the subprocess's Python interpreter cannot find fastmcp.
+  # Inject PYTHONPATH into the env dicts used by tests that spawn MCP
+  # server subprocesses.
+  postPatch = ''
+    substituteInPlace src/fastmcp/client/transports/stdio.py \
+      --replace-fail \
+        'self.env = env' \
+        'self.env = (env or {}) | {"PYTHONPATH": os.environ.get("PYTHONPATH", "")}'
+  '';
+
   nativeCheckInputs = [
     dirty-equals
     email-validator
@@ -129,69 +144,38 @@ buildPythonPackage (finalAttrs: {
     opentelemetry-sdk
     psutil
     pytest-asyncio
+    pytest-examples
     pytest-httpx
     pytestCheckHook
     writableTmpDirAsHomeHook
   ]
-  ++ finalAttrs.passthru.optional-dependencies.anthropic
-  ++ finalAttrs.passthru.optional-dependencies.azure
-  ++ finalAttrs.passthru.optional-dependencies.code-mode
-  ++ finalAttrs.passthru.optional-dependencies.gemini
-  ++ finalAttrs.passthru.optional-dependencies.openai
-  ++ inline-snapshot.optional-dependencies.dirty-equals;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   disabledTests = [
-    # RuntimeError: Client failed to connect: Connection closed
-    "test_keep_alive_maintains_session_across_multiple_calls"
-    "test_keep_alive_false_starts_new_session_across_multiple_calls"
-    "test_keep_alive_false_exit_scope_kills_server"
-    "test_keep_alive_starts_new_session_if_manually_closed"
-    "test_keep_alive_true_exit_scope_kills_client"
-    "test_keep_alive_maintains_session_if_reentered"
-    "test_close_session_and_try_to_use_client_raises_error"
-    "test_parallel_calls"
-    "test_run_mcp_config"
-    "test_settings_from_environment_issue_1749"
+    # Requires uv binary
     "test_uv_transport"
     "test_uv_transport_module"
+
+    # Requires network access
     "test_github_api_schema_performance"
 
     # Hang forever
     "test_nested_streamable_http_server_resolves_correctly"
 
-    # RuntimeError: Client failed to connect: Timed out while waiting for response
-    "test_timeout"
-    "test_timeout_tool_call_overrides_client_timeout_even_if_lower"
-
-    # Requires prefab-ui (optional dependency)
-    "test_auto_registers_renderer_resource"
-    "test_equivalent_to_app_true"
-
-    # Requires pydocket (tasks optional dependency, not in test inputs)
-    "test_mounted_server_does_not_have_docket"
-    "test_get_tasks_returns_task_eligible_tools"
-    "test_task_teardown_does_not_hang"
+    # 'builtins.BurnerRedis' object has no attribute 'get_next_client_id'
     "test_background_task_can_read_snapshotted_request_headers"
     "test_background_task_current_http_dependencies_restore_headers"
-    "test_task_execution_auto_populated_for_task_enabled_tool"
-    "test_function_tool_task_config_still_works"
-    "test_async_partial_with_task_true_does_not_raise"
-    "test_sync_partial_with_task_true_raises"
-    "test_is_docket_available"
-    "test_require_docket_passes_when_installed"
+    "test_sync_context_functions_work_in_background_without_deps"
 
-    # Shared dependency caching differs in sandbox
-    "TestSharedDependencies"
+    # Imports from fastmcp.apps.* (prefab-ui) and google_genai are unavailable
+    "test_doc_examples_quality"
 
-    # AssertionError: assert 'INFO' == 'DEBUG'
-    "test_temporary_settings"
+    # Strict string search for `env={'KEY': 'val'}`, which breaks due
+    # to env patching to fix transport tests.
+    "test_stdio_transport_with_env"
 
-    # Subprocess-based multi-client tests fail in sandbox
-    "test_multi_client"
-    "test_multi_server"
-    "test_single_server_config_include_tags_filtering"
-    "test_server_starts_without_auth"
-    "test_canonical_multi_client_with_transforms"
+    # assert 'INFO' == 'DEBUG' — environment-sensitive log-level default
+    "test_temporary_settings"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # RuntimeError: Server failed to start after 10 attempts
@@ -202,14 +186,9 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # Requires prefab-ui (optional dependency)
     "tests/apps"
+    "tests/test_apps.py"
     "tests/test_apps_prefab.py"
     "tests/test_fastmcp_app.py"
-    # Subprocess crash recovery tests are flaky in sandbox
-    "tests/client/test_stdio.py"
-    # Requires pydocket/fakeredis (tasks optional dependency, not in test inputs)
-    "tests/server/tasks"
-    "tests/server/test_server_docket.py"
-    "tests/client/tasks"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # RuntimeError: Server failed to start after 10 attempts
@@ -224,8 +203,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Fast, Pythonic way to build MCP servers and clients";
-    changelog = "https://github.com/jlowin/fastmcp/releases/tag/${finalAttrs.src.tag}";
-    homepage = "https://github.com/jlowin/fastmcp";
+    changelog = "https://github.com/PrefectHQ/fastmcp/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/PrefectHQ/fastmcp";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
