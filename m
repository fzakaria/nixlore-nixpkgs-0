From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/48] lib/types: refactor submoduleWith
Date: Tue, 30 Sep 2025 17:02:35 +0000
Message-ID: <447536.patch.5dcafceb1dd1@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/5dcafceb1dd1e774bbd1f2e967d7993ea005ee55
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 5b3c2d3c407d..7df538bd4202 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1239,7 +1239,8 @@ let
             mergedOption.type;
       };
 
-      submoduleWith =
+      submoduleWith = mkOptionType (
+        self:
         {
           modules,
           specialArgs ? { },
@@ -1297,7 +1298,7 @@ let
 
           check = x: isAttrs x || isFunction x || path.check x;
         in
-        mkOptionType {
+        {
           inherit name;
           description =
             if description != null then
@@ -1339,12 +1340,10 @@ let
           getSubOptions =
             prefix:
             let
-              docsEval = (
-                base.extendModules {
-                  inherit prefix;
-                  modules = [ noCheckForDocsModule ];
-                }
-              );
+              docsEval = base.extendModules {
+                inherit prefix;
+                modules = [ noCheckForDocsModule ];
+              };
               # Intentionally shadow the freeformType from the possibly *checked*
               # configuration. See `noCheckForDocsModule` comment.
               inherit (docsEval._module) freeformType;
@@ -1359,7 +1358,7 @@ let
           getSubModules = modules;
           substSubModules =
             m:
-            submoduleWith (
+            self.__constructor__ (
               attrs
               // {
                 modules = m;
@@ -1368,8 +1367,7 @@ let
           nestedTypes = lib.optionalAttrs (freeformType != null) {
             freeformType = freeformType;
           };
-          functor = defaultFunctor name // {
-            type = types.submoduleWith;
+          functor = defaultFunctor self // {
             payload = {
               inherit
                 modules
@@ -1420,7 +1418,8 @@ let
                   throw "A submoduleWith option is declared multiple times with conflicting descriptions";
             };
           };
-        };
+        }
+      );
 
       # A value from a set of allowed ones.
       enum =
