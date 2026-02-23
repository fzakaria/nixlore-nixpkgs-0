From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helix: fix build with adding tree-sitter grammars overrides
Date: Mon, 23 Feb 2026 14:44:11 +0000
Message-ID: <493346.patch.2aece72a59c8@nixpkgs.nixlore.dev>
In-Reply-To: <493346@nixpkgs.nixlore.dev>
References: <493346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493346/commits/2aece72a59c8bc836849df1583fe540521d39715
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helix/package.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
index b66ba8dfa721..be2792e5f2a0 100644
--- a/pkgs/by-name/he/helix/package.nix
+++ b/pkgs/by-name/he/helix/package.nix
@@ -13,12 +13,30 @@
   lockedGrammars ? lib.importJSON ./grammars.json,
   grammarsOverlay ? (
     final: prev: {
-      tree-sitter-sql = prev.tree-sitter-sql.override {
+      tree-sitter-beancount = prev.tree-sitter-beancount.override {
+        excludeBrokenTreeSitterJson = false;
+      };
+      tree-sitter-dart = prev.tree-sitter-dart.overrideAttrs {
+        patches = [ ];
+      };
+      tree-sitter-glimmer = prev.tree-sitter-glimmer.override {
+        excludeBrokenTreeSitterJson = false;
+      };
+      tree-sitter-janet-simple = prev.tree-sitter-janet-simple.override {
+        excludeBrokenTreeSitterJson = false;
+      };
+      tree-sitter-latex = prev.tree-sitter-latex.override {
         generate = false;
       };
       tree-sitter-qmljs = prev.tree-sitter-qmljs.overrideAttrs {
         dontCheckForBrokenSymlinks = true;
       };
+      tree-sitter-sql = prev.tree-sitter-sql.override {
+        generate = false;
+      };
+      tree-sitter-tlaplus = prev.tree-sitter-tlaplus.overrideAttrs {
+        patches = [ ];
+      };
     }
   ),
 }:
