From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] hindsight-api-slim: fix mcp compatibility
Date: Thu, 05 Nov 2026 03:09:38 +0000
Message-ID: <583437.patch.c7569db4a652@nixpkgs.nixlore.dev>
In-Reply-To: <583437@nixpkgs.nixlore.dev>
References: <583437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583437/commits/c7569db4a652267e30f124d171d4c6b1fe536ce6
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode, claude-opus-5-5
---
 pkgs/by-name/hi/hindsight-api-slim/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/hindsight-api-slim/package.nix b/pkgs/by-name/hi/hindsight-api-slim/package.nix
index bbc82c4d579d..2790daaf04ba 100644
--- a/pkgs/by-name/hi/hindsight-api-slim/package.nix
+++ b/pkgs/by-name/hi/hindsight-api-slim/package.nix
@@ -5,7 +5,15 @@
   nix-update-script,
 }:
 
-python3Packages.buildPythonApplication (finalAttrs: {
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      # Necessary until fastmcp works with mcp 2.x
+      mcp = final.mcp_1;
+    }
+  );
+in
+pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "hindsight-api-slim";
   version = "1.1.0";
   pyproject = true;
@@ -20,7 +28,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/hindsight-api-slim";
 
-  build-system = with python3Packages; [ hatchling ];
+  build-system = with pythonPackages; [ hatchling ];
 
   pythonRemoveDeps = [
     # Not packaged in nixpkgs, and only used by the optional Copilot LLM provider
@@ -39,7 +47,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   dependencies =
-    with python3Packages;
+    with pythonPackages;
     [
       aiohttp
       alembic
