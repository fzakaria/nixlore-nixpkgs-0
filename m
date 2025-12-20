From: "Marien Zwart" <marienz@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacs.pkgs.treesit-grammars.with-all-grammars: simplify
Date: Sat, 20 Dec 2025 12:59:21 +0000
Message-ID: <472705.patch.d5501b856725@nixpkgs.nixlore.dev>
In-Reply-To: <472705@nixpkgs.nixlore.dev>
References: <472705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472705/commits/d5501b856725e245cfc410b263e2154a315f8c4a
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `tree-sitter.allGrammars`, instead of re-implementing its broken
package filtering.
---
 .../manual-packages/treesit-grammars/package.nix     | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix
index 3b349ed571e7..aa1931869d6b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix
@@ -11,14 +11,14 @@ let
     path = "${drv}/parser";
   };
 
+  grammarPackage = grammars: pkgs.linkFarm "emacs-treesit-grammars" (map grammarToAttrSet grammars);
+
   # Usage:
   # treesit-grammars.with-grammars (p: [ p.tree-sitter-bash p.tree-sitter-c ... ])
-  with-grammars =
-    fn:
-    pkgs.linkFarm "emacs-treesit-grammars" (map grammarToAttrSet (fn pkgs.tree-sitter.builtGrammars));
+  with-grammars = fn: grammarPackage (fn pkgs.tree-sitter.builtGrammars);
+
+  with-all-grammars = grammarPackage pkgs.tree-sitter.allGrammars;
 in
 {
-  inherit with-grammars;
-
-  with-all-grammars = with-grammars (ps: lib.filter (p: !p.meta.broken) (lib.attrValues ps));
+  inherit with-grammars with-all-grammars;
 }
