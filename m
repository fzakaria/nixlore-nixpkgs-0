From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] lib/modules/mergeModules': combine declsByName and resultsByName
Date: Tue, 10 Nov 2026 17:56:27 +0000
Message-ID: <586292.patch.db67eb1c6059@nixpkgs.nixlore.dev>
In-Reply-To: <586292@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292/commits/db67eb1c6059dd0bafecb48fe58c17ca99eb4e41
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can use zipAttrsWith to directly apply the mapAttrs for each list of
decls, rather than doing it separately. The only other place that
`declsByName` was used was for `attrNames`, which remain the same with
the new single transformation.
---
 lib/modules.nix | 217 ++++++++++++++++++++++++------------------------
 1 file changed, 109 insertions(+), 108 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 42e8d64dedb9..340b7d620926 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -892,24 +892,114 @@ let
     in
     prefix: modules: configs:
     let
-      # an attrset 'name' => list of submodules that declare ‘name’.
-      declsByName = zipAttrs (
-        map (
-          { _file, options, ... }:
-          if !(isAttrs options) then
-            throw ''
-              An option declaration for `${concatStringsSep "." prefix}' has type
-              `${typeOf options}' rather than an attribute set.
-              Did you mean to define this outside of `options'?
-            ''
-          else
-            mapAttrs (n: option: {
-              inherit _file;
-              pos = unsafeGetAttrPos n options;
-              options = option;
-            }) options
-        ) modules
-      );
+      # an attrset 'name' => results from all submodules that declare ‘name’.
+      resultsByName =
+        zipAttrsWith
+          (
+            name: decls:
+            # We're descending into attribute ‘name’.
+            let
+              loc = prefix ++ [ name ];
+              defns' = rawDefinitionsByName.${name} or [ ];
+              isOptionDecl =
+                m:
+                m.options ? _type
+                && (m.options._type == "option" || throwDeclarationTypeError loc m.options._type m._file);
+            in
+            # Fast path for the overwhelmingly common case: a single option declaration.
+            if length decls == 1 && (head decls).options._type or null == "option" then
+              {
+                matchedOptions = evalSingleOptionDecl loc (head decls) defns';
+              }
+            else if all isOptionDecl decls then
+              {
+                matchedOptions = evalOptionValue loc (mergeOptionDecls loc decls) defns';
+              }
+            # This may look like duplicate computations are performed,
+            # but testing with a minimal NixOS config (defined below):
+            #
+            # 1. In 87% of cases, the fast path above applies
+            # 2. In 12% of cases, there's only one decl and we short-circuit
+            # 3. In another 1% of cases, we loop again and short-circuit when
+            #    any isOptionDecl decls` fails
+            # 4. In the final case, we pass the `any` and have to refilter.
+            #    This only triggers in 2 of the 50000 calls to this function.
+            #
+            # The minimal config was defined with this expression:
+            #
+            # let nixos = import ./nixos/lib/eval-config.nix {
+            #   modules = [
+            #     ./nixos/modules/profiles/minimal.nix
+            #     {
+            #       fileSystems."/" = {
+            #         device = "/dev/sda1";
+            #         fsType = "ext4";
+            #       };
+            #       boot.loader.grub.devices = [ "/dev/sda" ];
+            #     }
+            #   ];
+            # }; in nixos.config.system.build.toplevel
+            else if length decls != 1 && any isOptionDecl decls then
+              let
+                optionDecls = filter isOptionDecl decls;
+              in
+              if
+                all (x: x.options.type.name or null == "submodule") optionDecls
+              # Raw options can only be merged into submodules. Merging into
+              # attrsets might be nice, but ambiguous. Suppose we have
+              # attrset as a `attrsOf submodule`. User declares option
+              # attrset.foo.bar, this could mean:
+              #  a. option `bar` is only available in `attrset.foo`
+              #  b. option `foo.bar` is available in all `attrset.*`
+              #  c. reject and require "<name>" as a reminder that it behaves like (b).
+              #  d. magically combine (a) and (c).
+              # All of the above are merely syntax sugar though.
+              then
+                {
+                  matchedOptions = evalOptionValue loc (mergeOptionDecls loc (map optionTreeToOption decls)) defns';
+                }
+              else
+                let
+                  nonOptions = filter (m: m.options._type or null != "option") decls;
+                in
+                throw "The option `${showOption loc}' in module `${(head optionDecls)._file}' would be a parent of the following options, but its type `${
+                  (head optionDecls).options.type.description or "<no description>"
+                }' does not support nested options.\n${showRawDecls loc nonOptions}"
+            else
+              let
+                # The definitions of 'name' with properties pushed down one level.
+                nested = mergeModules' loc decls (
+                  if rawDefinitionsByName ? ${name} then concatMap pushDownDefinition defns' else [ ]
+                );
+              in
+              {
+                matchedOptions = nested.matchedOptions;
+                # Prefix here rather than in the parent, so that the parent can
+                # concatenate the (mostly empty) lists without a function call per name.
+                unmatchedDefns =
+                  if nested.unmatchedDefns == [ ] then
+                    [ ]
+                  else
+                    map (def: def // { prefix = [ name ] ++ def.prefix; }) nested.unmatchedDefns;
+              }
+          )
+          (
+            map (
+              { _file, options, ... }:
+              if !(isAttrs options) then
+                throw ''
+                  An option declaration for `${concatStringsSep "." prefix}' has type
+                  `${typeOf options}' rather than an attribute set.
+                  Did you mean to define this outside of `options'?
+                ''
+              else
+                mapAttrs (n: option: {
+                  inherit _file;
+                  pos = unsafeGetAttrPos n options;
+                  options = option;
+                }) options
+            ) modules
+          );
 
       # extract the definitions for each loc
       rawDefinitionsByName = zipAttrs (
@@ -949,95 +1039,6 @@ let
             };
           };
 
-      resultsByName = mapAttrs (
-        name: decls:
-        # We're descending into attribute ‘name’.
-        let
-          loc = prefix ++ [ name ];
-          defns' = rawDefinitionsByName.${name} or [ ];
-          isOptionDecl =
-            m:
-            m.options ? _type
-            && (m.options._type == "option" || throwDeclarationTypeError loc m.options._type m._file);
-        in
-        # Fast path for the overwhelmingly common case: a single option declaration.
-        if length decls == 1 && (head decls).options._type or null == "option" then
-          {
-            matchedOptions = evalSingleOptionDecl loc (head decls) defns';
-          }
-        else if all isOptionDecl decls then
-          {
-            matchedOptions = evalOptionValue loc (mergeOptionDecls loc decls) defns';
-          }
-        # This may look like duplicate computations are performed,
-        # but testing with a minimal NixOS config (defined below):
-        #
-        # 1. In 87% of cases, the fast path above applies
-        # 2. In 12% of cases, there's only one decl and we short-circuit
-        # 3. In another 1% of cases, we loop again and short-circuit when
-        #    any isOptionDecl decls` fails
-        # 4. In the final case, we pass the `any` and have to refilter.
-        #    This only triggers in 2 of the 50000 calls to this function.
-        #
-        # The minimal config was defined with this expression:
-        #
-        # let nixos = import ./nixos/lib/eval-config.nix {
-        #   modules = [
-        #     ./nixos/modules/profiles/minimal.nix
-        #     {
-        #       fileSystems."/" = {
-        #         device = "/dev/sda1";
-        #         fsType = "ext4";
-        #       };
-        #       boot.loader.grub.devices = [ "/dev/sda" ];
-        #     }
-        #   ];
-        # }; in nixos.config.system.build.toplevel
-        else if length decls != 1 && any isOptionDecl decls then
-          let
-            optionDecls = filter isOptionDecl decls;
-          in
-          if
-            all (x: x.options.type.name or null == "submodule") optionDecls
-          # Raw options can only be merged into submodules. Merging into
-          # attrsets might be nice, but ambiguous. Suppose we have
-          # attrset as a `attrsOf submodule`. User declares option
-          # attrset.foo.bar, this could mean:
-          #  a. option `bar` is only available in `attrset.foo`
-          #  b. option `foo.bar` is available in all `attrset.*`
-          #  c. reject and require "<name>" as a reminder that it behaves like (b).
-          #  d. magically combine (a) and (c).
-          # All of the above are merely syntax sugar though.
-          then
-            {
-              matchedOptions = evalOptionValue loc (mergeOptionDecls loc (map optionTreeToOption decls)) defns';
-            }
-          else
-            let
-              nonOptions = filter (m: m.options._type or null != "option") decls;
-            in
-            throw "The option `${showOption loc}' in module `${(head optionDecls)._file}' would be a parent of the following options, but its type `${
-              (head optionDecls).options.type.description or "<no description>"
-            }' does not support nested options.\n${showRawDecls loc nonOptions}"
-        else
-          let
-            # The definitions of 'name' with properties pushed down one level.
-            nested = mergeModules' loc decls (
-              if rawDefinitionsByName ? ${name} then concatMap pushDownDefinition defns' else [ ]
-            );
-          in
-          {
-            matchedOptions = nested.matchedOptions;
-            # Prefix here rather than in the parent, so that the parent can
-            # concatenate the (mostly empty) lists without a function call per name.
-            unmatchedDefns =
-              if nested.unmatchedDefns == [ ] then
-                [ ]
-              else
-                map (def: def // { prefix = [ name ] ++ def.prefix; }) nested.unmatchedDefns;
-          }
-      ) declsByName;
-
       matchedOptions = mapAttrs (n: v: v.matchedOptions) resultsByName;
     in
     {
@@ -1051,7 +1052,7 @@ let
         else
           let
             # Definitions for the current prefix that don't have a matching option
-            rawUnmatched = removeAttrs rawDefinitionsByName (attrNames declsByName);
+            rawUnmatched = removeAttrs rawDefinitionsByName (attrNames resultsByName);
           in
           if rawUnmatched == { } then
             concatLists (catUnmatched (attrValues resultsByName))
