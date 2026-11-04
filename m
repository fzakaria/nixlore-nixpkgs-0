From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] lib/modules/collectModules: only pass `args` once
Date: Wed, 04 Nov 2026 06:37:52 +0000
Message-ID: <583020.patch.855f47f80795@nixpkgs.nixlore.dev>
In-Reply-To: <583020@nixpkgs.nixlore.dev>
References: <583020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583020/commits/855f47f80795922641b41d9711da60baa879259a
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves unnecessary function calls, since args are always constant.
---
 lib/modules.nix | 31 ++++++++++++++++++-------------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index ec808c86bc00..1270ecba894b 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -414,19 +414,20 @@ let
   # Collects all modules recursively through `import` statements, filtering out
   # all modules in disabledModules.
   collectModules =
-    class:
+    class: modulesPath: initialModules: args:
     let
+      applyModuleArgs' = applyModuleArgs args;
 
       # Like unifyModuleSyntax, but also imports paths and calls functions if necessary
       loadModule =
-        args: fallbackFile: fallbackKey: m:
+        fallbackFile: fallbackKey: m:
         if isFunction m then
-          unifyModuleSyntax fallbackFile fallbackKey (applyModuleArgs fallbackKey m args)
+          unifyModuleSyntax fallbackFile fallbackKey (applyModuleArgs' fallbackKey m)
         else if isAttrs m then
           if m._type or "module" == "module" then
             unifyModuleSyntax fallbackFile fallbackKey m
           else if m._type == "if" || m._type == "override" then
-            loadModule args fallbackFile fallbackKey { config = m; }
+            loadModule fallbackFile fallbackKey { config = m; }
           else
             throw (
               messages.not_a_module {
@@ -448,8 +449,11 @@ let
           in
           throw "Module imports can't be nested lists. Perhaps you meant to remove one level of lists? Definitions: ${showDefs defs}"
         else
+          let
+            contents = import m;
+          in
           unifyModuleSyntax (toString m) (toString m) (
-            applyModuleArgsIfFunction (toString m) (import m) args
+            if isFunction contents then applyModuleArgs' (toString m) contents else contents
           );
 
       checkModule =
@@ -530,13 +534,13 @@ let
             inherit modules;
           };
         in
-        parentFile: parentKey: initialModules: args:
+        parentFile: parentKey: initialModules:
         collectResults (
           imap1 (
             n: x:
             let
-              module = checkModule (loadModule args parentFile "${parentKey}:anon-${toString n}" x);
-              collectedImports = collectStructuredModules module._file module.key module.imports args;
+              module = checkModule (loadModule parentFile "${parentKey}:anon-${toString n}" x);
+              collectedImports = collectStructuredModules module._file module.key module.imports;
             in
             {
               key = module.key;
@@ -600,12 +604,12 @@ let
         in
         map toModuleGraph (filter (x: x.key != "lib/modules.nix") modules);
     in
-    modulesPath: initialModules: args: {
-      modules = filterModules modulesPath (collectStructuredModules unknownModule "" initialModules args);
+    {
+      modules = filterModules modulesPath (collectStructuredModules unknownModule "" initialModules);
       # Intentionally not shared with `modules` above: this allows
       # the return value of `collectStructuredModules`
       # to be garbage collected after `filterModules` returns.
-      graph = toGraph modulesPath (collectStructuredModules unknownModule "" initialModules args);
+      graph = toGraph modulesPath (collectStructuredModules unknownModule "" initialModules);
     };
 
   /**
@@ -719,12 +723,13 @@ let
         config = addFreeformType (removeAttrs m shorthandAttrsToRemove);
       };
 
+  # TODO: remove, now unused
   applyModuleArgsIfFunction =
-    key: f: args@{ config, ... }: if isFunction f then applyModuleArgs key f args else f;
+    key: f: args@{ config, ... }: if isFunction f then applyModuleArgs args key f else f;
 
   applyModuleArgs =
-    key: f:
     args@{ config, ... }:
+    key: f:
     let
       # Module arguments are resolved in a strict manner when attribute set
       # deconstruction is used.  As the arguments are now defined with the
