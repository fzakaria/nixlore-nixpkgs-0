From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.attrsets.recursiveUpdate: rewrite
Date: Wed, 10 Dec 2025 06:54:44 +0000
Message-ID: <469516.patch.0e1c8bc8747c@nixpkgs.nixlore.dev>
In-Reply-To: <469516@nixpkgs.nixlore.dev>
References: <469516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469516/commits/0e1c8bc8747c9aa698e6d3ccf12f217589c4fd3b
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapping `recursiveUpdateUntil` means we're always collecting the
attribute names, even though we don't need them.
---
 lib/attrsets.nix | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index d95a5800cb95..33a6b358e077 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1758,10 +1758,28 @@ rec {
   */
   recursiveUpdate =
     lhs: rhs:
-    recursiveUpdateUntil (
-      path: lhs: rhs:
-      !(isAttrs lhs && isAttrs rhs)
-    ) lhs rhs;
+    if (intersectAttrs lhs rhs) == { } then
+      lhs // rhs
+    else
+      zipAttrsWith
+        (
+          name: values:
+          let
+            lhs = elemAt values 1;
+            rhs = head values;
+          in
+          if length values == 1 || !(isAttrs lhs && isAttrs rhs) then
+            # Either there's no conflict and only head is valid (aka rhs),
+            # or we can't recurse anymore and should pick rhs. Laziness
+            # means even if lhs is invalid, we'll never evaluate it
+            rhs
+          else
+            recursiveUpdate lhs rhs
+        )
+        [
+          rhs
+          lhs
+        ];
 
   /**
     Recurse into every attribute set of the first argument and check that:
