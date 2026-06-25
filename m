From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovimUtils: support wasm tree-sitter grammars
Date: Thu, 25 Jun 2026 15:34:53 +0000
Message-ID: <535310.patch.e8b67d2ef1a8@nixpkgs.nixlore.dev>
In-Reply-To: <535310@nixpkgs.nixlore.dev>
References: <535310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535310/commits/e8b67d2ef1a81714e4d77d978b2c911d4e9234c1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Teach the existing grammar wrapper to install parser.wasm when users
pass a WASI-built grammar.
---
 .../editors/neovim/to-nvim-treesitter-grammar.sh            | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/to-nvim-treesitter-grammar.sh b/pkgs/applications/editors/neovim/to-nvim-treesitter-grammar.sh
index 24e8428ef483..abe16c805309 100644
--- a/pkgs/applications/editors/neovim/to-nvim-treesitter-grammar.sh
+++ b/pkgs/applications/editors/neovim/to-nvim-treesitter-grammar.sh
@@ -4,7 +4,11 @@ toNvimTreesitterGrammar() {
     echo "Executing toNvimTreesitterGrammar"
 
     mkdir -p "$out/parser"
-    ln -s "$origGrammar/parser" "$out/parser/$grammarName.so"
+    if [ -e "$origGrammar/parser.wasm" ]; then
+        ln -s "$origGrammar/parser.wasm" "$out/parser/$grammarName.wasm"
+    else
+        ln -s "$origGrammar/parser" "$out/parser/$grammarName.so"
+    fi
 
     if [ "$installQueries" != 1 ]; then
         echo "Installing queries is disabled: installQueries=$installQueries"
