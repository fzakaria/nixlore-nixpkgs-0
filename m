From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] newelle: fix mcp compatibility
Date: Thu, 05 Nov 2026 03:09:41 +0000
Message-ID: <583437.patch.5b26090d9dd6@nixpkgs.nixlore.dev>
In-Reply-To: <583437@nixpkgs.nixlore.dev>
References: <583437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583437/commits/5b26090d9dd6ec8241a03a90ac3d5d2de6a3c4e0
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode, claude-opus-5-5
---
 pkgs/by-name/ne/newelle/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/newelle/package.nix b/pkgs/by-name/ne/newelle/package.nix
index 3a744baaace1..aabdbfbe1f0a 100644
--- a/pkgs/by-name/ne/newelle/package.nix
+++ b/pkgs/by-name/ne/newelle/package.nix
@@ -21,9 +21,16 @@
 }:
 
 let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      # Necessary until newelle works with mcp 2.x
+      mcp = final.mcp_1;
+    }
+  );
+
   version = "1.5.0";
 in
-python3Packages.buildPythonApplication {
+pythonPackages.buildPythonApplication {
   pname = "newelle";
   inherit version;
   pyproject = false; # uses meson
@@ -58,7 +65,7 @@ python3Packages.buildPythonApplication {
     glib-networking
   ];
 
-  dependencies = with python3Packages; [
+  dependencies = with pythonPackages; [
     pygobject3
     libxml2
     cssselect
