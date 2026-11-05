From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] lib/modules: derive pushed-down definitions from rawDefinitionsByName
Date: Thu, 05 Nov 2026 00:39:09 +0000
Message-ID: <583396.patch.9d547c808934@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396/commits/9d547c8089341c9dfbd416420bbe55ac67c6134b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need to iterate a second time; we can check that each config
is an attribute set **while** building rawDefinitionsByName.

That check runs at every level, including the root, so the duplicate
root-level check in mergeModules can go too. This also restores the
check for direct callers of mergeModules'.

The pushed-down definitions are only needed when descending into a name,
so build them right there, and only if that name has any definitions.

The wins here vs. last commit on that minimal NixOS config:

- 9k fewer envs
- 40k fewer thunks
- 9k fewer function calls
- 41k fewer primop calls
- 11k fewer attrsets
- 600 KiB saved in attrset bytes

Pareto improvement.
---
 lib/modules.nix | 66 ++++++++++++++++++++-----------------------------
 1 file changed, 27 insertions(+), 39 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index bdacfe4a2c6b..d9fc9da63ab5 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -799,16 +799,7 @@ let
         m:
         map (config: {
           file = m._file;
-          config =
-            if isAttrs config then
-              config
-            else
-              throw (
-                messages.non_attrs_config {
-                  inherit config prefix;
-                  file = m._file;
-                }
-              );
+          inherit config;
         }) (pushDownProperties m.config)
       ) modules
     );
@@ -838,37 +829,22 @@ let
         ) modules
       );
 
-      # an attrset 'name' => list of submodules that define ‘name’.
-      pushedDownDefinitionsByName = zipAttrsWith (n: concatLists) (
-        map (
-          module:
-          mapAttrs (
-            n: value:
-            map (config: {
-              file = module.file;
-              config =
-                if isAttrs config then
-                  config
-                else
-                  throw (
-                    messages.non_attrs_config {
-                      inherit config;
-                      prefix = prefix ++ [ n ];
-                      file = module.file;
-                    }
-                  );
-            }) (pushDownProperties value)
-          ) module.config
-        ) configs
-      );
       # extract the definitions for each loc
       rawDefinitionsByName = zipAttrs (
         map (
-          module:
-          mapAttrs (n: value: {
-            file = module.file;
-            inherit value;
-          }) module.config
+          c:
+          if isAttrs c.config then
+            mapAttrs (n: value: {
+              file = c.file;
+              inherit value;
+            }) c.config
+          else
+            throw (
+              messages.non_attrs_config {
+                inherit (c) file config;
+                inherit prefix;
+              }
+            )
         ) configs
       );
 
@@ -963,7 +939,19 @@ let
             }' does not support nested options.\n${showRawDecls loc nonOptions}"
         else
           let
-            nested = mergeModules' loc decls (pushedDownDefinitionsByName.${name} or [ ]);
+            # The definitions of 'name' with properties pushed down one level.
+            nested = mergeModules' loc decls (
+              if rawDefinitionsByName ? ${name} then
+                concatMap (
+                  def:
+                  map (config: {
+                    file = def.file;
+                    inherit config;
+                  }) (pushDownProperties def.value)
+                ) defns'
+              else
+                [ ]
+            );
           in
           {
             matchedOptions = nested.matchedOptions;
