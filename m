From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/48] lib/types: refactor deferredModuleWith
Date: Tue, 30 Sep 2025 17:02:34 +0000
Message-ID: <447536.patch.da30bd9c1b07@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/da30bd9c1b07585add073afd417b2c6d39c05ef3
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index c7f2ac2b29d1..5b3c2d3c407d 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1167,11 +1167,12 @@ let
       # A module to be imported in some other part of the configuration.
       # `staticModules`' options will be added to the documentation, unlike
       # options declared via `config`.
-      deferredModuleWith =
+      deferredModuleWith = mkOptionType (
+        self:
         attrs@{
           staticModules ? [ ],
         }:
-        mkOptionType {
+        {
           name = "deferredModule";
           description = "module";
           descriptionClass = "noun";
@@ -1189,14 +1190,13 @@ let
             ;
           substSubModules =
             m:
-            deferredModuleWith (
+            self.__constructor__ (
               attrs
               // {
                 staticModules = m;
               }
             );
-          functor = defaultFunctor "deferredModuleWith" // {
-            type = types.deferredModuleWith;
+          functor = defaultFunctor self // {
             payload = {
               inherit staticModules;
             };
@@ -1204,7 +1204,8 @@ let
               staticModules = lhs.staticModules ++ rhs.staticModules;
             };
           };
-        };
+        }
+      );
 
       # The type of a type!
       optionType = mkOptionType {
