From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] lib.modules.unifyModuleSyntax: don't default to empty options
Date: Thu, 04 Jun 2026 15:52:05 +0000
Message-ID: <528010.patch.13ac4151f5f7@nixpkgs.nixlore.dev>
In-Reply-To: <528010@nixpkgs.nixlore.dev>
References: <528010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528010/commits/13ac4151f5f70a23b13680d932684121bda2f9b7
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 33 ++++++++++++++++++---------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index f868893979aa..1e7cfacd0bd6 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -699,7 +699,7 @@ let
           key = toString m.key or key;
           ${if m ? disabledModules then "disabledModules" else null} = m.disabledModules;
           ${if m ? imports then "imports" else null} = m.imports;
-          options = m.options or { };
+          ${if m ? options then "options" else null} = m.options;
           config = addFreeformType (addMeta (m.config or { }));
         }
     else
@@ -812,21 +812,24 @@ let
       declsByName = zipAttrs (
         map (
           module:
-          let
-            subtree = module.options;
-          in
-          if !(isAttrs subtree) then
-            throw ''
-              An option declaration for `${concatStringsSep "." prefix}' has type
-              `${typeOf subtree}' rather than an attribute set.
-              Did you mean to define this outside of `options'?
-            ''
+          if !module ? options then
+            { }
           else
-            mapAttrs (n: option: {
-              inherit (module) _file;
-              pos = unsafeGetAttrPos n subtree;
-              options = option;
-            }) subtree
+            let
+              subtree = module.options;
+            in
+            if !(isAttrs subtree) then
+              throw ''
+                An option declaration for `${concatStringsSep "." prefix}' has type
+                `${typeOf subtree}' rather than an attribute set.
+                Did you mean to define this outside of `options'?
+              ''
+            else
+              mapAttrs (n: option: {
+                inherit (module) _file;
+                pos = unsafeGetAttrPos n subtree;
+                options = option;
+              }) subtree
         ) modules
       );
 
