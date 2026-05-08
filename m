From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/39] autotools-language-server: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:50:09 +0000
Message-ID: <518115.patch.c98629f578cc@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/c98629f578cc9a40d47215ab44d65a2f8175116a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/au/autotools-language-server/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/au/autotools-language-server/package.nix b/pkgs/by-name/au/autotools-language-server/package.nix
index 6b0e02486a8f..2392da6cfa48 100644
--- a/pkgs/by-name/au/autotools-language-server/package.nix
+++ b/pkgs/by-name/au/autotools-language-server/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "autotools-language-server";
   version = "0.0.23";
   pyproject = true;
@@ -17,16 +17,16 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   };
 
   build-system = [
-    python3.pkgs.setuptools-generate
-    python3.pkgs.setuptools-scm
+    python3Packages.setuptools-generate
+    python3Packages.setuptools-scm
   ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     tree-sitter-make
     lsp-tree-sitter
   ];
   nativeCheckInputs = [
-    python3.pkgs.pytestCheckHook
+    python3Packages.pytestCheckHook
   ];
 
   meta = {
