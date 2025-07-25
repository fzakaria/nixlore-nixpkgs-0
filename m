From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Revert "aider-chat: fix tree-sitter query"
Date: Fri, 25 Jul 2025 18:38:33 +0000
Message-ID: <428417.patch.b6554c9f0eaf@nixpkgs.nixlore.dev>
In-Reply-To: <428417@nixpkgs.nixlore.dev>
References: <428417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428417/commits/b6554c9f0eafd8248986e43ae646c344631be30b
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c25bc14f677585545fac7bdc61bc5c2e31a85047.
---
 .../ai/aider-chat/fix-tree-sitter.patch       | 21 -------------------
 pkgs/by-name/ai/aider-chat/package.nix        |  2 --
 2 files changed, 23 deletions(-)
 delete mode 100644 pkgs/by-name/ai/aider-chat/fix-tree-sitter.patch

diff --git a/pkgs/by-name/ai/aider-chat/fix-tree-sitter.patch b/pkgs/by-name/ai/aider-chat/fix-tree-sitter.patch
deleted file mode 100644
index df06e6036294..000000000000
--- a/pkgs/by-name/ai/aider-chat/fix-tree-sitter.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/aider/repomap.py b/aider/repomap.py
-index 23eee239..0a40f2e6 100644
---- a/aider/repomap.py
-+++ b/aider/repomap.py
-@@ -16,6 +16,7 @@ from grep_ast import TreeContext, filename_to_lang
- from pygments.lexers import guess_lexer_for_filename
- from pygments.token import Token
- from tqdm import tqdm
-+from tree_sitter import QueryCursor
- 
- from aider.dump import dump
- from aider.special import filter_important_files
-@@ -286,7 +287,7 @@ class RepoMap:
- 
-         # Run the tags queries
-         query = language.query(query_scm)
--        captures = query.captures(tree.root_node)
-+        captures = QueryCursor(query).captures(tree.root_node)
- 
-         saw = set()
-         if USING_TSL_PACK:
diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index 08ea22cd6967..588216b36ad7 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -146,8 +146,6 @@ let
     ];
 
     patches = [
-      ./fix-tree-sitter.patch
-
       (replaceVars ./fix-flake8-invoke.patch {
         flake8 = lib.getExe python3Packages.flake8;
       })
