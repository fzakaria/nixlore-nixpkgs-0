From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] lib/modules/mergeModules: inline variables only used once
Date: Wed, 04 Nov 2026 06:37:56 +0000
Message-ID: <583020.patch.7e30e5e2408f@nixpkgs.nixlore.dev>
In-Reply-To: <583020@nixpkgs.nixlore.dev>
References: <583020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583020/commits/7e30e5e2408fc4ac840b57b95a227ac44394091b
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 9498702dcdcf..6f152c375930 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -903,11 +903,8 @@ let
             && (m.options._type == "option" || throwDeclarationTypeError loc m.options._type m._file);
         in
         if all isOptionDecl decls then
-          let
-            opt = fixupOptionType loc (mergeOptionDecls loc decls);
-          in
           {
-            matchedOptions = evalOptionValue loc opt defns';
+            matchedOptions = evalOptionValue loc (fixupOptionType loc (mergeOptionDecls loc decls)) defns';
             unmatchedDefns = [ ];
           }
         # this may look like duplicate computations are performed, but testing
@@ -951,11 +948,10 @@ let
           #  d. magically combine (a) and (c).
           # All of the above are merely syntax sugar though.
           then
-            let
-              opt = fixupOptionType loc (mergeOptionDecls loc (map optionTreeToOption decls));
-            in
             {
-              matchedOptions = evalOptionValue loc opt defns';
+              matchedOptions = evalOptionValue loc (fixupOptionType loc (
+                mergeOptionDecls loc (map optionTreeToOption decls)
+              )) defns';
               unmatchedDefns = [ ];
             }
           else
