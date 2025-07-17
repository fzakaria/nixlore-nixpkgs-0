From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] aider-chat: fix tree-sitter query
Date: Thu, 17 Jul 2025 04:18:17 +0000
Message-ID: <425990.patch.c25bc14f6775@nixpkgs.nixlore.dev>
In-Reply-To: <425990@nixpkgs.nixlore.dev>
References: <425990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425990/commits/c25bc14f677585545fac7bdc61bc5c2e31a85047
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ai/aider-chat/fix-tree-sitter.patch       | 21 +++++++++++++++++++
 pkgs/by-name/ai/aider-chat/package.nix        |  4 ++--
 2 files changed, 23 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ai/aider-chat/fix-tree-sitter.patch

diff --git a/pkgs/by-name/ai/aider-chat/fix-tree-sitter.patch b/pkgs/by-name/ai/aider-chat/fix-tree-sitter.patch
new file mode 100644
index 000000000000..df06e6036294
--- /dev/null
+++ b/pkgs/by-name/ai/aider-chat/fix-tree-sitter.patch
@@ -0,0 +1,21 @@
+diff --git a/aider/repomap.py b/aider/repomap.py
+index 23eee239..0a40f2e6 100644
+--- a/aider/repomap.py
++++ b/aider/repomap.py
+@@ -16,6 +16,7 @@ from grep_ast import TreeContext, filename_to_lang
+ from pygments.lexers import guess_lexer_for_filename
+ from pygments.token import Token
+ from tqdm import tqdm
++from tree_sitter import QueryCursor
+ 
+ from aider.dump import dump
+ from aider.special import filter_important_files
+@@ -286,7 +287,7 @@ class RepoMap:
+ 
+         # Run the tags queries
+         query = language.query(query_scm)
+-        captures = query.captures(tree.root_node)
++        captures = QueryCursor(query).captures(tree.root_node)
+ 
+         saw = set()
+         if USING_TSL_PACK:
diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index 60ca5809d185..cd1a52b98acf 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -146,6 +146,8 @@ let
     ];
 
     patches = [
+      ./fix-tree-sitter.patch
+
       (replaceVars ./fix-flake8-invoke.patch {
         flake8 = lib.getExe python3Packages.flake8;
       })
@@ -154,7 +156,6 @@ let
     disabledTestPaths = [
       # Tests require network access
       "tests/scrape/test_scrape.py"
-      "tests/basic/test_repomap.py"
       # Expected 'mock' to have been called once
       "tests/help/test_help.py"
     ];
@@ -164,7 +165,6 @@ let
         # Tests require network
         "test_urls"
         "test_get_commit_message_with_custom_prompt"
-        "test_cmd_tokens_output"
         # FileNotFoundError
         "test_get_commit_message"
         # Expected 'launch_gui' to have been called once
