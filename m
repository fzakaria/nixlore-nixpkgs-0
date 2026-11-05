From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] mcp-clickhouse: fix mcp compatibility
Date: Thu, 05 Nov 2026 03:09:39 +0000
Message-ID: <583437.patch.48186a896747@nixpkgs.nixlore.dev>
In-Reply-To: <583437@nixpkgs.nixlore.dev>
References: <583437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583437/commits/48186a8967478f4a5fbe30b590efe547867cfa2c
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode, claude-opus-5-5
---
 pkgs/by-name/mc/mcp-clickhouse/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-clickhouse/package.nix b/pkgs/by-name/mc/mcp-clickhouse/package.nix
index 60a3e96fdb53..d58a76f43fbc 100644
--- a/pkgs/by-name/mc/mcp-clickhouse/package.nix
+++ b/pkgs/by-name/mc/mcp-clickhouse/package.nix
@@ -6,7 +6,15 @@
   nixosTests,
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
   pname = "mcp-clickhouse";
   version = "0.6.0";
   pyproject = true;
@@ -20,11 +28,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-IwtH6YWzMpLVKUt+62nwvOt91OklGlmi08VFIgi03X0=";
   };
 
-  build-system = with python3Packages; [
+  build-system = with pythonPackages; [
     hatchling
   ];
 
-  dependencies = with python3Packages; [
+  dependencies = with pythonPackages; [
     cachetools
     clickhouse-connect
     fastmcp
