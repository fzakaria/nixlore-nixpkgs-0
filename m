From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/48] lib/types: refactor pathWith
Date: Tue, 30 Sep 2025 17:02:32 +0000
Message-ID: <447536.patch.3cfe656f4cd8@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/3cfe656f4cd84b5dc20cb237fe812701f6fab842
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index e53a9c61fa87..66e6b4b455ac 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -717,28 +717,26 @@ let
         inStore = true;
       };
 
-      pathWith =
+      pathWith = mkOptionType (
+        self:
         {
           inStore ? null,
           absolute ? null,
         }:
         throwIf (inStore != null && absolute != null && inStore && !absolute)
           "In pathWith, inStore means the path must be absolute"
-          mkOptionType
           {
             name = "path";
-            description = (
+            description =
               (if absolute == null then "" else (if absolute then "absolute " else "relative "))
               + "path"
               + (
                 if inStore == null then "" else (if inStore then " in the Nix store" else " not in the Nix store")
-              )
-            );
+              );
             descriptionClass = "noun";
 
             merge = mergeEqualOption;
-            functor = defaultFunctor "path" // {
-              type = pathWith;
+            functor = defaultFunctor self // {
               payload = { inherit inStore absolute; };
               binOp = lhs: rhs: if lhs == rhs then lhs else null;
             };
@@ -755,14 +753,15 @@ let
                     /. + builtins.unsafeDiscardStringContext x
                 );
                 isAbsolute = builtins.substring 0 1 (toString x) == "/";
-                isExpectedType = (
+                isExpectedType =
                   if inStore == null || inStore then isStringLike x else isString x # Do not allow a true path, which could be copied to the store later on.
-                );
+                ;
               in
               isExpectedType
               && (inStore == null || inStore == isInStore)
               && (absolute == null || absolute == isAbsolute);
-          };
+          }
+      );
 
       listOf =
         elemType:
