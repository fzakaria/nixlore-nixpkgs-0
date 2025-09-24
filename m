From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/modules: add 'index' to module.args of listOf submodule
Date: Wed, 24 Sep 2025 12:00:12 +0000
Message-ID: <445774.patch.df9aeab30a03@nixpkgs.nixlore.dev>
In-Reply-To: <445774@nixpkgs.nixlore.dev>
References: <445774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445774/commits/df9aeab30a0388ef1b37ac25867126b457ebdf2b
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 65 +++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 47 insertions(+), 18 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index c7136de7f2a6..c4a34227c610 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -719,27 +719,55 @@ let
             v2 =
               { loc, defs }:
               let
-                evals = filter (x: x.optionalValue ? value) (
-                  concatLists (
-                    imap1 (
-                      n: def:
-                      imap1 (
-                        m: def':
-                        (mergeDefinitions (loc ++ [ "[definition ${toString n}-entry ${toString m}]" ]) elemType [
-                          {
-                            inherit (def) file;
-                            value = def';
-                          }
-                        ])
-                      ) def.value
-                    ) defs
-                  )
-                );
+                evals =
+                  foldl'
+                    (acc: def: {
+                      # Problem: definitions lists dont have equal lengths -> maintain a total counter, to avoid re-iterating
+                      # Can we do this better? Previously we used concatLists which is optimized
+                      # Repeated list concatentation might be slow
+                      res =
+                        acc.res
+                        ++ imap1 (
+                          m: def':
+                          (mergeDefinitions (loc ++ [ "[definition ${toString acc.i}-entry ${toString m}]" ]) elemType (
+                            [
+                              {
+                                inherit (def) file;
+                                value = def';
+                              }
+                            ]
+                            ++ lib.optionals (elemType.name or null == "submodule") [
+                              {
+                                file = "<internal>";
+                                value = {
+                                  _module.args.index = acc.total + m - 1;
+                                };
+                              }
+                            ]
+                          ))
+                        ) def.value;
+                      total = acc.total + length def.value;
+                      i = acc.i + 1;
+                    })
+                    {
+                      res = [ ];
+                      total = 0;
+                      i = 0;
+                    }
+                    defs;
               in
               {
                 headError = checkDefsForError check loc defs;
-                value = map (x: x.optionalValue.value or x.mergedValue) evals;
-                valueMeta.list = map (v: v.checkedAndMerged.valueMeta) evals;
+                # Filtering doesn't affect submodules.
+                # Because the root of a submodule cannot be used with mkIf.
+                # If this worked, filtering would introduces paradoxons, for example:
+                # [ (mkIf (index == 0) { }) { } ]
+                value = map (x: x.optionalValue.value or x.mergedValue) (
+                  filter (x: x.optionalValue ? value) evals.res
+                );
+                valueMeta.list = map (v: v.checkedAndMerged.valueMeta) (
+                  filter (x: x.optionalValue ? value) evals.res
+                );
               };
           };
           emptyValue = {
@@ -1227,6 +1255,7 @@ let
                 # would be used, and use of `<` and `>` would break the XML document.
                 # It shouldn't cause an issue since this is cosmetic for the manual.
                 _module.args.name = lib.mkOptionDefault "‹name›";
+                _module.args.index = lib.mkOptionDefault "‹index›";
               }
             ]
             ++ modules;
