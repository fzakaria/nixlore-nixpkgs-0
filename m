From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] cai: fix mcp compatibility
Date: Thu, 05 Nov 2026 03:09:35 +0000
Message-ID: <583437.patch.76438a29f038@nixpkgs.nixlore.dev>
In-Reply-To: <583437@nixpkgs.nixlore.dev>
References: <583437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583437/commits/76438a29f03882b1711d115515bf1a764b117a5c
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode, claude-opus-5-5
---
 pkgs/by-name/ca/cai/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cai/package.nix b/pkgs/by-name/ca/cai/package.nix
index 2bc457a2ccfd..2a303ef1e086 100644
--- a/pkgs/by-name/ca/cai/package.nix
+++ b/pkgs/by-name/ca/cai/package.nix
@@ -6,7 +6,15 @@
   writableTmpDirAsHomeHook,
 }:
 
-python3Packages.buildPythonApplication (finalAttrs: {
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      # Necessary until cai works with mcp 2.x
+      mcp = final.mcp_1;
+    }
+  );
+in
+pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "cai";
   version = "1.1.5-unstable-2026-06-05";
   pyproject = true;
@@ -29,9 +37,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [ "openai" ];
 
-  build-system = with python3Packages; [ hatchling ];
+  build-system = with pythonPackages; [ hatchling ];
 
-  dependencies = with python3Packages; [
+  dependencies = with pythonPackages; [
     cryptography
     curl-cffi
     dnspython
@@ -70,7 +78,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     websockets
   ];
 
-  nativeInstallCheckInputs = with python3Packages; [
+  nativeInstallCheckInputs = with pythonPackages; [
     inline-snapshot
     litellm
     pytest-asyncio
