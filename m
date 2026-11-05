From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] lib/modules: reuse definitions that have no property to push down
Date: Thu, 05 Nov 2026 00:39:16 +0000
Message-ID: <583396.patch.8aa7491f56e2@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396/commits/8aa7491f56e2db1f15f13c4a1bc7d6ebe542eb03
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module configs passed to mergeModules' were `{ file, config }`, while
the definitions they are split into are `{ file, value }`.

Wins vs. parent:

- 14k fewer thunks
- 10k fewer attrsets
- 552 KiB saved in attrset bytes
---
 lib/modules.nix | 36 ++++++++++++++----------------------
 1 file changed, 14 insertions(+), 22 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index b09328349d54..a801d4c6cf68 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -761,6 +761,12 @@ let
       ) (functionArgs f)
     );
 
+  # Push down the properties of a definition's value. In the common case
+  # of no property to push down, the definition is reused as-is.
+  pushDownDefinition =
+    { file, value }@def:
+    if value ? _type then map (value: { inherit file value; }) (pushDownProperties value) else [ def ];
+
   /**
     Merge a list of modules.  This will recurse over the option
     declarations in all modules, combining them into a single set.
@@ -800,15 +806,15 @@ let
         { _file, config, ... }:
         # Fast path for the common case of no property to push down.
         if config ? _type then
-          map (c: {
+          map (value: {
             file = _file;
-            config = c;
+            inherit value;
           }) (pushDownProperties config)
         else
           [
             {
               file = _file;
-              inherit config;
+              value = config;
             }
           ]
       ) modules
@@ -843,15 +849,16 @@ let
       rawDefinitionsByName = zipAttrs (
         map (
           c:
-          if isAttrs c.config then
+          if isAttrs c.value then
             mapAttrs (n: value: {
               file = c.file;
               inherit value;
-            }) c.config
+            }) c.value
           else
             throw (
               messages.non_attrs_config {
-                inherit (c) file config;
+                inherit (c) file;
+                config = c.value;
                 inherit prefix;
               }
             )
@@ -951,22 +958,7 @@ let
           let
             # The definitions of 'name' with properties pushed down one level.
             nested = mergeModules' loc decls (
-              if rawDefinitionsByName ? ${name} then
-                concatMap (
-                  { file, value }:
-                  # Fast path for the common case of no property to push down.
-                  if value ? _type then
-                    map (config: { inherit file config; }) (pushDownProperties value)
-                  else
-                    [
-                      {
-                        inherit file;
-                        config = value;
-                      }
-                    ]
-                ) defns'
-              else
-                [ ]
+              if rawDefinitionsByName ? ${name} then concatMap pushDownDefinition defns' else [ ]
             );
           in
           {
