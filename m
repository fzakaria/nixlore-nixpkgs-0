From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] helix: add tree-sitter grammar overrides
Date: Wed, 27 May 2026 15:15:23 +0000
Message-ID: <524887.patch.3707abfbe3a2@nixpkgs.nixlore.dev>
In-Reply-To: <524887@nixpkgs.nixlore.dev>
References: <524887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524887/commits/3707abfbe3a2f2a76ee213e26dda3e69ffa38d19
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helix/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
index 4325ce184118..37fc4ea9105d 100644
--- a/pkgs/by-name/he/helix/package.nix
+++ b/pkgs/by-name/he/helix/package.nix
@@ -10,6 +10,9 @@
   lockedGrammars ? lib.importJSON ./grammars.json,
   grammarsOverlay ? (
     final: prev: {
+      tree-sitter-agda = prev.tree-sitter-agda.override {
+        excludeBrokenTreeSitterJson = false;
+      };
       tree-sitter-beancount = prev.tree-sitter-beancount.override {
         excludeBrokenTreeSitterJson = false;
       };
@@ -28,6 +31,15 @@
       tree-sitter-sql = prev.tree-sitter-sql.override {
         generate = false;
       };
+      tree-sitter-strace = prev.tree-sitter-strace.override {
+        excludeBrokenTreeSitterJson = false;
+      };
+      tree-sitter-tact = prev.tree-sitter-tact.override {
+        excludeBrokenTreeSitterJson = false;
+      };
+      tree-sitter-vue = prev.tree-sitter-vue.override {
+        excludeBrokenTreeSitterJson = false;
+      };
     }
   ),
 }:
