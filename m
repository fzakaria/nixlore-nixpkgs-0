From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] helix: expose default `grammarsOverlay`
Date: Fri, 11 Sep 2026 11:45:26 +0000
Message-ID: <562257.patch.9525b6da5873@nixpkgs.nixlore.dev>
In-Reply-To: <562257@nixpkgs.nixlore.dev>
References: <562257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562257/commits/9525b6da5873d8a87214ad3f33210e0410e501f9
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helix/package.nix | 89 +++++++++++++++----------------
 1 file changed, 42 insertions(+), 47 deletions(-)

diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
index dd877d391549..d6d6d6c66c7c 100644
--- a/pkgs/by-name/he/helix/package.nix
+++ b/pkgs/by-name/he/helix/package.nix
@@ -8,46 +8,7 @@
   pkgs,
   tree-sitter-grammars,
   lockedGrammars ? lib.importJSON ./grammars.json,
-  grammarsOverlay ? (
-    final: prev: {
-      tree-sitter-agda = prev.tree-sitter-agda.override {
-        excludeBrokenTreeSitterJson = false;
-      };
-      tree-sitter-beancount = prev.tree-sitter-beancount.override {
-        excludeBrokenTreeSitterJson = false;
-      };
-      tree-sitter-git-rebase = prev.tree-sitter-git-rebase.overrideAttrs {
-        dontPatch = true;
-      };
-      tree-sitter-glimmer = prev.tree-sitter-glimmer.override {
-        excludeBrokenTreeSitterJson = false;
-      };
-      tree-sitter-janet-simple = prev.tree-sitter-janet-simple.override {
-        excludeBrokenTreeSitterJson = false;
-      };
-      tree-sitter-qmljs = prev.tree-sitter-qmljs.overrideAttrs {
-        dontCheckForBrokenSymlinks = true;
-      };
-      tree-sitter-sql = prev.tree-sitter-sql.override {
-        generate = false;
-      };
-      tree-sitter-strace = prev.tree-sitter-strace.override {
-        excludeBrokenTreeSitterJson = false;
-      };
-      tree-sitter-tact = prev.tree-sitter-tact.override {
-        excludeBrokenTreeSitterJson = false;
-      };
-      tree-sitter-vue = prev.tree-sitter-vue.override {
-        excludeBrokenTreeSitterJson = false;
-      };
-      tree-sitter-wit = prev.tree-sitter-wit.override {
-        excludeBrokenTreeSitterJson = false;
-      };
-      tree-sitter-yuck = prev.tree-sitter-yuck.override {
-        excludeBrokenTreeSitterJson = false;
-      };
-    }
-  ),
+  grammarsOverlay ? null,
 }:
 let
   lockedVersionsOverlay =
@@ -66,7 +27,43 @@ let
         }
     ) prev;
 
-  grammarFixesOverlay = final: prev: {
+  defaultGrammarsOverlay = final: prev: {
+    tree-sitter-agda = prev.tree-sitter-agda.override {
+      excludeBrokenTreeSitterJson = false;
+    };
+    tree-sitter-beancount = prev.tree-sitter-beancount.override {
+      excludeBrokenTreeSitterJson = false;
+    };
+    tree-sitter-git-rebase = prev.tree-sitter-git-rebase.overrideAttrs {
+      dontPatch = true;
+    };
+    tree-sitter-glimmer = prev.tree-sitter-glimmer.override {
+      excludeBrokenTreeSitterJson = false;
+    };
+    tree-sitter-janet-simple = prev.tree-sitter-janet-simple.override {
+      excludeBrokenTreeSitterJson = false;
+    };
+    tree-sitter-qmljs = prev.tree-sitter-qmljs.overrideAttrs {
+      dontCheckForBrokenSymlinks = true;
+    };
+    tree-sitter-sql = prev.tree-sitter-sql.override {
+      generate = false;
+    };
+    tree-sitter-strace = prev.tree-sitter-strace.override {
+      excludeBrokenTreeSitterJson = false;
+    };
+    tree-sitter-tact = prev.tree-sitter-tact.override {
+      excludeBrokenTreeSitterJson = false;
+    };
+    tree-sitter-vue = prev.tree-sitter-vue.override {
+      excludeBrokenTreeSitterJson = false;
+    };
+    tree-sitter-wit = prev.tree-sitter-wit.override {
+      excludeBrokenTreeSitterJson = false;
+    };
+    tree-sitter-yuck = prev.tree-sitter-yuck.override {
+      excludeBrokenTreeSitterJson = false;
+    };
     tree-sitter-haskell = prev.tree-sitter-haskell.overrideAttrs (oldAttrs: {
       # Avoid GCC 16 heap corruption in the pinned Haskell scanner.
       # https://github.com/NixOS/nixpkgs/issues/569011
@@ -92,11 +89,9 @@ let
     lib.filterAttrs (drvName: _: lib.hasAttr (lib.removePrefix "tree-sitter-" drvName) lockedGrammars)
       (
         tree-sitter-grammars.overrideScope (
-          lib.composeManyExtensions [
-            lockedVersionsOverlay
-            grammarsOverlay
-            grammarFixesOverlay
-          ]
+          lib.composeManyExtensions (
+            [ lockedVersionsOverlay ] ++ lib.toList (lib.defaultTo defaultGrammarsOverlay grammarsOverlay)
+          )
         )
       );
 
@@ -124,7 +119,6 @@ let
     fi
   '';
 in
-
 symlinkJoin {
   pname = "helix";
   inherit (helix-unwrapped) version;
@@ -144,6 +138,7 @@ symlinkJoin {
     ];
     runtime = runtimeDir;
     tree-sitter-grammars = helixTreeSitterGrammars;
+    inherit defaultGrammarsOverlay;
   };
 
   meta = {
