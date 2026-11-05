From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] lib/modules/mergeModules: avoid defining empty unmatchedDefns
Date: Thu, 05 Nov 2026 08:14:01 +0000
Message-ID: <583510.patch.0888478846d5@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/0888478846d50205d6278dd8d4d91f53d5427109
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 967899b035af..653a63ab095e 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -904,7 +904,6 @@ let
         if all isOptionDecl decls then
           {
             matchedOptions = evalOptionValue loc (fixupOptionType loc (mergeOptionDecls loc decls)) defns';
-            unmatchedDefns = [ ];
           }
         # this may look like duplicate computations are performed, but testing
         # with a minimal NixOS config (defined below):
@@ -951,7 +950,6 @@ let
               matchedOptions = evalOptionValue loc (fixupOptionType loc (
                 mergeOptionDecls loc (map optionTreeToOption decls)
               )) defns';
-              unmatchedDefns = [ ];
             }
           else
             let
@@ -969,7 +967,7 @@ let
       # an attrset 'name' => list of unmatched definitions for 'name'
       unmatchedDefnsByName =
         # Propagate all unmatched definitions from nested option sets
-        mapAttrs (n: v: v.unmatchedDefns) resultsByName
+        mapAttrs (n: v: v.unmatchedDefns or [ ]) resultsByName
         # Plus the definitions for the current prefix that don't have a matching option
         // removeAttrs rawDefinitionsByName (attrNames matchedOptions);
     in
