From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] lib/modules/mergeModules': inline variable only used once in each path
Date: Tue, 10 Nov 2026 17:56:29 +0000
Message-ID: <586292.patch.5c35452daee1@nixpkgs.nixlore.dev>
In-Reply-To: <586292@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292/commits/5c35452daee19493571937b2415e0c3e0d0f2ff4
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes for worse readability, but saves on thunks.
---
 lib/modules.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index aa24198738a2..1c1b85b74bbf 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -900,7 +900,6 @@ let
             # We're descending into attribute ‘name’.
             let
               loc = prefix ++ [ name ];
-              defns' = rawDefinitionsByName.${name} or [ ];
               isOptionDecl =
                 m:
                 m.options ? _type
@@ -909,11 +908,13 @@ let
             # Fast path for the overwhelmingly common case: a single option declaration.
             if length decls == 1 && (head decls).options._type or null == "option" then
               {
-                matchedOptions = evalSingleOptionDecl loc (head decls) defns';
+                matchedOptions = evalSingleOptionDecl loc (head decls) (rawDefinitionsByName.${name} or [ ]);
               }
             else if all isOptionDecl decls then
               {
-                matchedOptions = evalOptionValue loc (mergeOptionDecls loc decls) defns';
+                matchedOptions = evalOptionValue loc (mergeOptionDecls loc decls) (
+                  rawDefinitionsByName.${name} or [ ]
+                );
               }
             # This may look like duplicate computations are performed,
             # but testing with a minimal NixOS config (defined below):
@@ -956,7 +957,9 @@ let
               # All of the above are merely syntax sugar though.
               then
                 {
-                  matchedOptions = evalOptionValue loc (mergeOptionDecls loc (map optionTreeToOption decls)) defns';
+                  matchedOptions = evalOptionValue loc (mergeOptionDecls loc (map optionTreeToOption decls)) (
+                    rawDefinitionsByName.${name} or [ ]
+                  );
                 }
               else
                 let
@@ -969,7 +972,10 @@ let
               let
                 # The definitions of 'name' with properties pushed down one level.
                 nested = mergeModules' loc decls (
-                  if rawDefinitionsByName ? ${name} then concatMap pushDownDefinition defns' else [ ]
+                  if rawDefinitionsByName ? ${name} then
+                    concatMap pushDownDefinition rawDefinitionsByName.${name}
+                  else
+                    [ ]
                 );
               in
               {
