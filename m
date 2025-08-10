From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: calculate article to use in functionTo description
Date: Sun, 10 Aug 2025 21:50:45 +0000
Message-ID: <432639.patch.b8a5e34af195@nixpkgs.nixlore.dev>
In-Reply-To: <432639@nixpkgs.nixlore.dev>
References: <432639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432639/commits/b8a5e34af195b910a78b7ff8de6498fc642d6ccb
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `a(n)` form may be a bit confusing to a reader.
---
 lib/types.nix | 66 +++++++++++++++++++++++++++++----------------------
 1 file changed, 37 insertions(+), 29 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index dcb536c4723b..b422df3fba6f 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1047,35 +1047,43 @@ let
 
       functionTo =
         elemType:
-        mkOptionType {
-          name = "functionTo";
-          description = "function that evaluates to a(n) ${
-            optionDescriptionPhrase (class: class == "noun" || class == "composite") elemType
-          }";
-          descriptionClass = "composite";
-          check = isFunction;
-          merge = loc: defs: {
-            # An argument attribute has a default when it has a default in all definitions
-            __functionArgs = lib.zipAttrsWith (_: lib.all (x: x)) (
-              lib.map (fn: lib.functionArgs fn.value) defs
-            );
-            __functor =
-              _: callerArgs:
-              (mergeDefinitions (loc ++ [ "<function body>" ]) elemType (
-                map (fn: {
-                  inherit (fn) file;
-                  value = fn.value callerArgs;
-                }) defs
-              )).mergedValue;
-          };
-          getSubOptions = prefix: elemType.getSubOptions (prefix ++ [ "<function body>" ]);
-          getSubModules = elemType.getSubModules;
-          substSubModules = m: functionTo (elemType.substSubModules m);
-          functor = (elemTypeFunctor "functionTo" { inherit elemType; }) // {
-            type = payload: types.functionTo payload.elemType;
-          };
-          nestedTypes.elemType = elemType;
-        };
+        mkOptionType (
+          let
+            optionDescription = optionDescriptionPhrase (
+              class: class == "noun" || class == "composite"
+            ) elemType;
+            firstOptionDescriptionLetter = lib.strings.toLower (builtins.substring 0 1 optionDescription);
+            optionDescriptionPrefix =
+              if elem firstOptionDescriptionLetter (lib.strings.stringToCharacters "aeiou") then "an" else "a";
+          in
+          {
+            name = "functionTo";
+            description = "function that evaluates to ${optionDescriptionPrefix} ${optionDescription}";
+            descriptionClass = "composite";
+            check = isFunction;
+            merge = loc: defs: {
+              # An argument attribute has a default when it has a default in all definitions
+              __functionArgs = lib.zipAttrsWith (_: lib.all (x: x)) (
+                lib.map (fn: lib.functionArgs fn.value) defs
+              );
+              __functor =
+                _: callerArgs:
+                (mergeDefinitions (loc ++ [ "<function body>" ]) elemType (
+                  map (fn: {
+                    inherit (fn) file;
+                    value = fn.value callerArgs;
+                  }) defs
+                )).mergedValue;
+            };
+            getSubOptions = prefix: elemType.getSubOptions (prefix ++ [ "<function body>" ]);
+            getSubModules = elemType.getSubModules;
+            substSubModules = m: functionTo (elemType.substSubModules m);
+            functor = (elemTypeFunctor "functionTo" { inherit elemType; }) // {
+              type = payload: types.functionTo payload.elemType;
+            };
+            nestedTypes.elemType = elemType;
+          }
+        );
 
       # A submodule (like typed attribute set). See NixOS manual.
       submodule =
