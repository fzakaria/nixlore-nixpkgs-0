From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/48] lib/types: refactor either
Date: Tue, 30 Sep 2025 17:02:46 +0000
Message-ID: <447536.patch.6e6727acf193@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/6e6727acf193e0462befb30f3fad03754d0ff670
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 29 ++++++++++++++++++-----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 0a35a6587c46..166c505d9375 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1468,9 +1468,8 @@ let
       );
 
       # Either value of type `t1` or `t2`.
-      either =
-        t1: t2:
-        mkOptionType rec {
+      either = mkOptionType (
+        self: t1: t2: {
           name = "either";
           description =
             if t1.descriptionClass or null == "nonRestrictiveClause" then
@@ -1541,16 +1540,24 @@ let
               mt1 = t1.typeMerge (elemAt f'.payload.elemType 0).functor;
               mt2 = t2.typeMerge (elemAt f'.payload.elemType 1).functor;
             in
-            if (name == f'.name) && (mt1 != null) && (mt2 != null) then functor.type mt1 mt2 else null;
-          functor = elemTypeFunctor name {
-            elemType = [
-              t1
-              t2
-            ];
-          };
+            if (self.name == f'.name) && (mt1 != null) && (mt2 != null) then
+              self.functor.type mt1 mt2
+            else
+              null;
+          functor =
+            elemTypeFunctor self.name {
+              elemType = [
+                t1
+                t2
+              ];
+            }
+            // {
+              type = self.__constructor__;
+            };
           nestedTypes.left = t1;
           nestedTypes.right = t2;
-        };
+        }
+      );
 
       # Any of the types in the given list
       oneOf =
