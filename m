From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] pdf-mcp: fix mcp compatibility
Date: Thu, 05 Nov 2026 03:09:43 +0000
Message-ID: <583437.patch.1a7731090f51@nixpkgs.nixlore.dev>
In-Reply-To: <583437@nixpkgs.nixlore.dev>
References: <583437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583437/commits/1a7731090f510d7eaad37a3c013c136addfb67e2
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode, claude-opus-5-5
---
 pkgs/by-name/pd/pdf-mcp/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pd/pdf-mcp/package.nix b/pkgs/by-name/pd/pdf-mcp/package.nix
index 7c65c6f2044c..b2ddcbc8b1e2 100644
--- a/pkgs/by-name/pd/pdf-mcp/package.nix
+++ b/pkgs/by-name/pd/pdf-mcp/package.nix
@@ -6,7 +6,15 @@
   writableTmpDirAsHomeHook,
 }:
 
-python3Packages.buildPythonApplication rec {
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      # Necessary until fastmcp works with mcp 2.x
+      mcp = final.mcp_1;
+    }
+  );
+in
+pythonPackages.buildPythonApplication rec {
   pname = "pdf-mcp";
   version = "1.21.0";
   pyproject = true;
@@ -19,7 +27,7 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-/CuVdfkJkc95JkZZZMA5euvdysdPObRcww+zImhCY5M=";
   };
 
-  build-system = [ python3Packages.hatchling ];
+  build-system = [ pythonPackages.hatchling ];
 
   pythonRelaxDeps = [
     "click"
@@ -28,7 +36,7 @@ python3Packages.buildPythonApplication rec {
     "pydantic-settings"
   ];
 
-  dependencies = with python3Packages; [
+  dependencies = with pythonPackages; [
     click
     fastmcp
     httpx
@@ -55,7 +63,7 @@ python3Packages.buildPythonApplication rec {
     tesseract
     writableTmpDirAsHomeHook
   ]
-  ++ (with python3Packages; [
+  ++ (with pythonPackages; [
     pytestCheckHook
     pytest-asyncio
     pillow
