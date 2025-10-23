From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.makeOverridable: observe existing overriders in <pkg>.__overriders
Date: Thu, 23 Oct 2025 19:02:15 +0000
Message-ID: <454997.patch.97bb209a1a5a@nixpkgs.nixlore.dev>
In-Reply-To: <454997@nixpkgs.nixlore.dev>
References: <454997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454997/commits/97bb209a1a5a4b23578c7d433093fc88cc56220f
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index ce00e364ba76..02a2a956f41c 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -32,6 +32,8 @@ let
     extends
     toFunction
     id
+    genAttrs
+    subtractLists
     ;
   inherit (lib.strings) levenshtein levenshteinAtMost;
 
@@ -194,10 +196,19 @@ rec {
         );
         # Change the result of the function call by applying g to it
         overrideResult = g: makeOverridable (mirrorArgs (args: g (f args))) origArgs;
+        newOverriderNames =
+          filter (n: n != "override" && n != "overrideDerivation" && result ? ${n}) (
+            subtractLists (result.__overriders or [ ]) [ "overrideAttrs" ] ++ result.__overriders or [ ]
+          )
+          ++ [
+            "override"
+            "overrideDerivation"
+          ];
       in
       if isAttrs result then
         result
         // {
+          __overriders = newOverriderNames;
           override = overrideArgs;
           overrideDerivation = fdrv: overrideResult (x: overrideDerivation x fdrv);
           ${if result ? overrideAttrs then "overrideAttrs" else null} =
@@ -213,10 +224,16 @@ rec {
             #       design/tech debt issue: https://github.com/NixOS/nixpkgs/issues/273815
             fdrv: overrideResult (x: x.overrideAttrs fdrv);
         }
+        // optionalAttrs (result ? __overriders) (
+          genAttrs (filter (
+            x: x != "override" && x != "overrideAttrs" && x != "overrideDerivation" && result ? ${x}
+          ) result.__overriders) (name: fdrv: overrideResult (x: x.${name} fdrv))
+        )
       else if isFunction result then
         # Transform the result into a functor while propagating its arguments
         setFunctionArgs result (functionArgs result)
         // {
+          __overriders = newOverriderNames;
           override = overrideArgs;
         }
       else
