From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] lib/modules: destructure the declaration in evalSingleOptionDecl
Date: Thu, 05 Nov 2026 00:39:19 +0000
Message-ID: <583396.patch.d5a8e49611e1@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396/commits/d5a8e49611e17f652717bf758a7dd91be8d600e3
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wins vs. parent:

- 44k fewer thunks
- 24k fewer lookups
---
 lib/modules.nix | 35 ++++++++++++++++++++---------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 4773db81ac13..911ca6e116dc 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1128,42 +1128,47 @@ let
   # evalOptionValue loc (mergeOptionDecls loc [ decl ]) defs,
   # but with a single attribute set update. Keep in sync with evalOptionValue.
   evalSingleOptionDecl =
-    loc: decl: defs:
+    loc:
+    {
+      _file,
+      pos,
+      options,
+    }:
+    defs:
     let
-      optOptions = decl.options;
-      getSubModules = optOptions.type.getSubModules or null;
+      getSubModules = options.type.getSubModules or null;
       type =
         if getSubModules != null then
-          optOptions.type.substSubModules (map (setDefaultModuleLocation decl._file) getSubModules)
+          options.type.substSubModules (map (setDefaultModuleLocation _file) getSubModules)
         else
-          optOptions.type or types.unspecified;
+          options.type or types.unspecified;
       defs' =
-        if optOptions ? default then
+        if options ? default then
           [
             {
-              file = decl._file;
-              value = mkOptionDefault optOptions.default;
+              file = _file;
+              value = mkOptionDefault options.default;
             }
           ]
           ++ defs
         else
           defs;
       res =
-        if optOptions.readOnly or false && length defs' > 1 then
+        if options.readOnly or false && length defs' > 1 then
           throwReadOnly loc type defs'
         else
           mergeDefinitions loc type defs';
 
-      opt = optOptions // {
+      opt = options // {
         inherit loc type;
-        declarations = [ decl._file ];
+        declarations = [ _file ];
         declarationPositions = [
           (
-            if decl.pos != null then
-              decl.pos
+            if pos != null then
+              pos
             else
               {
-                file = decl._file;
+                file = _file;
                 line = null;
                 column = null;
               }
@@ -1171,7 +1176,7 @@ let
         ];
         options = [ ];
         value = addErrorContext "while evaluating the option `${showOption loc}':" (
-          if optOptions ? apply then optOptions.apply res.mergedValue else res.mergedValue
+          if options ? apply then options.apply res.mergedValue else res.mergedValue
         );
         highestPrio = res.defsFinal'.highestPrio;
         definitions = catAttrs "value" res.defsFinal;
