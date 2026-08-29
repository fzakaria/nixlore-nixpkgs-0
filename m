From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tree-sitter-sql: cleanup, use release tarball to get the generated parser
Date: Sat, 29 Aug 2026 19:48:07 +0000
Message-ID: <557800.patch.dd0012ff332b@nixpkgs.nixlore.dev>
In-Reply-To: <557800@nixpkgs.nixlore.dev>
References: <557800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557800/commits/dd0012ff332b4b756a2ee2869a3a21d77c9d5781
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tree-sitter-sql/default.nix               | 46 ++++++++-----------
 1 file changed, 20 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter-sql/default.nix b/pkgs/development/python-modules/tree-sitter-sql/default.nix
index 688fdd9e2538..5b83a39db9e4 100644
--- a/pkgs/development/python-modules/tree-sitter-sql/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-sql/default.nix
@@ -1,47 +1,36 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchurl,
 
   # build-system
   setuptools,
-  tree-sitter-sql,
 
   #optional-dependencies
   tree-sitter,
+
+  pytestCheckHook,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "tree-sitter-sql";
   version = "0.3.11";
   pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "DerekStride";
-    repo = "tree-sitter-sql";
-    tag = "v${version}";
-    hash = "sha256-efeDAUgCwV9UBXbLyZ1a4Rwcvr/+wke8IzkxRUQnddM=";
+  __structuredAttrs = true;
+
+  # The git tree does not contain the generated parser (`src/parser.c`), which is required for
+  # compilation. Only the release tarball ships it.
+  # https://github.com/DerekStride/tree-sitter-sql#readme
+  src = fetchurl {
+    url = "https://github.com/DerekStride/tree-sitter-sql/releases/download/v${finalAttrs.version}/tree-sitter-sql-v${finalAttrs.version}.tar.gz";
+    hash = "sha256-qXoyTq6cge1o9uFiubM/iRH8ZELKopUOV8SY4kYNE4c=";
   };
 
-  postUnpack = ''
-    cp -rf ${tree-sitter-sql.passthru.parsers}/* $sourceRoot
-  '';
+  sourceRoot = ".";
 
   build-system = [
     setuptools
   ];
 
-  passthru = {
-    # As mentioned in https://github.com/DerekStride/tree-sitter-sql README
-    # generated tree sitter parser files necessary for compilation
-    # are separately distributed on the gh-pages branch
-    parsers = fetchFromGitHub {
-      owner = "DerekStride";
-      repo = "tree-sitter-sql";
-      rev = "9853b887c5e4309de273922b681cc7bc09e30c78/gh-pages";
-      hash = "sha256-p60nphbSN+O5fOlL06nw0qgQFpmvoNCTmLzDvUC/JGs=";
-    };
-  };
-
   optional-dependencies = {
     core = [
       tree-sitter
@@ -50,11 +39,16 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "tree_sitter_sql" ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+    tree-sitter
+  ];
+
   meta = {
     description = "Sql grammar for tree-sitter";
     homepage = "https://github.com/DerekStride/tree-sitter-sql";
-    changelog = "https://github.com/DerekStride/tree-sitter-sql/releases/tag/${src.tag}";
+    changelog = "https://github.com/DerekStride/tree-sitter-sql/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ pcboy ];
   };
-}
+})
