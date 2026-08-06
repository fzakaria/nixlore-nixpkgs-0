From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] lib.fileset: move let definition higher up
Date: Thu, 06 Aug 2026 13:53:09 +0000
Message-ID: <549885.patch.b65b89f2decb@nixpkgs.nixlore.dev>
In-Reply-To: <549885@nixpkgs.nixlore.dev>
References: <549885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549885/commits/b65b89f2decb80a031459be973823d5b567a1022
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset/internal.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
index 195d864aecf6..f93e45393dfd 100644
--- a/lib/fileset/internal.nix
+++ b/lib/fileset/internal.nix
@@ -349,7 +349,6 @@ rec {
     ```
   */
   _normaliseTreeFilter =
-    path: tree:
     let
       # Recurses into a tree that's already known to be a directory (either a "directory" or an attrset).
       #
@@ -377,7 +376,7 @@ rec {
         else
           normalisedSubtrees;
     in
-    if tree == "directory" || isAttrs tree then recurse path tree else tree;
+    path: tree: if tree == "directory" || isAttrs tree then recurse path tree else tree;
 
   /**
     A minimal normalisation of a filesetTree, intended for pretty-printing:
