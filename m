From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tree-sitter: remove unneded patch for tests
Date: Thu, 28 Aug 2025 08:11:20 +0000
Message-ID: <437833.patch.44da303307c6@nixpkgs.nixlore.dev>
In-Reply-To: <437833@nixpkgs.nixlore.dev>
References: <437833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437833/commits/44da303307c6d1b57cdd0d0ea20c435cb8a3f062
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tree-sitter/default.nix          |  6 ------
 .../python-modules/tree-sitter/segfault-patch.diff  | 13 -------------
 2 files changed, 19 deletions(-)
 delete mode 100644 pkgs/development/python-modules/tree-sitter/segfault-patch.diff

diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix
index dea949d793df..15cf8b8bea00 100644
--- a/pkgs/development/python-modules/tree-sitter/default.nix
+++ b/pkgs/development/python-modules/tree-sitter/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchPypi,
 
@@ -18,11 +17,6 @@ buildPythonPackage rec {
     hash = "sha256-zXYa0OTR/IiksbgIO64G1PlzrPb18pu/E+qWCcHeycE=";
   };
 
-  # see https://github.com/tree-sitter/py-tree-sitter/issues/330#issuecomment-2629403946
-  patches = lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) [
-    ./segfault-patch.diff
-  ];
-
   build-system = [ setuptools ];
 
   pythonImportsCheck = [ "tree_sitter" ];
diff --git a/pkgs/development/python-modules/tree-sitter/segfault-patch.diff b/pkgs/development/python-modules/tree-sitter/segfault-patch.diff
deleted file mode 100644
index 9d325ac532c0..000000000000
--- a/pkgs/development/python-modules/tree-sitter/segfault-patch.diff
+++ /dev/null
@@ -1,13 +0,0 @@
---- i/tree_sitter/core/lib/src/parser.c
-+++ w/tree_sitter/core/lib/src/parser.c
-@@ -2084,6 +2084,10 @@ void ts_parser_reset(TSParser *self) {
-   self->parse_state = (TSParseState) {0};
- }
- 
-+// FIXME: see tree-sitter/py-tree-sitter#330
-+#if __GNUC__ >= 14 && defined(__aarch64__) && defined(__OPTIMIZE__) && !defined(__OPTIMIZE_SIZE__)
-+__attribute__((optimize(2)))
-+#endif
- TSTree *ts_parser_parse(
-   TSParser *self,
-   const TSTree *old_tree,
