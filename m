From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars: filter broken grammars
Date: Thu, 18 Dec 2025 10:11:44 +0000
Message-ID: <471954.patch.4801985da715@nixpkgs.nixlore.dev>
In-Reply-To: <471954@nixpkgs.nixlore.dev>
References: <471954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471954/commits/4801985da7152ca753107b8245903fbc2f932d20
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/tree-sitter/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index 4a41328452a5..787b9c7904e2 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -5,7 +5,6 @@
   fetchFromGitLab,
   fetchFromSourcehut,
   nix-update-script,
-  runCommand,
   which,
   rustPlatform,
   emscripten,
@@ -67,7 +66,9 @@ let
 
     Use pkgs.tree-sitter-grammars.<name> to access.
   */
-  builtGrammars = lib.mapAttrs (_: lib.makeOverridable buildGrammar) grammars;
+  builtGrammars = lib.mapAttrs (_: lib.makeOverridable buildGrammar) (
+    lib.filterAttrs (_: g: !(g.meta.broken or false)) grammars
+  );
 
   # Usage:
   # pkgs.tree-sitter.withPlugins (p: [ p.tree-sitter-c p.tree-sitter-java ... ])
