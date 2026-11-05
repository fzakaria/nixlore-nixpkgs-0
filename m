From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] lib/modules: avoid per-name lambdas when collecting unmatchedDefns
Date: Thu, 05 Nov 2026 00:39:08 +0000
Message-ID: <583396.patch.bdcc5f9a0b6f@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396/commits/bdcc5f9a0b6f3b28b55302c1029169ac795611d7
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea here is that, to construct unmatchedDefns, we use a combo of mapAttrs and mapAttrsToList over every name at every level.

But notice: almost all of those names are options with no unmatched definitions!

So, instead of doing that, we can have nested results prefix their own unmatched definitions, so the parent can concatenate them with catAttrs.

The wins here vs. last commit on that minimal NixOS config:

- 188k fewer envs
- 201k fewer function calls
- 7k fewer primop calls
- 7k fewer attrsets
- 1.4 MiB saved in attrset bytes

There are 3k more thunks, but we'll make that up with the next patches.
---
 lib/modules.nix | 54 ++++++++++++++++++++++++++-----------------------
 1 file changed, 29 insertions(+), 25 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 87037d86a4b5..bdacfe4a2c6b 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -7,6 +7,7 @@ let
     any
     attrByPath
     attrNames
+    attrValues
     catAttrs
     concatLists
     concatMap
@@ -961,44 +962,47 @@ let
               (head optionDecls).options.type.description or "<no description>"
             }' does not support nested options.\n${showRawDecls loc nonOptions}"
         else
-          mergeModules' loc decls (pushedDownDefinitionsByName.${name} or [ ])
+          let
+            nested = mergeModules' loc decls (pushedDownDefinitionsByName.${name} or [ ]);
+          in
+          {
+            matchedOptions = nested.matchedOptions;
+            # Prefix here rather than in the parent, so that the parent can
+            # concatenate the (mostly empty) lists without a function call per name.
+            unmatchedDefns =
+              if nested.unmatchedDefns == [ ] then
+                [ ]
+              else
+                map (def: def // { prefix = [ name ] ++ def.prefix; }) nested.unmatchedDefns;
+          }
       ) declsByName;
 
       matchedOptions = mapAttrs (n: v: v.matchedOptions) resultsByName;
-
-      # an attrset 'name' => list of unmatched definitions for 'name'
-      unmatchedDefnsByName =
-        # Propagate all unmatched definitions from nested option sets
-        mapAttrs (n: v: v.unmatchedDefns or [ ]) resultsByName
-        # Plus the definitions for the current prefix that don't have a matching option
-        // removeAttrs rawDefinitionsByName (attrNames matchedOptions);
     in
     {
       inherit matchedOptions;
 
-      # Transforms unmatchedDefnsByName into a list of definitions
       unmatchedDefns =
         if configs == [ ] then
           # When no config values exist, there can be no unmatched config, so
           # we short circuit and avoid evaluating more _options_ than necessary.
           [ ]
         else
-          concatLists (
-            mapAttrsToList (
-              name: defs:
-              if defs == [ ] then
-                defs
-              else
-                map (
-                  def:
-                  def
-                  // {
-                    # Set this so we know when the definition first left unmatched territory
-                    prefix = [ name ] ++ (def.prefix or [ ]);
-                  }
-                ) defs
-            ) unmatchedDefnsByName
-          );
+          let
+            # Definitions for the current prefix that don't have a matching option
+            rawUnmatched = removeAttrs rawDefinitionsByName (attrNames declsByName);
+          in
+          if rawUnmatched == { } then
+            concatLists (catAttrs "unmatchedDefns" (attrValues resultsByName))
+          else
+            # Interleave by name, to keep the order stable.
+            concatLists (
+              attrValues (
+                mapAttrs (n: v: v.unmatchedDefns or [ ]) resultsByName
+                # Set this so we know when the definition first left unmatched territory
+                // mapAttrs (name: map (def: def // { prefix = [ name ]; })) rawUnmatched
+              )
+            );
     };
 
   throwDeclarationTypeError =
