From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] lib/modules: move recursive case higher up
Date: Wed, 02 Dec 2026 06:58:53 +0000
Message-ID: <596454.patch.0797c2b6a505@nixpkgs.nixlore.dev>
In-Reply-To: <596454@nixpkgs.nixlore.dev>
References: <596454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596454/commits/0797c2b6a5056e0d106d845a24c9f14fe2b69801
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens second-most after a single option decl, so handling it
earlier helps for skipping conditions.
---
 lib/modules.nix | 118 ++++++++++++++++++++++++------------------------
 1 file changed, 59 insertions(+), 59 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 61c70b391604..97a1189c4f66 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -917,8 +917,34 @@ let
           (
             name: decls:
             # We're descending into attribute ‘name’.
-            # Fast path for the overwhelmingly common case: a single option declaration.
+            #
+            # This chain of conditions may look like duplicate computations are
+            # performed, but testing with a minimal NixOS config (defined below)
+            # that makes 75,000 calls to this function, we have:
+            #
+            # 1. A single option decl in 88% of calls
+            # 2. No option decls in 11% of calls.
+            # 3. Multiple option decls (either some or all) in 14 calls
+            #
+            # We only have to loop again for case 3, so duplication
+            # in 14 cases is fine.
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
             if length decls == 1 && (head decls).options._type or null == "option" then
+              # Fast path for the overwhelmingly common case: a single option declaration.
               {
                 matchedOptions = evalSingleOptionDecl (prefix ++ [ name ]) (head decls) (
                   rawDefinitionsByName.${name} or [ ]
@@ -932,52 +958,43 @@ let
                   m.options ? _type
                   && (m.options._type == "option" || throwDeclarationTypeError loc m.options._type m._file);
               in
-              if all isOptionDecl decls then
-                {
-                  matchedOptions = evalOptionValue loc (mergeOptionDecls loc decls) (
-                    rawDefinitionsByName.${name} or [ ]
+              if !any isOptionDecl decls then
+                let
+                  # The definitions of 'name' with properties pushed down one level.
+                  nested = mergeModules' loc decls (
+                    if rawDefinitionsByName ? ${name} then pushDownDefinitions rawDefinitionsByName.${name} else [ ]
                   );
+                in
+                {
+                  matchedOptions = nested.matchedOptions;
+                  # Prefix here rather than in the parent, so that the parent can
+                  # concatenate the (mostly empty) lists without a function call per name.
+                  unmatchedDefns =
+                    if nested.unmatchedDefns == [ ] then
+                      [ ]
+                    else
+                      map (def: def // { prefix = [ name ] ++ def.prefix; }) nested.unmatchedDefns;
                 }
-              # This may look like duplicate computations are performed,
-              # but testing with a minimal NixOS config (defined below):
-              #
-              # 1. In 87% of cases, the fast path above applies
-              # 2. In 12% of cases, there's only one decl and we short-circuit
-              # 3. In another 1% of cases, we loop again and short-circuit when
-              #    any isOptionDecl decls` fails
-              # 4. In the final case, we pass the `any` and have to refilter.
-              #    This only triggers in 2 of the 50000 calls to this function.
-              #
-              # The minimal config was defined with this expression:
-              #
-              # let nixos = import ./nixos/lib/eval-config.nix {
-              #   modules = [
-              #     ./nixos/modules/profiles/minimal.nix
-              #     {
-              #       fileSystems."/" = {
-              #         device = "/dev/sda1";
-              #         fsType = "ext4";
-              #       };
-              #       boot.loader.grub.devices = [ "/dev/sda" ];
-              #     }
-              #   ];
-              # }; in nixos.config.system.build.toplevel
-              else if length decls != 1 && any isOptionDecl decls then
+              else
                 let
                   optionDecls = filter isOptionDecl decls;
                 in
-                if
-                  all (x: x.options.type.name or null == "submodule") optionDecls
-                # Raw options can only be merged into submodules. Merging into
-                # attrsets might be nice, but ambiguous. Suppose we have
-                # attrset as a `attrsOf submodule`. User declares option
-                # attrset.foo.bar, this could mean:
-                #  a. option `bar` is only available in `attrset.foo`
-                #  b. option `foo.bar` is available in all `attrset.*`
-                #  c. reject and require "<name>" as a reminder that it behaves like (b).
-                #  d. magically combine (a) and (c).
-                # All of the above are merely syntax sugar though.
-                then
+                if length optionDecls == length decls then
+                  {
+                    matchedOptions = evalOptionValue loc (mergeOptionDecls loc decls) (
+                      rawDefinitionsByName.${name} or [ ]
+                    );
+                  }
+                else if all (x: x.options.type.name or null == "submodule") optionDecls then
+                  # Raw options can only be merged into submodules. Merging into
+                  # attrsets might be nice, but ambiguous. Suppose we have
+                  # attrset as a `attrsOf submodule`. User declares option
+                  # attrset.foo.bar, this could mean:
+                  #  a. option `bar` is only available in `attrset.foo`
+                  #  b. option `foo.bar` is available in all `attrset.*`
+                  #  c. reject and require "<name>" as a reminder that it behaves like (b).
+                  #  d. magically combine (a) and (c).
+                  # All of the above are merely syntax sugar though.
                   {
                     matchedOptions = evalOptionValue loc (mergeOptionDecls loc (map optionTreeToOption decls)) (
                       rawDefinitionsByName.${name} or [ ]
@@ -990,23 +1007,6 @@ let
                   throw "The option `${showOption loc}' in module `${(head optionDecls)._file}' would be a parent of the following options, but its type `${
                     (head optionDecls).options.type.description or "<no description>"
                   }' does not support nested options.\n${showRawDecls loc nonOptions}"
-              else
-                let
-                  # The definitions of 'name' with properties pushed down one level.
-                  nested = mergeModules' loc decls (
-                    if rawDefinitionsByName ? ${name} then pushDownDefinitions rawDefinitionsByName.${name} else [ ]
-                  );
-                in
-                {
-                  matchedOptions = nested.matchedOptions;
-                  # Prefix here rather than in the parent, so that the parent can
-                  # concatenate the (mostly empty) lists without a function call per name.
-                  unmatchedDefns =
-                    if nested.unmatchedDefns == [ ] then
-                      [ ]
-                    else
-                      map (def: def // { prefix = [ name ] ++ def.prefix; }) nested.unmatchedDefns;
-                }
           )
           (
             map (
