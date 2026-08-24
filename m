From: "Dan" <daanturo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "tree-sitter-grammars.tree-sitter-regex: 0.25.0 -> 1.0.0"
Date: Mon, 24 Aug 2026 11:44:38 +0000
Message-ID: <556046.patch.25492ec67eee@nixpkgs.nixlore.dev>
In-Reply-To: <556046@nixpkgs.nixlore.dev>
References: <556046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556046/commits/25492ec67eee1a6359fc73b7253f68082c43a9ba
X-GitHub-Login: daanturo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit fba4f879eb658676a2c0943b1bde77db4225f10f.

v1.0.0 is actually older than 0.20.0..0.25.0!

Co-authored-by: Hythera <87016780+Hythera@users.noreply.github.com>
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index b4e4c2e39960..9b77c61f9966 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2300,9 +2300,13 @@
   };
 
   regex = {
-    version = "1.0.0";
+    # Note: if you see an attempt to update tree-sitter-regex to version 1.0.0,
+    # check if https://github.com/tree-sitter/tree-sitter-regex/tags is actually
+    # a recent version. After v1.0.0, tree-sitter-regex confusingly released
+    # v0.20.0, v0.21.0, etc.
+    version = "0.25.0";
     url = "github:tree-sitter/tree-sitter-regex";
-    hash = "sha256-3D+LOWRUamAdbegVfWD5yFcCjBucthPogOL/zWR78PY=";
+    hash = "sha256-bR0K6SR19QuQwDUic+CJ69VQTSGqry5a5IOpPTVJFlo=";
     meta = {
       license = lib.licenses.mit;
     };
