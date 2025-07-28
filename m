From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] WIP: lib.types.attrsWith: Add getElemType argument for name param
Date: Mon, 28 Jul 2025 20:49:02 +0000
Message-ID: <429189.patch.4cd56ede33a6@nixpkgs.nixlore.dev>
In-Reply-To: <429189@nixpkgs.nixlore.dev>
References: <429189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429189/commits/4cd56ede33a6980cd81b31bd8ff51f7776871cee
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 34 +++++++++++++++++++++-------------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index dcb536c4723b..5920d6baa004 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -796,8 +796,9 @@ let
                 inherit elemType lazy placeholder;
               };
         in
-        {
-          elemType,
+        args@{
+          elemType ? throw "Internal error: the implementation of attrsWith must refer to getElemType, not elemType.",
+          getElemType ? _name: elemType,
           lazy ? false,
           placeholder ? "name",
         }:
@@ -817,6 +818,7 @@ let
                   (
                     name: defs:
                     let
+                      elemType = getElemType name;
                       merged = mergeDefinitions (loc ++ [ name ]) elemType defs;
                       # mergedValue will trigger an appropriate error when accessed
                     in
@@ -831,7 +833,7 @@ let
                 loc: defs:
                 mapAttrs (n: v: v.value) (
                   filterAttrs (n: v: v ? value) (
-                    zipAttrsWith (name: defs: (mergeDefinitions (loc ++ [ name ]) elemType (defs)).optionalValue)
+                    zipAttrsWith (name: defs: (mergeDefinitions (loc ++ [ name ]) (getElemType name) (defs)).optionalValue)
                       # Push down position info.
                       (pushPositions defs)
                   )
@@ -840,23 +842,29 @@ let
           emptyValue = {
             value = { };
           };
-          getSubOptions = prefix: elemType.getSubOptions (prefix ++ [ "<${placeholder}>" ]);
-          getSubModules = elemType.getSubModules;
+          getSubOptions = prefix: (getElemType "<${placeholder}>").getSubOptions (prefix ++ [ "<${placeholder}>" ]);
+          getSubModules = if args?elemType then elemType.getSubModules else null;
           substSubModules =
             m:
             attrsWith {
               elemType = elemType.substSubModules m;
+              getElemType = name: (getElemType name).substSubModules m;
               inherit lazy placeholder;
             };
           functor =
-            (elemTypeFunctor "attrsWith" {
-              inherit elemType lazy placeholder;
-            })
-            // {
-              # Custom type merging required because of the "placeholder" attribute
-              inherit binOp;
-            };
-          nestedTypes.elemType = elemType;
+            if args ? elemType
+            then
+              elemTypeFunctor "attrsWith" { inherit elemType lazy placeholder; }
+              // {
+                # Custom type merging required because of the "placeholder" attribute
+                inherit binOp;
+              }
+            else
+              defaultFunctor "attrsWith" // { 
+                type = payload: types.attrsWith payload;
+                payload = args // { inherit lazy placeholder; };
+              };
+          nestedTypes = builtins.intersectAttrs { elemType = null; } args;
         };
 
       # TODO: deprecate this in the future:
