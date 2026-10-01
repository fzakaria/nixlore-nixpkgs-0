From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mcp-types, python3Packages.mcp_2: init at 2.2.0
Date: Thu, 01 Oct 2026 00:47:41 +0000
Message-ID: <568831.patch.a4ae3930a81e@nixpkgs.nixlore.dev>
In-Reply-To: <568831@nixpkgs.nixlore.dev>
References: <568831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568831/commits/a4ae3930a81e5793778218e45c8a76fa2091c61d
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../python-modules/mcp-types/default.nix      |  43 ++++++
 pkgs/development/python-modules/mcp/2.nix     | 145 ++++++++++++++++++
 .../development/python-modules/mcp/common.nix |  11 ++
 .../python-modules/mcp/default.nix            |   9 +-
 pkgs/top-level/python-packages.nix            |   4 +
 5 files changed, 207 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/python-modules/mcp-types/default.nix
 create mode 100644 pkgs/development/python-modules/mcp/2.nix
 create mode 100644 pkgs/development/python-modules/mcp/common.nix

diff --git a/pkgs/development/python-modules/mcp-types/default.nix b/pkgs/development/python-modules/mcp-types/default.nix
new file mode 100644
index 000000000000..214ca8b36216
--- /dev/null
+++ b/pkgs/development/python-modules/mcp-types/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  mcp_2,
+
+  # build-system
+  hatchling,
+  uv-dynamic-versioning,
+
+  # dependencies
+  pydantic,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mcp-types";
+  inherit (mcp_2) version src;
+  pyproject = true;
+  __structuredAttrs = true;
+
+  sourceRoot = "${finalAttrs.src.name}/src/mcp-types";
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
+    pydantic
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "mcp_types" ];
+
+  # tested by mcp_2
+  doCheck = false;
+
+  meta = {
+    description = "Model Context Protocol wire types";
+    homepage = "https://github.com/modelcontextprotocol/python-sdk/tree/main/src/mcp-types";
+    inherit (mcp_2.meta) changelog license maintainers;
+  };
+})
diff --git a/pkgs/development/python-modules/mcp/2.nix b/pkgs/development/python-modules/mcp/2.nix
new file mode 100644
index 000000000000..a043609de6cc
--- /dev/null
+++ b/pkgs/development/python-modules/mcp/2.nix
@@ -0,0 +1,145 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+  uv-dynamic-versioning,
+
+  # dependencies
+  anyio,
+  httpx2,
+  jsonschema,
+  mcp-types,
+  opentelemetry-api,
+  pydantic,
+  pyjwt,
+  python-multipart,
+  sse-starlette,
+  starlette,
+  typing-extensions,
+  typing-inspection,
+  uvicorn,
+
+  # optional-dependencies
+  # cli
+  python-dotenv,
+  typer,
+  # rich
+  rich,
+
+  # tests
+  coverage,
+  dirty-equals,
+  griffelib,
+  inline-snapshot,
+  logfire,
+  opentelemetry-sdk,
+  pytest-asyncio,
+  pytest-examples,
+  pytest-xdist,
+  pytestCheckHook,
+  pyyaml,
+  trio,
+  zensical,
+}:
+
+let
+  common = import ./common.nix { inherit lib; };
+in
+buildPythonPackage (finalAttrs: {
+  pname = "mcp";
+  version = "2.2.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "modelcontextprotocol";
+    repo = "python-sdk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nnpNXnQiFSGx5KQBDXHCOH0wE3cznlmI6s7vtchcj3A=";
+  };
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
+    anyio
+    httpx2
+    jsonschema
+    mcp-types
+    opentelemetry-api
+    pydantic
+    pyjwt
+    python-multipart
+    sse-starlette
+    starlette
+    typing-extensions
+    typing-inspection
+    uvicorn
+  ]
+  ++ pyjwt.optional-dependencies.crypto;
+
+  optional-dependencies = {
+    cli = [
+      python-dotenv
+      typer
+    ];
+    rich = [
+      rich
+    ];
+  };
+
+  pythonImportsCheck = [ "mcp" ];
+
+  nativeCheckInputs = [
+    coverage
+    dirty-equals
+    griffelib
+    inline-snapshot
+    logfire
+    opentelemetry-sdk
+    pytest-asyncio
+    pytest-examples
+    pytest-xdist
+    pytestCheckHook
+    pyyaml
+    trio
+    zensical
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+
+  # tests import examples/stories
+  preCheck = ''
+    export PYTHONPATH="$PWD/examples:$PYTHONPATH"
+  '';
+
+  disabledTests = [
+    # spawned server doesn't inherit PYTHONPATH
+    "test_client_with_stdio_parameters_launches_the_server_as_a_subprocess"
+    "test_tool_call_and_notification_round_trip_over_a_stdio_subprocess"
+    "test_a_tool_spawned_childs_stdout_writes_never_reach_the_wire"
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
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = common.meta // {
+    changelog = "https://github.com/modelcontextprotocol/python-sdk/releases/tag/${finalAttrs.src.tag}";
+  };
+})
diff --git a/pkgs/development/python-modules/mcp/common.nix b/pkgs/development/python-modules/mcp/common.nix
new file mode 100644
index 000000000000..25a45816fec5
--- /dev/null
+++ b/pkgs/development/python-modules/mcp/common.nix
@@ -0,0 +1,11 @@
+{ lib }:
+{
+  meta = {
+    description = "Official Python SDK for Model Context Protocol servers and clients";
+    homepage = "https://github.com/modelcontextprotocol/python-sdk";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      bryanhonof
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index 4a6832f12731..044065644d35 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -40,6 +40,9 @@
   requests,
 }:
 
+let
+  common = import ./common.nix { inherit lib; };
+in
 buildPythonPackage (finalAttrs: {
   pname = "mcp";
   version = "1.29.0";
@@ -157,11 +160,7 @@ buildPythonPackage (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
-  meta = {
+  meta = common.meta // {
     changelog = "https://github.com/modelcontextprotocol/python-sdk/releases/tag/${finalAttrs.src.tag}";
-    description = "Official Python SDK for Model Context Protocol servers and clients";
-    homepage = "https://github.com/modelcontextprotocol/python-sdk";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ bryanhonof ];
   };
 })
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46aabeeefd87..0ab847cf38bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10648,6 +10648,10 @@ self: super: with self; {
 
   mcp = callPackage ../development/python-modules/mcp { };
 
+  mcp-types = callPackage ../development/python-modules/mcp-types { };
+
+  mcp_2 = callPackage ../development/python-modules/mcp/2.nix { };
+
   mcpadapt = callPackage ../development/python-modules/mcpadapt { };
 
   mcstatus = callPackage ../development/python-modules/mcstatus { };
