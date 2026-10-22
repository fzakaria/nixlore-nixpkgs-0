From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.modules: allocate less when merging modules
Date: Thu, 22 Oct 2026 09:21:30 +0000
Message-ID: <577256.patch.2879df53b88d@nixpkgs.nixlore.dev>
In-Reply-To: <577256@nixpkgs.nixlore.dev>
References: <577256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577256/commits/2879df53b88d17fe6d031a527c3dfbfe9a5fff73
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mergeModules' built pushedDownDefinitionsByName for every attribute of
every module's config, at every level of the option tree, but only used
it for the names that are not options. Push the properties down from
rawDefinitionsByName where they are needed instead. The order of the
definitions does not change.

Most options are declared once. Give mergeOptionDecls a fast path for
that case that skips the fold. Both paths share the helpers for the
declaration position and the submodules.

NixOS server config (openssh, nginx, postgresql, printing, docker),
evaluating `config.system.build.toplevel` with Nix 2.34.8:

| metric         | before    | after     | change |
|----------------|-----------|-----------|--------|
| nrThunks       | 7595091   | 7397479   | -2.6%  |
| values         | 11701755  | 11234966  | -4.0%  |
| function calls | 5003164   | 4785194   | -4.4%  |
| GC total bytes | 667035280 | 646794112 | -3.0%  |
| wall time      | 2.220 s   | 2.183 s   | -1.7%  |

Wall time is the mean of 15 hyperfine runs.

Minimal NixOS (profiles/minimal.nix): thunks -2.9%, values -4.5%,
function calls -4.6%.

Checked:
- the toplevel drvPath is identical with `documentation.nixos.enable =
  false` (with the docs on, the manual copies the nixpkgs source, so any
  edit to lib/ changes it);
- options.json of the server config is byte-identical;
- `loc`, `declarations`, `declarationPositions` and `options` of every
  option are identical;
- lib/tests/modules.sh and lib/tests/release.nix pass.

Assisted-by: Claude Code (claude-opus-5)
---
 lib/modules.nix | 159 +++++++++++++++++++++++++-----------------------
 1 file changed, 83 insertions(+), 76 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 64a86c55407f..10155be5a5c9 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -844,19 +844,6 @@ let
         ) configs;
         configs;
 
-      # an attrset 'name' => list of submodules that define ‘name’.
-      pushedDownDefinitionsByName = zipAttrsWith (n: concatLists) (
-        map (
-          module:
-          mapAttrs (
-            n: value:
-            map (config: {
-              inherit (module) file;
-              inherit config;
-            }) (pushDownProperties value)
-          ) module.config
-        ) checkedConfigs
-      );
       # extract the definitions for each loc
       rawDefinitionsByName = zipAttrs (
         map (
@@ -962,7 +949,7 @@ let
               (head optionDecls).options.type.description or "<no description>"
             }' does not support nested options.\n${showRawDecls loc nonOptions}"
         else
-          mergeModules' loc decls (pushedDownDefinitionsByName.${name} or [ ])
+          mergeModules' loc decls (pushDownDefinitions defns')
       ) declsByName;
 
       matchedOptions = mapAttrs (n: v: v.matchedOptions) resultsByName;
@@ -1027,6 +1014,15 @@ let
     in
     throw (concatStringsSep "\n\n" paragraphs);
 
+  # pushDownProperties for a list of definitions, keeping the file of each.
+  pushDownDefinitions = concatMap (
+    def:
+    map (config: {
+      inherit (def) file;
+      inherit config;
+    }) (pushDownProperties def.value)
+  );
+
   /**
     Merge multiple option declarations into a single declaration.  In
     general, there should be only one declaration of each option.
@@ -1051,74 +1047,85 @@ let
     : 2\. Function argument
   */
   mergeOptionDecls =
-    loc:
-    foldl'
-      (
-        res: opt:
-        let
-          typeSet =
-            if res ? type && opt.options ? type then
-              let
-                mergedType = res.type.typeMerge opt.options.type.functor;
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
-
-          bothHave = k: res ? ${k} && opt.options ? ${k};
-        in
-        if bothHave "default" || bothHave "example" || bothHave "description" || bothHave "apply" then
-          # Keep in sync with the same error above!
-          throw
-            "The option `${showOption loc}' in `${opt._file}' is already declared in ${showFiles res.declarations}."
-        else
+    loc: opts:
+    if length opts == 1 then
+      # Same result as the fold below, but cheaper. Most options are declared once.
+      let
+        opt = head opts;
+      in
+      opt.options
+      // {
+        inherit loc;
+        declarations = [ opt._file ];
+        declarationPositions = [ (declarationPosition opt) ];
+        options = declaredSubmodules opt;
+      }
+    else
+      foldl'
+        (
+          res: opt:
           let
-            getSubModules = opt.options.type.getSubModules or null;
-            submodules =
-              if getSubModules != null then
-                map (setDefaultModuleLocation opt._file) getSubModules ++ res.options
+            typeSet =
+              if res ? type && opt.options ? type then
+                let
+                  mergedType = res.type.typeMerge opt.options.type.functor;
+                in
+                if mergedType != null then
+                  {
+                    type = mergedType;
+                  }
+                else
+                  # Keep in sync with the same error below!
+                  throw
+                    "The option `${showOption loc}' in `${opt._file}' is already declared in ${showFiles res.declarations}."
               else
-                res.options;
+                { };
+
+            bothHave = k: res ? ${k} && opt.options ? ${k};
           in
-          opt.options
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
+          if bothHave "default" || bothHave "example" || bothHave "description" || bothHave "apply" then
+            # Keep in sync with the same error above!
+            throw
+              "The option `${showOption loc}' in `${opt._file}' is already declared in ${showFiles res.declarations}."
+          else
+            opt.options
+            // res
+            // {
+              declarations = res.declarations ++ [ opt._file ];
+              declarationPositions = res.declarationPositions ++ [ (declarationPosition opt) ];
+              options = declaredSubmodules opt ++ res.options;
+            }
+            // typeSet
+        )
+        {
+          inherit loc;
+          declarations = [ ];
+          declarationPositions = [ ];
+          options = [ ];
+        }
+        opts;
+
+  # In the case of modules that are generated dynamically, we won't
+  # have exact declaration lines; fall back to just the file being
+  # evaluated.
+  declarationPosition =
+    opt:
+    if opt.pos != null then
+      opt.pos
+    else
       {
-        inherit loc;
-        declarations = [ ];
-        declarationPositions = [ ];
-        options = [ ];
+        file = opt._file;
+        line = null;
+        column = null;
       };
 
+  declaredSubmodules =
+    opt:
+    let
+      getSubModules = opt.options.type.getSubModules or null;
+    in
+    if getSubModules != null then map (setDefaultModuleLocation opt._file) getSubModules else [ ];
+
   /**
     Merge all the definitions of an option to produce the final
     config value.
