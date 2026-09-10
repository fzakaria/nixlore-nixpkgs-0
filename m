From: "remix7531" <131352678+remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lean-lsp-mcp: run the Lean-free tests, check --version
Date: Thu, 10 Sep 2026 19:42:04 +0000
Message-ID: <561984.patch.cf1c028ba3a9@nixpkgs.nixlore.dev>
In-Reply-To: <561984@nixpkgs.nixlore.dev>
References: <561984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561984/commits/cf1c028ba3a90d1de241e3b295b70e5116850e16
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests/unit and two of the top-level files need no Lean toolchain.
versionCheckHook covers what they do not: that the installed wrapper
script actually runs.
---
 pkgs/by-name/le/lean-lsp-mcp/package.nix | 25 ++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lean-lsp-mcp/package.nix b/pkgs/by-name/le/lean-lsp-mcp/package.nix
index 01cbb1fd21af..3b8e633867bc 100644
--- a/pkgs/by-name/le/lean-lsp-mcp/package.nix
+++ b/pkgs/by-name/le/lean-lsp-mcp/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -29,14 +30,34 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [ "mcp" ];
 
-  # Tests require a real Lean toolchain
-  doCheck = false;
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  # The rest of tests/ builds a real Lean project through the test_project_path
+  # fixture in tests/conftest.py; these three do not.
+  enabledTestPaths = [
+    "tests/unit"
+    "tests/test_error_handling.py"
+    "tests/test_transport_disconnect.py"
+  ];
+
+  # Both build loogle into the real user cache; they skip today only because
+  # git and lake are absent from the sandbox.
+  disabledTests = [
+    "TestLoogleInstall"
+    "TestLoogleQuery"
+  ];
 
   pythonImportsCheck = [ "lean_lsp_mcp" ];
 
   meta = {
     description = "MCP server for the Lean theorem prover via the Lean LSP";
     homepage = "https://github.com/oOo0oOo/lean-lsp-mcp";
+    changelog = "https://github.com/oOo0oOo/lean-lsp-mcp/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ remix7531 ];
     mainProgram = "lean-lsp-mcp";
