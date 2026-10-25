From: "squat" <lserven@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-proxy: use mcp_1
Date: Sun, 25 Oct 2026 16:16:07 +0000
Message-ID: <578877.patch.bc0fdd1e2b3f@nixpkgs.nixlore.dev>
In-Reply-To: <578877@nixpkgs.nixlore.dev>
References: <578877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578877/commits/bc0fdd1e2b3f808acbf11d32b1842837f1c52d4b
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mcp-proxy fails to build since the bump to mcp v2 in #575004.

Signed-off-by: squat <lserven@gmail.com>
---
 pkgs/by-name/mc/mcp-proxy/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-proxy/package.nix b/pkgs/by-name/mc/mcp-proxy/package.nix
index 94f800f2c931..34039b3e503a 100644
--- a/pkgs/by-name/mc/mcp-proxy/package.nix
+++ b/pkgs/by-name/mc/mcp-proxy/package.nix
@@ -4,7 +4,15 @@
   fetchFromGitHub,
   versionCheckHook,
 }:
-python3Packages.buildPythonApplication (finalAttrs: {
+
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      mcp = final.mcp_1;
+    }
+  );
+in
+pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mcp-proxy";
   version = "0.13.0";
 
@@ -17,9 +25,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pyproject = true;
 
-  build-system = [ python3Packages.setuptools ];
+  build-system = [ pythonPackages.setuptools ];
 
-  dependencies = with python3Packages; [
+  dependencies = with pythonPackages; [
     httpx-auth
     mcp
     uvicorn
@@ -29,7 +37,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
 
-  nativeCheckInputs = with python3Packages; [
+  nativeCheckInputs = with pythonPackages; [
     pytestCheckHook
     pytest-asyncio
   ];
