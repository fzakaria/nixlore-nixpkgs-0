From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tree-sitter: remove unused test dependencies
Date: Thu, 28 Aug 2025 08:11:19 +0000
Message-ID: <437833.patch.ff4b51cb2602@nixpkgs.nixlore.dev>
In-Reply-To: <437833@nixpkgs.nixlore.dev>
References: <437833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437833/commits/ff4b51cb2602f8d2c10353422fc41dc9e76124b5
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tree-sitter/default.nix    | 25 -------------------
 1 file changed, 25 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix
index 300366a8a4d0..dea949d793df 100644
--- a/pkgs/development/python-modules/tree-sitter/default.nix
+++ b/pkgs/development/python-modules/tree-sitter/default.nix
@@ -6,13 +6,6 @@
 
   # build-system
   setuptools,
-
-  # tests
-  tree-sitter-python,
-  tree-sitter-rust,
-  tree-sitter-html,
-  tree-sitter-javascript,
-  tree-sitter-json,
 }:
 
 buildPythonPackage rec {
@@ -32,26 +25,8 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  nativeCheckInputs = [
-    tree-sitter-python
-    tree-sitter-rust
-    tree-sitter-html
-    tree-sitter-javascript
-    tree-sitter-json
-  ];
-
   pythonImportsCheck = [ "tree_sitter" ];
 
-  preCheck = ''
-    # https://github.com/NixOS/nixpkgs/issues/255262#issuecomment-1721265871
-    rm -r tree_sitter
-  '';
-
-  disabledTests = [
-    # test fails in nix sandbox
-    "test_dot_graphs"
-  ];
-
   meta = {
     description = "Python bindings to the Tree-sitter parsing library";
     homepage = "https://github.com/tree-sitter/py-tree-sitter";
