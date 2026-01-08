From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python314Packages.llm: disable failing tests"
Date: Thu, 08 Jan 2026 16:21:42 +0000
Message-ID: <478120.patch.d53f12da5167@nixpkgs.nixlore.dev>
In-Reply-To: <478120@nixpkgs.nixlore.dev>
References: <478120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478120/commits/d53f12da5167a7e762380fc3dd712f7c4d0e903f
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b28eb85200dd9abf93f46012c4cfc31cc0430989.
---
 pkgs/development/python-modules/llm/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index 986aa799e015..c93fe1269bb0 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -6,7 +6,6 @@
   fetchFromGitHub,
   fetchpatch,
   pytestCheckHook,
-  pythonAtLeast,
   pythonOlder,
   replaceVars,
   setuptools,
@@ -250,13 +249,6 @@ let
       # TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_stderr
       # https://github.com/simonw/llm/issues/1293
       "test_embed_multi_files_encoding"
-    ]
-    ++ lib.optionals (pythonAtLeast "3.14") [
-      # Index out of range
-      # https://github.com/simonw/llm/issues/1335
-      "test_logs_fragments"
-      "test_expand_fragment_json"
-      "test_expand_fragment_markdown"
     ];
 
     pythonImportsCheck = [ "llm" ];
