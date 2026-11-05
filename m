From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] powerview: fix mcp compatibility
Date: Thu, 05 Nov 2026 03:09:44 +0000
Message-ID: <583437.patch.3a48c2b0156e@nixpkgs.nixlore.dev>
In-Reply-To: <583437@nixpkgs.nixlore.dev>
References: <583437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583437/commits/3a48c2b0156e21d8780806f6658a9a0f64a70367
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode, claude-opus-5-5
---
 pkgs/by-name/po/powerview/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/po/powerview/package.nix b/pkgs/by-name/po/powerview/package.nix
index 22d1cb633b40..4410ea06372d 100644
--- a/pkgs/by-name/po/powerview/package.nix
+++ b/pkgs/by-name/po/powerview/package.nix
@@ -1,10 +1,18 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      # Necessary until fastmcp works with mcp 2.x
+      mcp = final.mcp_1;
+    }
+  );
+in
+pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "powerview";
   version = "2026.2.1";
   pyproject = true;
@@ -24,9 +32,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [ "chardet" ];
 
-  build-system = with python3.pkgs; [ setuptools ];
+  build-system = with pythonPackages; [ setuptools ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with pythonPackages; [
     chardet
     dnspython
     dsinternals
@@ -43,7 +51,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     validators
   ];
 
-  optional-dependencies = with python3.pkgs; {
+  optional-dependencies = with pythonPackages; {
     mcp = [
       mcp
     ];
