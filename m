From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] lib/modules: change warning to error for deprecated functions
Date: Wed, 02 Dec 2026 06:58:58 +0000
Message-ID: <596454.patch.4970146fbf93@nixpkgs.nixlore.dev>
In-Reply-To: <596454@nixpkgs.nixlore.dev>
References: <596454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596454/commits/4970146fbf93350fd11323ec14f256d7a35ed68a
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're going to be making some internal changes to these functions in the
next few commits, and even though they're deprecated with warnings,I'd
feel more comfortable if users couldn't access them.
---
 lib/modules.nix | 77 ++++++++++++++-----------------------------------
 1 file changed, 22 insertions(+), 55 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 936f4b214327..768f4c5117af 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -17,21 +17,22 @@ let
     filter
     foldl'
     functionArgs
-    getAttrFromPath
-    genericClosure
+    genAttrs
     genList
+    genericClosure
+    getAttrFromPath
     head
     id
     init
     isAttrs
     isFunction
-    oldestSupportedReleaseIsAtLeast
     isList
     isString
     last
     length
     mapAttrs
     mapAttrsToList
+    oldestSupportedReleaseIsAtLeast
     optional
     optionalAttrs
     optionalString
@@ -39,10 +40,10 @@ let
     recursiveUpdate
     remove
     reverseList
-    sort
-    sortOn
     seq
     setAttrByPath
+    sort
+    sortOn
     substring
     take
     trace
@@ -428,10 +429,10 @@ let
       loadModule =
         m:
         if isFunction m then
-          fallbackKey: unifyModuleSyntax' (applyModuleArgs' fallbackKey m) fallbackKey
+          fallbackKey: unifyModuleSyntax (applyModuleArgs' fallbackKey m) fallbackKey
         else if isAttrs m then
           if m._type or "module" == "module" then
-            unifyModuleSyntax' m
+            unifyModuleSyntax m
           else if m._type == "if" || m._type == "override" then
             loadModule { config = m; }
           else
@@ -462,7 +463,7 @@ let
             contents = import m;
             path = (toString m);
           in
-          unifyModuleSyntax' (
+          unifyModuleSyntax (
             if isFunction contents then applyModuleArgs' path contents else contents
           ) path path;
 
@@ -665,34 +666,6 @@ let
     Massage a module into canonical form, that is, a set consisting
     of ‘options’, ‘config’ and ‘imports’ attributes.
 
-    In the future, this will no longer be accessible outside of Nixpkgs.
-
-    # Inputs
-
-    `file`
-
-    : 1\. Function argument
-
-    `key`
-
-    : 2\. Function argument
-
-    `m`
-
-    : 3\. Function argument
-  */
-  unifyModuleSyntax =
-    file: key: m:
-    # Internal representation uses
-    unifyModuleSyntax' m key file;
-
-  /**
-    Massage a module into canonical form, that is, a set consisting
-    of ‘options’, ‘config’ and ‘imports’ attributes.
-
-    This is the same as `unifyModuleSyntax`, just with the order of the
-    parameters changed for better partial application.
-
     # Inputs
 
     `m`
@@ -707,7 +680,7 @@ let
 
     : 3\. Function argument
   */
-  unifyModuleSyntax' =
+  unifyModuleSyntax =
     let
       attrsToRemove = [
         "_class"
@@ -790,10 +763,6 @@ let
             removeAttrs m shorthandAttrsToRemove;
       };
 
-  # TODO: remove, now unused
-  applyModuleArgsIfFunction =
-    key: f: args@{ config, ... }: if isFunction f then applyModuleArgs args key f else f;
-
   # Module arguments are resolved in a strict manner when attribute set
   # deconstruction is used.  As the arguments are now defined with the
   # config._module.args option, the strictness used on the attribute
@@ -2485,22 +2454,20 @@ let
   };
 
   private =
-    mapAttrs
+    genAttrs
+      [
+        "dischargeProperties"
+        "mergeModules"
+        "mergeModules'"
+        "pushDownProperties"
+        "unifyModuleSyntax"
+        "applyModuleArgsIfFunction"
+        "collectModules"
+      ]
       (
         k:
-        warn "External use of `lib.modules.${k}` is deprecated. If your use case isn't covered by non-deprecated functions, we'd like to know more and perhaps support your use case well, instead of providing access to these low level functions. In this case please open an issue in https://github.com/nixos/nixpkgs/issues/."
-      )
-      {
-        inherit
-          applyModuleArgsIfFunction
-          dischargeProperties
-          mergeModules
-          mergeModules'
-          pushDownProperties
-          unifyModuleSyntax
-          ;
-        collectModules = collectModules null;
-      };
+        throw "External use of `lib.modules.${k}` is deprecated. If your use case isn't covered by non-deprecated functions, we'd like to know more and perhaps support your use case well, instead of providing access to these low level functions. In this case please open an issue in https://github.com/nixos/nixpkgs/issues/."
+      );
 
   /**
     Error messages produced by the module system.
