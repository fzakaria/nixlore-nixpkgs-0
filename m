From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/48] lib/types: fix addCheck by extending types
Date: Tue, 30 Sep 2025 17:02:29 +0000
Message-ID: <447536.patch.a2667adadc0d@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/a2667adadc0d00963dcaffe2c2f4c44aadd8d390
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 53 ++++++++++++++++++++++++---------------------------
 1 file changed, 25 insertions(+), 28 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 9ab4d2b563a6..8610fea1e3f0 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1626,39 +1626,36 @@ let
 
       /**
         Augment the given type with an additional type check function.
-
-        :::{.warning}
-        This function has some broken behavior see: [#396021](https://github.com/NixOS/nixpkgs/issues/396021)
-        Fixing is not trivial, we appreciate any help!
-        :::
       */
       addCheck =
         elemType: check:
         if elemType.merge ? v2 then
-          elemType
-          // {
-            check = x: elemType.check x && check x;
-            merge = {
-              __functor =
-                self: loc: defs:
-                (self.v2 { inherit loc defs; }).value;
-              v2 =
-                { loc, defs }:
-                let
-                  orig = elemType.merge.v2 { inherit loc defs; };
-                  headError' = if orig.headError != null then orig.headError else checkDefsForError check loc defs;
-                in
-                orig
-                // {
-                  headError = headError';
-                };
-            };
-          }
+          elemType.extend (
+            final: prev: {
+              check = x: prev.check x && check x;
+              merge = {
+                __functor =
+                  self: loc: defs:
+                  (self.v2 { inherit loc defs; }).value;
+                v2 =
+                  { loc, defs }:
+                  let
+                    orig = prev.merge.v2 { inherit loc defs; };
+                    headError' = if orig.headError != null then orig.headError else checkDefsForError check loc defs;
+                  in
+                  orig
+                  // {
+                    headError = headError';
+                  };
+              };
+            }
+          )
         else
-          elemType
-          // {
-            check = x: elemType.check x && check x;
-          };
+          elemType.extend (
+            final: prev: {
+              check = x: prev.check x && check x;
+            }
+          );
     };
 
     /**
