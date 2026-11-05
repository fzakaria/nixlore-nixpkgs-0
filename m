From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] mcp-reva: fix mcp compatibility
Date: Thu, 05 Nov 2026 03:09:40 +0000
Message-ID: <583437.patch.418e2c0545bd@nixpkgs.nixlore.dev>
In-Reply-To: <583437@nixpkgs.nixlore.dev>
References: <583437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583437/commits/418e2c0545bd7821d93ab35669498930df747783
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode, claude-opus-5-5
---
 pkgs/by-name/mc/mcp-reva/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-reva/package.nix b/pkgs/by-name/mc/mcp-reva/package.nix
index c4d5d2a3c5e1..0f0c38101a1d 100644
--- a/pkgs/by-name/mc/mcp-reva/package.nix
+++ b/pkgs/by-name/mc/mcp-reva/package.nix
@@ -4,7 +4,15 @@
   fetchFromGitHub,
 }:
 
-python3Packages.buildPythonApplication (finalAttrs: {
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      # Necessary until mcp-reva works with mcp 2.x
+      mcp = final.mcp_1;
+    }
+  );
+in
+pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mcp-reva";
   version = "7.3.1";
   pyproject = true;
@@ -21,12 +29,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # setuptools_scm derives the version from git tags, which the tarball lacks.
   env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
 
-  build-system = with python3Packages; [
+  build-system = with pythonPackages; [
     setuptools
     setuptools-scm
   ];
 
-  dependencies = with python3Packages; [
+  dependencies = with pythonPackages; [
     pyghidra
     mcp
     httpx
