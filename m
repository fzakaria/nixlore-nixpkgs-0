From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: avoid redundant bothHave closure and opt.options
Date: Mon, 02 Nov 2026 22:22:51 +0000
Message-ID: <582387.c6589977176@nixpkgs.nixlore.dev>
In-Reply-To: <582387@nixpkgs.nixlore.dev>
References: <582387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582387#issuecomment-6589977176
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried out inlining for `length == 1`. Seems to be very meaningful for my config.
```json
{
  "attrset": {
    "lookups": "-0.01%",
    "merges": "-6.07%",
    "mergeCopies": "-0.95%"
  },
  "list": {
    "concats": "-0.1%"
  },
  "parser": {
    "expressions": "+0%"
  },
  "memoryBytes": {
    "envs": "-1.27%",
    "list": null,
    "sets": "-1.24%",
    "symbols": null,
    "values": "-1.18%",
    "total": "-1.2%"
  },
  "speed": {
    "primops": "+0%",
    "functionCalls": "-1.68%",
    "thunksMade": "-1.06%",
    "thunksAvoided": "-0.83%"
  }
}
```
Here's the patch:
```patch
From 361005b4ed1093223e37b6bde6f3ca3705445a10 Mon Sep 17 00:00:00 2001
From: Eman Resu <elevenaka11@gmail.com>
Date: Mon, 2 Nov 2026 17:17:08 -0500
Subject: [PATCH] lib/modules: special-case a single declaration for
 mergeOptionDecls

---
 lib/modules.nix | 162 ++++++++++++++++++++++++++++--------------------
 1 file changed, 94 insertions(+), 68 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 95a5ef065eba..ec808c86bc00 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1051,75 +1051,101 @@ let
     : 2\. Function argument
   */
   mergeOptionDecls =
-    loc:
-    foldl'
-      (
-        res: opt:
-        let
-          optOptions = opt.options;
-          typeSet =
-            if res ? type && optOptions ? type then
-              let
-                mergedType = res.type.typeMerge optOptions.type.functor;
-              in
-              if mergedType != null then
-                {
-                  type = mergedType;
-                }
-              else
-                # Keep in sync with the same error below!
-                throw
-                  "The option `${showOption loc}' in `${opt._file}' is already declared in ${showFiles res.declarations}."
-            else
-              { };
-          getSubModules = optOptions.type.getSubModules or null;
-          submodules =
-            if getSubModules != null then
-              map (setDefaultModuleLocation opt._file) getSubModules ++ res.options
-            else
-              res.options;
-        in
-        if
-          (res ? default && optOptions ? default)
-          || (res ? example && optOptions ? example)
-          || (res ? description && optOptions ? description)
-          || (res ? apply && optOptions ? apply)
-        then
-          # Keep in sync with the same error above!
-          throw
-            "The option `${showOption loc}' in `${opt._file}' is already declared in ${showFiles res.declarations}."
-        else
-          optOptions
-          // res
-          // {
-            declarations = res.declarations ++ [ opt._file ];
-            # In the case of modules that are generated dynamically, we won't
-            # have exact declaration lines; fall back to just the file being
-            # evaluated.
-            declarationPositions =
-              res.declarationPositions
-              ++ (
-                if opt.pos != null then
-                  [ opt.pos ]
-                else
-                  [
-                    {
-                      file = opt._file;
-                      line = null;
-                      column = null;
-                    }
-                  ]
-              );
-            options = submodules;
-          }
-          // typeSet
-      )
-      {
+    loc: decls:
+    if length decls == 1 then
+      let
+        opt = head decls;
+        optOptions = opt.options;
+        getSubModules = optOptions.type.getSubModules or null;
+      in
+      optOptions
+      // {
         inherit loc;
-        declarations = [ ];
-        declarationPositions = [ ];
-        options = [ ];
-      };
+        declarations = [ opt._file ];
+        declarationPositions =
+          if opt.pos != null then
+            [ opt.pos ]
+          else
+            [
+              {
+                file = opt._file;
+                line = null;
+                column = null;
+              }
+            ];
+        options =
+          if getSubModules != null then map (setDefaultModuleLocation opt._file) getSubModules else [ ];
+      }
+    else
+      foldl'
+        (
+          res: opt:
+          let
+            optOptions = opt.options;
+            typeSet =
+              if res ? type && optOptions ? type then
+                let
+                  mergedType = res.type.typeMerge optOptions.type.functor;
+                in
+                if mergedType != null then
+                  {
+                    type = mergedType;
+                  }
+                else
+                  # Keep in sync with the same error below!
+                  throw
+                    "The option `${showOption loc}' in `${opt._file}' is already declared in ${showFiles res.declarations}."
+              else
+                { };
+            getSubModules = optOptions.type.getSubModules or null;
+            submodules =
+              if getSubModules != null then
+                map (setDefaultModuleLocation opt._file) getSubModules ++ res.options
+              else
+                res.options;
+          in
+          if
+            (res ? default && optOptions ? default)
+            || (res ? example && optOptions ? example)
+            || (res ? description && optOptions ? description)
+            || (res ? apply && optOptions ? apply)
+          then
+            # Keep in sync with the same error above!
+            throw
+              "The option `${showOption loc}' in `${opt._file}' is already declared in ${showFiles res.declarations}."
+          else
+            optOptions
+            // res
+            // {
+              declarations = res.declarations ++ [ opt._file ];
+              # In the case of modules that are generated dynamically, we won't
+              # have exact declaration lines; fall back to just the file being
+              # evaluated.
+              declarationPositions =
+                res.declarationPositions
+                ++ (
+                  if opt.pos != null then
+                    [ opt.pos ]
+                  else
+                    [
+                      {
+                        file = opt._file;
+                        line = null;
+                        column = null;
+                      }
+                    ]
+                );
+              options = submodules;
+            }
+            // typeSet
+        )
+        {
+          inherit loc;
+          declarations = [ ];
+          declarationPositions = [ ];
+          options = [ ];
+        }
+        decls;
 
   /**
     Merge all the definitions of an option to produce the final
-- 
2.56.0
```
