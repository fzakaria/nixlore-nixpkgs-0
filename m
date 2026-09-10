From: "remix7531" <131352678+remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lean-lsp-mcp: declare the anyio and ripgrep runtime dependencies
Date: Thu, 10 Sep 2026 19:42:05 +0000
Message-ID: <561984.patch.8e692a2ceeb7@nixpkgs.nixlore.dev>
In-Reply-To: <561984@nixpkgs.nixlore.dev>
References: <561984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561984/commits/8e692a2ceeb771104d04d3427f6e885dff32b28d
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lean_local_search and lean_verify spawn `rg`, so without ripgrep on the
wrapper's PATH they return an install-ripgrep message rather than
results. anyio is imported at src/lean_lsp_mcp/__init__.py:7 and only
reached the closure because mcp propagates it.

Putting ripgrep in nativeCheckInputs too takes the suite from 271 passed
and 8 skipped to 275 and 3. It also exposes an upstream bug: unlike its
two siblings, test_lean_search_integration_mathlib_prefix_limit has no
`skipif(not MATHLIB_DIR.is_dir())`, so it searches a Mathlib that was
never downloaded.
---
 pkgs/by-name/le/lean-lsp-mcp/package.nix | 25 ++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/le/lean-lsp-mcp/package.nix b/pkgs/by-name/le/lean-lsp-mcp/package.nix
index 3b8e633867bc..3547a0cd7eae 100644
--- a/pkgs/by-name/le/lean-lsp-mcp/package.nix
+++ b/pkgs/by-name/le/lean-lsp-mcp/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  ripgrep,
   versionCheckHook,
 }:
 
@@ -22,6 +23,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
+    anyio
     leanclient
     mcp
     orjson
@@ -30,10 +32,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [ "mcp" ];
 
-  nativeCheckInputs = with python3Packages; [
+  # lean_local_search and lean_verify spawn `rg`.
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ ripgrep ])
+  ];
+
+  nativeCheckInputs = [
+    ripgrep
+  ]
+  ++ (with python3Packages; [
     pytestCheckHook
     pytest-asyncio
-  ];
+  ]);
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
@@ -45,11 +58,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "tests/test_transport_disconnect.py"
   ];
 
-  # Both build loogle into the real user cache; they skip today only because
-  # git and lake are absent from the sandbox.
   disabledTests = [
+    # These build loogle into the real user cache; they skip today only
+    # because git and lake are absent from the sandbox.
     "TestLoogleInstall"
     "TestLoogleQuery"
+    # Searches Mathlib but is missing the `skipif(not MATHLIB_DIR.is_dir())`
+    # that its two siblings in tests/unit/test_search_utils.py carry. Drop this
+    # once https://github.com/oOo0oOo/lean-lsp-mcp/pull/226 is in a release.
+    "test_lean_search_integration_mathlib_prefix_limit"
   ];
 
   pythonImportsCheck = [ "lean_lsp_mcp" ];
