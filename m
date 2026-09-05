From: "James Brink" <brink.james@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.fastmcp-tasks: init at 4.0.2
Date: Sat, 05 Sep 2026 04:19:27 +0000
Message-ID: <560102.patch.f67bc5b86d07@nixpkgs.nixlore.dev>
In-Reply-To: <560102@nixpkgs.nixlore.dev>
References: <560102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560102/commits/f67bc5b86d077dc7f1facdb2a5f847720ec376e3
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Background task execution for FastMCP servers, split out of fastmcp-slim
in FastMCP 4.0. Built from the fastmcp source tree like fastmcp-slim;
fastmcp's tasks extra and test suite use it.
---
 .../python-modules/fastmcp-tasks/default.nix  | 46 +++++++++++++++++++
 .../python-modules/fastmcp/default.nix        |  7 ++-
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 54 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/fastmcp-tasks/default.nix

diff --git a/pkgs/development/python-modules/fastmcp-tasks/default.nix b/pkgs/development/python-modules/fastmcp-tasks/default.nix
new file mode 100644
index 000000000000..96387cb262de
--- /dev/null
+++ b/pkgs/development/python-modules/fastmcp-tasks/default.nix
@@ -0,0 +1,46 @@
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
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fastmcp-tasks";
+  inherit (fastmcp) version src;
+  sourceRoot = "${finalAttrs.src.name}/fastmcp_tasks";
+  pyproject = true;
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
+    cryptography
+    fastmcp-slim
+    pydocket
+  ]
+  ++ fastmcp-slim.optional-dependencies.server;
+
+  pythonImportsCheck = [ "fastmcp_tasks" ];
+
+  # upstream tests are done in fastmcp package
+  doCheck = false;
+
+  meta = {
+    description = "Background task execution for FastMCP servers via the MCP tasks extension";
+    changelog = "https://github.com/PrefectHQ/fastmcp/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/PrefectHQ/fastmcp/tree/main/fastmcp_tasks";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index ffcee8a5a384..0c6f04d1c048 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -11,6 +11,7 @@
 
   # dependencies
   fastmcp-slim,
+  fastmcp-tasks,
 
   # tests
   dirty-equals,
@@ -63,7 +64,7 @@ buildPythonPackage (finalAttrs: {
     code-mode = fastmcp-slim.optional-dependencies.code-mode;
     gemini = fastmcp-slim.optional-dependencies.gemini;
     openai = fastmcp-slim.optional-dependencies.openai;
-    # tasks = [ fastmcp-tasks ]; # unpackaged (split out of fastmcp-slim in 4.0)
+    tasks = [ fastmcp-tasks ];
   };
 
   pythonImportsCheck = [ "fastmcp" ];
@@ -89,6 +90,7 @@ buildPythonPackage (finalAttrs: {
   ++ finalAttrs.passthru.optional-dependencies.code-mode
   ++ finalAttrs.passthru.optional-dependencies.gemini
   ++ finalAttrs.passthru.optional-dependencies.openai
+  ++ finalAttrs.passthru.optional-dependencies.tasks
   ++ inline-snapshot.optional-dependencies.dirty-equals;
 
   disabledTests = [
@@ -116,6 +118,9 @@ buildPythonPackage (finalAttrs: {
     # AssertionError: assert 'INFO' == 'DEBUG'
     "test_temporary_settings"
 
+    # Upstream pins pydantic-monty==0.0.18; error propagation differs on 0.0.17
+    "test_code_mode_monty_call_tool_errors_are_catchable"
+
     # Subprocess-based multi-client tests fail in sandbox
     "test_multi_client"
     "test_multi_server"
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 19c2317c5fc6..a1558132d50f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5944,6 +5944,8 @@ self: super: with self; {
 
   fastmcp-slim = callPackage ../development/python-modules/fastmcp-slim { };
 
+  fastmcp-tasks = callPackage ../development/python-modules/fastmcp-tasks { };
+
   fastmri = callPackage ../development/python-modules/fastmri { };
 
   fastnlo-toolkit = toPythonModule (
