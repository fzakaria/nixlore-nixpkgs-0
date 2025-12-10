From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.attrsets.recursiveUpdateUntil: rewrite
Date: Wed, 10 Dec 2025 06:54:43 +0000
Message-ID: <469516.patch.ca6300b60c4c@nixpkgs.nixlore.dev>
In-Reply-To: <469516@nixpkgs.nixlore.dev>
References: <469516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469516/commits/ca6300b60c4c8713658f93dc98482286efb2baae
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We make the assumption that on average, attribute sets end up being more
disjoint than similar. because of this, we now run `intersectAttrs` on
the two attribute sets in every recursive call. If the attribute sets
are nearly the same, this is a performance regression - but that will
account for a minority of cases. to see if we can skip a `zipAttrsWith`
call and exit early.
---
 lib/attrsets.nix | 38 ++++++++++++++++++++++++++------------
 1 file changed, 26 insertions(+), 12 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index b05f8a2f867e..d95a5800cb95 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1682,23 +1682,37 @@ rec {
 
     :::
   */
+
   recursiveUpdateUntil =
     pred: lhs: rhs:
     let
       f =
-        attrPath:
-        zipAttrsWith (
-          n: values:
-          let
-            here = attrPath ++ [ n ];
-          in
-          if length values == 1 || pred here (elemAt values 1) (head values) then
-            head values
-          else
-            f here values
-        );
+        attrPath: lhs: rhs:
+        if (intersectAttrs lhs rhs) == { } then
+          lhs // rhs
+        else
+          zipAttrsWith
+            (
+              name: values:
+              let
+                here = attrPath ++ [ name ];
+                lhs = elemAt values 1;
+                rhs = head values;
+              in
+              if length values == 1 || pred here lhs rhs then
+                # Either there's no conflict and only head is valid (aka rhs),
+                # or we can't recurse anymore and should pick rhs. Laziness
+                # means even if lhs is invalid, we'll never evaluate it
+                rhs
+              else
+                f here lhs rhs
+            )
+            [
+              rhs
+              lhs
+            ];
     in
-    f [ ] [ rhs lhs ];
+    f [ ] lhs rhs;
 
   /**
     A recursive variant of the update operator `//`.  The recursion
