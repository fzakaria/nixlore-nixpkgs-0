From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] adscan: fix mcp compatibility
Date: Thu, 05 Nov 2026 03:09:34 +0000
Message-ID: <583437.patch.461211e2bf9f@nixpkgs.nixlore.dev>
In-Reply-To: <583437@nixpkgs.nixlore.dev>
References: <583437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583437/commits/461211e2bf9f45fccbb2879078df9b64e1619547
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode, claude-opus-5-5
---
 pkgs/by-name/ad/adscan/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adscan/package.nix b/pkgs/by-name/ad/adscan/package.nix
index 543e8f596f6b..f45f2beae855 100644
--- a/pkgs/by-name/ad/adscan/package.nix
+++ b/pkgs/by-name/ad/adscan/package.nix
@@ -5,7 +5,15 @@
   nix-update-script,
 }:
 
-python3Packages.buildPythonApplication (finalAttrs: {
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      # Necessary until posthog works with mcp 2.x
+      mcp = final.mcp_1;
+    }
+  );
+in
+pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "adscan";
   version = "13.2.0";
   pyproject = true;
@@ -21,9 +29,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [ "credsweeper" ];
 
-  build-system = with python3Packages; [ setuptools ];
+  build-system = with pythonPackages; [ setuptools ];
 
-  dependencies = with python3Packages; [
+  dependencies = with pythonPackages; [
     aardwolf
     aiosmb
     badldap
