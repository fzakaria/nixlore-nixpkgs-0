From: =?utf-8?b?QmrDuHJuIEEuIEFuZGVyc2Vu?= <polybjorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-vibe: use mcp_1
Date: Sun, 25 Oct 2026 09:55:17 +0000
Message-ID: <578726.patch.7ac0949ef61d@nixpkgs.nixlore.dev>
In-Reply-To: <578726@nixpkgs.nixlore.dev>
References: <578726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578726/commits/7ac0949ef61dade9770295a9a0aa1bbca857c803
X-GitHub-Login: polybjorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/mi/mistral-vibe/package.nix | 27 ++++++++++++++++--------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index e11b4e2d9253..e863d7fead4e 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -13,7 +13,16 @@
   writableTmpDirAsHomeHook,
 }:
 
-python3Packages.buildPythonApplication (finalAttrs: {
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      # Upstream pins mcp==1.28.1; v2's OAuthClientProvider subclasses httpx2.Auth,
+      # which httpx rejects as the auth of the MCP OAuth flow
+      mcp = final.mcp_1;
+    }
+  );
+in
+pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
   version = "3.0.1";
   pyproject = true;
@@ -73,7 +82,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = true;
   dependencies =
-    with python3Packages;
+    with pythonPackages;
     [
       agent-client-protocol
       annotated-types
@@ -180,13 +189,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
   nativeCheckInputs = [
     # vibe.core.agent_loop.TeleportError: Teleport requires git to be installed.
     gitMinimal
-    python3Packages.pyte
-    python3Packages.pytest-asyncio
-    python3Packages.pytest-textual-snapshot
-    python3Packages.pytest-xdist
-    python3Packages.pytestCheckHook
-    python3Packages.respx
-    python3Packages.tomlkit
+    pythonPackages.pyte
+    pythonPackages.pytest-asyncio
+    pythonPackages.pytest-textual-snapshot
+    pythonPackages.pytest-xdist
+    pythonPackages.pytestCheckHook
+    pythonPackages.respx
+    pythonPackages.tomlkit
     uv
     versionCheckHook
     writableTmpDirAsHomeHook
