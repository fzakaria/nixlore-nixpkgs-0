From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.fastmcp: 3.4.7 -> 4.1.6
Date: Tue, 15 Sep 2026 07:14:58 +0000
Message-ID: <563493.patch.3bfd2e3056e3@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/3bfd2e3056e3a70331d28cd9dd87c6f7c8edd0b1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fastmcp-slim is bumped alongside, and fastmcp-tasks (the new home of
background tasks) is introduced.

fastmcp 4 moves to the mcp 2 SDK, which is now the default `mcp`.
fastmcp 3 is kept as `fastmcp_3`/`fastmcp-slim_3` for music-assistant, which
pins `fastmcp==3.4.7` and uses `mcp_1`.

Upstream declares the `fastmcp` CLI in fastmcp-slim, whose wrapper lacks the
`server` extra the CLI needs, so it only errored out. Install it in fastmcp
instead, and drop it from fastmcp-slim.

Diff: https://github.com/PrefectHQ/fastmcp/compare/v3.4.7...v4.1.6

Changelog: https://github.com/PrefectHQ/fastmcp/releases/tag/v4.1.6

Assisted-by: Claude Code (claude-opus-5-5)
---
 doc/release-notes/rl-2611.section.md          |   3 +
 pkgs/by-name/mu/music-assistant/package.nix   |   3 +-
 .../python-modules/fastmcp-slim/3.nix         | 183 ++++++++++++++++++
 .../python-modules/fastmcp-slim/default.nix   |  56 +++---
 .../python-modules/fastmcp-tasks/default.nix  |  53 +++++
 pkgs/development/python-modules/fastmcp/3.nix | 174 +++++++++++++++++
 .../python-modules/fastmcp/default.nix        |  73 ++++---
 pkgs/top-level/python-packages.nix            |   6 +
 8 files changed, 493 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/development/python-modules/fastmcp-slim/3.nix
 create mode 100644 pkgs/development/python-modules/fastmcp-tasks/default.nix
 create mode 100644 pkgs/development/python-modules/fastmcp/3.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 7fb9fd8bf314..724833586970 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -506,6 +506,9 @@
 - `python3Packages.mcp` was updated to v2, which comes with some [breaking changes](https://py.sdk.modelcontextprotocol.io/whats-new/).
   You can also use `python3Packages.mcp_1`.
 
+- `python3Packages.fastmcp` was updated to v4, which moves to the MCP SDK v2 and comes with some [breaking changes](https://github.com/PrefectHQ/fastmcp/releases/tag/v4.0.0).
+  You can also use `python3Packages.fastmcp_3`, together with `python3Packages.mcp_1`.
+
 - `navidromePlugins.apple-music` now uses a `bundleName` attribute which sets the plugin's name to match the plugin's documentation for easier use. You will need to update your Agent from `apple-music-plugin` to `apple-music` as noted in [their docs](https://github.com/navidrome/apple-music-plugin#installation).
 
 ### Deprecations {#sec-nixpkgs-release-26.11-lib-deprecations}
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 8aeaf9722099..c4ad3db6b7fc 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -19,7 +19,8 @@ let
       # TODO: package properly when no longer using a fork
       aiolibdatachannel = final.callPackage ./aiolibdatachannel.nix { };
 
-      # mcp v2 breaks fastmcp-slim
+      # mcp v2 breaks fastmcp-slim 3, and fastmcp 4 requires mcp v2
+      fastmcp = final.fastmcp_3;
       mcp = final.mcp_1;
 
       music-assistant-frontend = final.callPackage ./frontend.nix { };
diff --git a/pkgs/development/python-modules/fastmcp-slim/3.nix b/pkgs/development/python-modules/fastmcp-slim/3.nix
new file mode 100644
index 000000000000..31a9418a432e
--- /dev/null
+++ b/pkgs/development/python-modules/fastmcp-slim/3.nix
@@ -0,0 +1,183 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchpatch,
+  pythonAtLeast,
+  fastmcp_3,
+
+  # build-system
+  hatchling,
+  uv-dynamic-versioning,
+
+  # dependencies
+  anthropic,
+  authlib,
+  azure-identity,
+  cyclopts,
+  exceptiongroup,
+  google-genai,
+  griffelib,
+  httpx,
+  joserfc,
+  jsonref,
+  jsonschema-path,
+  mcp,
+  openai,
+  openapi-pydantic,
+  opentelemetry-api,
+  packaging,
+  platformdirs,
+  py-key-value-aio,
+  pydantic,
+  pydantic-monty,
+  pydantic-settings,
+  pydocket,
+  pyjwt,
+  pyperclip,
+  python-dotenv,
+  python-multipart,
+  pyyaml,
+  rich,
+  starlette,
+  typing-extensions,
+  uncalled-for,
+  uvicorn,
+  watchfiles,
+  websockets,
+
+  # tests
+  anyio,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "fastmcp-slim";
+  inherit (fastmcp_3) version src;
+  sourceRoot = "${finalAttrs.src.name}/fastmcp_slim";
+  pyproject = true;
+
+  patches = [
+    # Fix python 3.14 compatibility (https://github.com/PrefectHQ/fastmcp/pull/4796)
+    # TODO: remove when updating to the next release
+    (fetchpatch {
+      url = "https://github.com/PrefectHQ/fastmcp/commit/6be0ac8e15d35ff8f5121266855bc34c1158c9a1.patch";
+      includes = [ "fastmcp/tools/function_tool.py" ];
+      stripLen = 1;
+      hash = "sha256-zAWIPAH7q9pIOmqWIup5DIDpVk1hOEDxdqQt7QuU8oI=";
+    })
+  ];
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
+    platformdirs
+    pydantic
+    pydantic-settings
+    python-dotenv
+    rich
+    typing-extensions
+  ]
+  ++ pydantic.optional-dependencies.email;
+
+  optional-dependencies = {
+    anthropic = [ anthropic ];
+    apps = [
+      # unpackaged prefab-ui
+    ];
+    azure = [
+      azure-identity
+      pyjwt
+    ];
+    client = [
+      authlib
+      py-key-value-aio
+    ]
+    ++ finalAttrs.passthru.optional-dependencies.mcp
+    ++ py-key-value-aio.optional-dependencies.filetree
+    ++ py-key-value-aio.optional-dependencies.keyring
+    ++ py-key-value-aio.optional-dependencies.memory;
+    code-mode = [ pydantic-monty ];
+    gemini = [
+      google-genai
+      jsonref
+    ];
+    mcp = [
+      exceptiongroup
+      httpx
+      mcp
+      opentelemetry-api
+      starlette
+    ];
+    openai = [ openai ];
+    server = [
+      authlib
+      cyclopts
+      griffelib
+      joserfc
+      jsonref
+      jsonschema-path
+      openapi-pydantic
+      packaging
+      py-key-value-aio
+      pyperclip
+      python-multipart
+      pyyaml
+      uncalled-for
+      uvicorn
+      watchfiles
+      websockets
+    ]
+    ++ finalAttrs.passthru.optional-dependencies.mcp
+    ++ py-key-value-aio.optional-dependencies.filetree
+    ++ py-key-value-aio.optional-dependencies.keyring
+    ++ py-key-value-aio.optional-dependencies.memory;
+    tasks = [
+      pydocket
+    ];
+  };
+
+  pythonImportsCheck = [ "fastmcp" ];
+
+  nativeInstallCheckInputs = [
+    anyio
+    griffelib
+    jsonref
+    mcp
+  ];
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    cd "$TMPDIR"
+    python - <<'PY'
+    from functools import partial
+
+    from fastmcp.tools.function_tool import _resolve_param_hints
+
+    class Item:
+        pass
+
+    async def base(prefix: str, items: list[Item]) -> str:
+        return prefix
+
+    hints = _resolve_param_hints(partial(base, "bound"))
+    assert hints["items"] == list[Item]
+    assert "prefix" not in hints
+    PY
+
+    runHook postInstallCheck
+  '';
+
+  # upstream tests are done in fastmcp package
+  doCheck = pythonAtLeast "3.14";
+
+  meta = {
+    broken = lib.versionAtLeast mcp.version "2";
+    description = "Dependency-slim FastMCP package";
+    changelog = "https://github.com/jlowin/fastmcp/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/PrefectHQ/fastmcp/tree/main/fastmcp_slim";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/development/python-modules/fastmcp-slim/default.nix b/pkgs/development/python-modules/fastmcp-slim/default.nix
index 1ee2fe6862af..c1d9f1a6d972 100644
--- a/pkgs/development/python-modules/fastmcp-slim/default.nix
+++ b/pkgs/development/python-modules/fastmcp-slim/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  fetchpatch,
   pythonAtLeast,
   fastmcp,
 
@@ -13,15 +12,17 @@
   anthropic,
   authlib,
   azure-identity,
+  certifi,
   cyclopts,
   exceptiongroup,
   google-genai,
   griffelib,
-  httpx,
+  httpx2,
   joserfc,
   jsonref,
   jsonschema-path,
   mcp,
+  mcp-types,
   openai,
   openapi-pydantic,
   opentelemetry-api,
@@ -29,9 +30,8 @@
   platformdirs,
   py-key-value-aio,
   pydantic,
-  pydantic-monty,
+  pydantic-monty_1,
   pydantic-settings,
-  pydocket,
   pyjwt,
   pyperclip,
   python-dotenv,
@@ -53,24 +53,20 @@ buildPythonPackage (finalAttrs: {
   inherit (fastmcp) version src;
   sourceRoot = "${finalAttrs.src.name}/fastmcp_slim";
   pyproject = true;
-
-  patches = [
-    # Fix python 3.14 compatibility (https://github.com/PrefectHQ/fastmcp/pull/4796)
-    # TODO: remove when updating to the next release
-    (fetchpatch {
-      url = "https://github.com/PrefectHQ/fastmcp/commit/6be0ac8e15d35ff8f5121266855bc34c1158c9a1.patch";
-      includes = [ "fastmcp/tools/function_tool.py" ];
-      stripLen = 1;
-      hash = "sha256-zAWIPAH7q9pIOmqWIup5DIDpVk1hOEDxdqQt7QuU8oI=";
-    })
-  ];
+  __structuredAttrs = true;
 
   build-system = [
     hatchling
     uv-dynamic-versioning
   ];
 
+  pythonRelaxDeps = [
+    # The `>=2026.10.19` floor is about the bundled CA list, but nixpkgs' certifi
+    # links to the `cacert` bundle instead
+    "certifi"
+  ];
   dependencies = [
+    mcp-types
     platformdirs
     pydantic
     pydantic-settings
@@ -81,12 +77,16 @@ buildPythonPackage (finalAttrs: {
   ++ pydantic.optional-dependencies.email;
 
   optional-dependencies = {
-    anthropic = [ anthropic ];
+    anthropic = [
+      anthropic
+      certifi
+    ];
     apps = [
       # unpackaged prefab-ui
     ];
     azure = [
       azure-identity
+      certifi
       pyjwt
     ];
     client = [
@@ -95,23 +95,27 @@ buildPythonPackage (finalAttrs: {
     ]
     ++ finalAttrs.passthru.optional-dependencies.mcp
     ++ py-key-value-aio.optional-dependencies.filetree
-    ++ py-key-value-aio.optional-dependencies.keyring
     ++ py-key-value-aio.optional-dependencies.memory;
-    code-mode = [ pydantic-monty ];
+    code-mode = [ pydantic-monty_1 ];
     gemini = [
+      certifi
       google-genai
       jsonref
     ];
     mcp = [
       exceptiongroup
-      httpx
+      httpx2
       mcp
       opentelemetry-api
       starlette
     ];
-    openai = [ openai ];
+    openai = [
+      certifi
+      openai
+    ];
     server = [
       authlib
+      certifi
       cyclopts
       griffelib
       joserfc
@@ -130,13 +134,14 @@ buildPythonPackage (finalAttrs: {
     ]
     ++ finalAttrs.passthru.optional-dependencies.mcp
     ++ py-key-value-aio.optional-dependencies.filetree
-    ++ py-key-value-aio.optional-dependencies.keyring
     ++ py-key-value-aio.optional-dependencies.memory;
-    tasks = [
-      pydocket
-    ];
   };
 
+  # Without the `server` extra, this CLI only errors out. The working one is provided by `fastmcp`
+  postInstall = ''
+    rm -r $out/bin
+  '';
+
   pythonImportsCheck = [ "fastmcp" ];
 
   nativeInstallCheckInputs = [
@@ -173,9 +178,8 @@ buildPythonPackage (finalAttrs: {
   doCheck = pythonAtLeast "3.14";
 
   meta = {
-    broken = lib.versionAtLeast mcp.version "2";
     description = "Dependency-slim FastMCP package";
-    changelog = "https://github.com/jlowin/fastmcp/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/PrefectHQ/fastmcp/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://github.com/PrefectHQ/fastmcp/tree/main/fastmcp_slim";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
diff --git a/pkgs/development/python-modules/fastmcp-tasks/default.nix b/pkgs/development/python-modules/fastmcp-tasks/default.nix
new file mode 100644
index 000000000000..7ef264be13e7
--- /dev/null
+++ b/pkgs/development/python-modules/fastmcp-tasks/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fastmcp,
+
+  # build-system
+  hatchling,
+  uv-dynamic-versioning,
+
+  # dependencies
+  cryptography,
+  fastmcp-slim,
+  pydocket,
+  redis,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fastmcp-tasks";
+  inherit (fastmcp) version src;
+  sourceRoot = "${finalAttrs.src.name}/fastmcp_tasks";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  pythonRelaxDeps = [
+    # Upstream excludes 8.1.0 until https://github.com/redis/redis-py/pull/4260 is released
+    "redis"
+  ];
+  dependencies = [
+    cryptography
+    fastmcp-slim
+    pydocket
+    redis
+  ]
+  ++ fastmcp-slim.optional-dependencies.server;
+
+  pythonImportsCheck = [ "fastmcp_tasks" ];
+
+  # upstream tests are done in the fastmcp package
+  doCheck = false;
+
+  meta = {
+    description = "Background task execution for FastMCP servers";
+    changelog = "https://github.com/PrefectHQ/fastmcp/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/PrefectHQ/fastmcp/tree/main/fastmcp_tasks";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/development/python-modules/fastmcp/3.nix b/pkgs/development/python-modules/fastmcp/3.nix
new file mode 100644
index 000000000000..fb8a241bd8cc
--- /dev/null
+++ b/pkgs/development/python-modules/fastmcp/3.nix
@@ -0,0 +1,174 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  writableTmpDirAsHomeHook,
+
+  # build-system
+  hatchling,
+  uv-dynamic-versioning,
+
+  # dependencies
+  fastmcp-slim_3,
+
+  # tests
+  dirty-equals,
+  fastapi,
+  inline-snapshot,
+  opentelemetry-sdk,
+  psutil,
+  pytest-asyncio,
+  pytest-examples,
+  pytest-httpx,
+  pytest-rerunfailures,
+  pytest-timeout,
+  pytest-xdist,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fastmcp";
+  version = "3.4.7";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "PrefectHQ";
+    repo = "fastmcp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EysVbtFbop5ENupc9T5EmtUSZ8osVtQSzpwa6rea/OQ=";
+  };
+
+  patches = [
+    # Fix python 3.14 compatibility (https://github.com/PrefectHQ/fastmcp/pull/4796)
+    # TODO: remove when updating to the next release
+    (fetchpatch {
+      url = "https://github.com/PrefectHQ/fastmcp/commit/6be0ac8e15d35ff8f5121266855bc34c1158c9a1.patch";
+      includes = [ "fastmcp_slim/fastmcp/tools/function_tool.py" ];
+      hash = "sha256-7N86b5sslWLgoB2dS2Xh3JfZX3oTHeXfeSJOaWKI5b0=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "timeout = 5" "timeout = 50"
+  '';
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
+    fastmcp-slim_3
+  ]
+  ++ fastmcp-slim_3.optional-dependencies.client
+  ++ fastmcp-slim_3.optional-dependencies.server;
+
+  optional-dependencies = {
+    anthropic = fastmcp-slim_3.optional-dependencies.anthropic;
+    apps = fastmcp-slim_3.optional-dependencies.apps;
+    azure = fastmcp-slim_3.optional-dependencies.azure;
+    code-mode = fastmcp-slim_3.optional-dependencies.code-mode;
+    gemini = fastmcp-slim_3.optional-dependencies.gemini;
+    openai = fastmcp-slim_3.optional-dependencies.openai;
+    tasks = fastmcp-slim_3.optional-dependencies.tasks;
+  };
+
+  pythonImportsCheck = [ "fastmcp" ];
+
+  nativeCheckInputs = [
+    dirty-equals
+    fastapi
+    inline-snapshot
+    opentelemetry-sdk
+    psutil
+    pytest-asyncio
+    pytest-examples
+    pytest-httpx
+    pytest-rerunfailures
+    pytest-timeout
+    pytest-xdist
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.anthropic
+  ++ finalAttrs.passthru.optional-dependencies.apps
+  ++ finalAttrs.passthru.optional-dependencies.azure
+  ++ finalAttrs.passthru.optional-dependencies.code-mode
+  ++ finalAttrs.passthru.optional-dependencies.gemini
+  ++ finalAttrs.passthru.optional-dependencies.openai
+  ++ finalAttrs.passthru.optional-dependencies.tasks
+  ++ inline-snapshot.optional-dependencies.dirty-equals;
+
+  disabledTests = [
+    # requires internet
+    "test_github_api_schema_performance"
+
+    # RuntimeError: Client failed to connect: Connection closed
+    "test_single_server_config_include_tags_filtering"
+    "test_run_mcp_config"
+
+    # requires uv
+    "test_uv_transport"
+    "test_uv_transport_module"
+
+    # Hang forever
+    "test_nested_streamable_http_server_resolves_correctly"
+
+    # Requires prefab-ui (optional dependency)
+    # https://github.com/NixOS/nixpkgs/pull/510123 adds the prefab-ui package.
+    "TestPrefabAppConfig"
+    "test_doc_examples_quality"
+    "test_run_dev_apps_with_host"
+    "test_run_dev_apps_log_panel_propagation"
+
+    # AssertionError: assert 'INFO' == 'DEBUG'
+    "test_temporary_settings"
+
+    # Subprocess-based multi-client tests fail in sandbox
+    "test_multi_client"
+    "test_multi_server"
+    "test_server_starts_without_auth"
+    "test_canonical_multi_client_with_transforms"
+
+    # Server startup is flaky when the suite runs with pytest-xdist
+    "test_unauthorized_access"
+
+    # Timing-sensitive and flaky
+    "test_medium_schema_performance"
+    "test_rate_limiting_recovery_over_time"
+    "test_rate_limiting_with_different_operations"
+    "test_timeout"
+
+    # RuntimeError: Attempted to exit a cancel scope that isn't the current tasks's current cancel scope
+    "test_stateful_proxy"
+    "test_concurrent_log_requests_no_mixing"
+    "test_multi_proxies_no_mixing"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+    # floating point error
+    "test_index_retrieval[float32-quantization1-1-metric0-3]"
+  ];
+
+  disabledTestPaths = [
+    # Requires prefab-ui (optional dependency)
+    "tests/apps"
+    "tests/test_apps_prefab.py"
+    "tests/test_fastmcp_app.py"
+    # Subprocess crash recovery tests are flaky in sandbox
+    "tests/client/test_stdio.py"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Fast, Pythonic way to build MCP servers and clients";
+    changelog = "https://github.com/PrefectHQ/fastmcp/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/PrefectHQ/fastmcp";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index 72e8cad889ec..202ccd4c9374 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
+  python,
   writableTmpDirAsHomeHook,
 
   # build-system
@@ -12,6 +12,7 @@
 
   # dependencies
   fastmcp-slim,
+  fastmcp-tasks,
 
   # tests
   dirty-equals,
@@ -21,16 +22,16 @@
   psutil,
   pytest-asyncio,
   pytest-examples,
-  pytest-httpx,
   pytest-rerunfailures,
   pytest-timeout,
   pytest-xdist,
   pytestCheckHook,
+  versionCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "fastmcp";
-  version = "3.4.7";
+  version = "4.1.6";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -38,19 +39,9 @@ buildPythonPackage (finalAttrs: {
     owner = "PrefectHQ";
     repo = "fastmcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EysVbtFbop5ENupc9T5EmtUSZ8osVtQSzpwa6rea/OQ=";
+    hash = "sha256-FzJkoFfmbgS/XQn+5JjegcrqMF7jTy8Wnq6jHcrCZK8=";
   };
 
-  patches = [
-    # Fix python 3.14 compatibility (https://github.com/PrefectHQ/fastmcp/pull/4796)
-    # TODO: remove when updating to the next release
-    (fetchpatch {
-      url = "https://github.com/PrefectHQ/fastmcp/commit/6be0ac8e15d35ff8f5121266855bc34c1158c9a1.patch";
-      includes = [ "fastmcp_slim/fastmcp/tools/function_tool.py" ];
-      hash = "sha256-7N86b5sslWLgoB2dS2Xh3JfZX3oTHeXfeSJOaWKI5b0=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "timeout = 5" "timeout = 50"
@@ -74,9 +65,22 @@ buildPythonPackage (finalAttrs: {
     code-mode = fastmcp-slim.optional-dependencies.code-mode;
     gemini = fastmcp-slim.optional-dependencies.gemini;
     openai = fastmcp-slim.optional-dependencies.openai;
-    tasks = fastmcp-slim.optional-dependencies.tasks;
+    tasks = [ fastmcp-tasks ];
   };
 
+  # Upstream declares the `fastmcp` script in fastmcp-slim, but the CLI needs its `server` extra.
+  # Install it here so that it gets wrapped with all of the required dependencies.
+  postInstall = ''
+    mkdir -p $out/bin
+    cat > $out/bin/fastmcp <<EOF
+    #!${python.interpreter}
+    import sys
+    from fastmcp.cli import app
+    sys.exit(app())
+    EOF
+    chmod +x $out/bin/fastmcp
+  '';
+
   pythonImportsCheck = [ "fastmcp" ];
 
   nativeCheckInputs = [
@@ -87,11 +91,11 @@ buildPythonPackage (finalAttrs: {
     psutil
     pytest-asyncio
     pytest-examples
-    pytest-httpx
     pytest-rerunfailures
     pytest-timeout
     pytest-xdist
     pytestCheckHook
+    versionCheckHook
     writableTmpDirAsHomeHook
   ]
   ++ finalAttrs.passthru.optional-dependencies.anthropic
@@ -103,36 +107,43 @@ buildPythonPackage (finalAttrs: {
   ++ finalAttrs.passthru.optional-dependencies.tasks
   ++ inline-snapshot.optional-dependencies.dirty-equals;
 
+  # Some tests spawn the `fastmcp` CLI
+  preCheck = ''
+    export PATH="$out/bin:$PATH"
+  '';
+
   disabledTests = [
-    # requires internet
+    # Requires internet access
     "test_github_api_schema_performance"
 
-    # RuntimeError: Client failed to connect: Connection closed
-    "test_single_server_config_include_tags_filtering"
-    "test_run_mcp_config"
-
-    # requires uv
+    # Requires uv
     "test_uv_transport"
     "test_uv_transport_module"
 
-    # Hang forever
-    "test_nested_streamable_http_server_resolves_correctly"
-
     # Requires prefab-ui (optional dependency)
     # https://github.com/NixOS/nixpkgs/pull/510123 adds the prefab-ui package.
+    "TestPickerForm"
     "TestPrefabAppConfig"
     "test_doc_examples_quality"
-    "test_run_dev_apps_with_host"
     "test_run_dev_apps_log_panel_propagation"
+    "test_run_dev_apps_with_host"
 
     # AssertionError: assert 'INFO' == 'DEBUG'
     "test_temporary_settings"
 
-    # Subprocess-based multi-client tests fail in sandbox
+    # Spawning servers from an MCP config file does not work in the sandbox
+    "test_run_mcp_config"
+    "test_single_server_config_include_tags_filtering"
+
+    # Subprocess-based multi-client tests fail in the sandbox
+    "test_canonical_multi_client_with_transforms"
     "test_multi_client"
-    "test_multi_server"
     "test_server_starts_without_auth"
-    "test_canonical_multi_client_with_transforms"
+
+    # Unlike the rest of the module, these spawn a server that does a real
+    # `import fastmcp`, and `stdio_client` does not forward PYTHONPATH to it
+    "TestLogFile"
+    "test_stdio_advertises_list_changed_for_all_components"
 
     # Server startup is flaky when the suite runs with pytest-xdist
     "test_unauthorized_access"
@@ -151,10 +162,9 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # Requires prefab-ui (optional dependency)
     "tests/apps"
+    "tests/server/test_session_scope.py"
     "tests/test_apps_prefab.py"
     "tests/test_fastmcp_app.py"
-    # Subprocess crash recovery tests are flaky in sandbox
-    "tests/client/test_stdio.py"
   ];
 
   __darwinAllowLocalNetworking = true;
@@ -165,5 +175,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/PrefectHQ/fastmcp";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "fastmcp";
   };
 })
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aae2acb7dda8..df0176f232bb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6042,6 +6042,12 @@ self: super: with self; {
 
   fastmcp-slim = callPackage ../development/python-modules/fastmcp-slim { };
 
+  fastmcp-slim_3 = callPackage ../development/python-modules/fastmcp-slim/3.nix { };
+
+  fastmcp-tasks = callPackage ../development/python-modules/fastmcp-tasks { };
+
+  fastmcp_3 = callPackage ../development/python-modules/fastmcp/3.nix { };
+
   fastmri = callPackage ../development/python-modules/fastmri { };
 
   fastnlo-toolkit = toPythonModule (
