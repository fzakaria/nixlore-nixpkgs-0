From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] steelix: fix grammar build
Date: Fri, 11 Sep 2026 11:45:27 +0000
Message-ID: <562257.patch.b536fb6da8b6@nixpkgs.nixlore.dev>
In-Reply-To: <562257@nixpkgs.nixlore.dev>
References: <562257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562257/commits/b536fb6da8b69173bb6a717e75ee70cd890c11ac
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steelix/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
index 024631aab9a8..7a075a12af97 100644
--- a/pkgs/by-name/st/steelix/package.nix
+++ b/pkgs/by-name/st/steelix/package.nix
@@ -5,8 +5,14 @@
   lib,
   helix,
   helix-unwrapped,
-  grammarsOverlay ? (
-    final: prev: {
+  grammarsOverlay ? [
+    (
+      final: prev:
+      lib.attrsets.filterAttrs (k: _: k == "tree-sitter-haskell" || k == "tree-sitter-perl") (
+        helix.defaultGrammarsOverlay final prev
+      )
+    )
+    (final: prev: {
       tree-sitter-beancount = prev.tree-sitter-beancount.override {
         excludeBrokenTreeSitterJson = false;
       };
@@ -28,8 +34,8 @@
       tree-sitter-wit = prev.tree-sitter-wit.override {
         excludeBrokenTreeSitterJson = false;
       };
-    }
-  ),
+    })
+  ],
 }:
 let
   steelix-unwrapped = helix-unwrapped.overrideAttrs (
