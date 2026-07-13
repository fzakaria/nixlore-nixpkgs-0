From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.attrsets.mergeAttrsList: simplify
Date: Mon, 13 Jul 2026 02:40:05 +0000
Message-ID: <541292.patch.03979cf50dbe@nixpkgs.nixlore.dev>
In-Reply-To: <541292@nixpkgs.nixlore.dev>
References: <541292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541292/commits/03979cf50dbebfe97c18c1ad6727d8b747129319
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 26 ++------------------------
 1 file changed, 2 insertions(+), 24 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index ed2fa9770410..ddcd0b5b796e 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1582,7 +1582,6 @@ rec {
     Merge a list of attribute sets together using the `//` operator.
     In case of duplicate attributes, values from later list elements take precedence over earlier ones.
     The result is the same as `foldl mergeAttrs { }`, but the performance is better for large inputs.
-    For n list elements, each with an attribute set containing m unique attributes, the complexity of this operation is O(nm log n).
 
     # Inputs
 
@@ -1609,29 +1608,8 @@ rec {
 
     :::
   */
-  mergeAttrsList =
-    list:
-    let
-      # `binaryMerge start end` merges the elements at indices `index` of `list` such that `start <= index < end`
-      # Type: Int -> Int -> AttrSet
-      binaryMerge =
-        start: end:
-        # assert start < end; # Invariant
-        if end - start == 1 then
-          # Base case - there will be exactly 1 element due to the invariant, in
-          # which case we just return it directly
-          elemAt list start
-        else
-          # If there's at least 2 elements, split the range in two, recurse on each part and merge the result
-          # Relies on floor for odd results
-          # The invariant is satisfied because each half will have at least 1 element
-          binaryMerge start ((start + end) / 2) // binaryMerge ((start + end) / 2) end;
-    in
-    if list == [ ] then
-      # Calling binaryMerge as below would not satisfy its invariant
-      { }
-    else
-      binaryMerge 0 (length list);
+  # Since earlier elements take precedence in `listToAttrs`, we need to reverse first.
+  mergeAttrsList = list: listToAttrs (reverseList (concatMap attrsToList list));
 
   /**
     Update `lhs` so that `rhs` wins for any given attribute path that occurs in both.
