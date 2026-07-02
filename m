From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tree-sitter: 0.25.2 -> 0.26.1
Date: Thu, 02 Jul 2026 13:27:35 +0000
Message-ID: <537800.patch.48ae2c1f75db@nixpkgs.nixlore.dev>
In-Reply-To: <537800@nixpkgs.nixlore.dev>
References: <537800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537800/commits/48ae2c1f75dbdc95ff4e45d081fde6469bb630ed
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/tree-sitter/py-tree-sitter/compare/v0.25.2...v0.26.1

Changelog: https://github.com/tree-sitter/py-tree-sitter/releases/tag/v0.26.1
---
 .../python-modules/tree-sitter/default.nix         | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix
index 9e54a3da7f1f..c242311be0c4 100644
--- a/pkgs/development/python-modules/tree-sitter/default.nix
+++ b/pkgs/development/python-modules/tree-sitter/default.nix
@@ -15,17 +15,17 @@
   tree-sitter-json,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "tree-sitter";
-  version = "0.25.2";
+  version = "0.26.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tree-sitter";
     repo = "py-tree-sitter";
-    tag = "v${version}";
-    hash = "sha256-MgiVxq9MUaOkNNgn46g2Cy7/IUx/yatKSR1vE6LscKg=";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
+    hash = "sha256-sPKOS24j1bT90x6PH6+/UzqERQUOOcuCD1sTLrt2r2E=";
   };
 
   build-system = [ setuptools ];
@@ -41,8 +41,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "tree_sitter" ];
 
+  # https://github.com/NixOS/nixpkgs/issues/255262#issuecomment-1721265871
   preCheck = ''
-    # https://github.com/NixOS/nixpkgs/issues/255262#issuecomment-1721265871
     rm -r tree_sitter
   '';
 
@@ -56,8 +56,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python bindings to the Tree-sitter parsing library";
     homepage = "https://github.com/tree-sitter/py-tree-sitter";
-    changelog = "https://github.com/tree-sitter/py-tree-sitter/releases/tag/${src.tag}";
+    changelog = "https://github.com/tree-sitter/py-tree-sitter/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
