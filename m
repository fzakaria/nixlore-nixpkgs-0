From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/48] lib/types: refactor functionTo
Date: Tue, 30 Sep 2025 17:02:45 +0000
Message-ID: <447536.patch.06d61362e78f@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/06d61362e78f79296f4d99d661ecdd72ed8840af
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index e74b38ca2bf1..0a35a6587c46 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1127,9 +1127,8 @@ let
         }
       );
 
-      functionTo =
-        elemType:
-        mkOptionType {
+      functionTo = mkOptionType (
+        self: elemType: {
           name = "functionTo";
           description = "function that evaluates to a(n) ${
             optionDescriptionPhrase (class: class == "noun" || class == "composite") elemType
@@ -1152,12 +1151,13 @@ let
           };
           getSubOptions = prefix: elemType.getSubOptions (prefix ++ [ "<function body>" ]);
           getSubModules = elemType.getSubModules;
-          substSubModules = m: functionTo (elemType.substSubModules m);
-          functor = (elemTypeFunctor "functionTo" { inherit elemType; }) // {
-            type = payload: types.functionTo payload.elemType;
+          substSubModules = m: self.__constructor__ (elemType.substSubModules m);
+          functor = (elemTypeFunctor self.name { inherit elemType; }) // {
+            type = payload: self.__constructor__ payload.elemType;
           };
           nestedTypes.elemType = elemType;
-        };
+        }
+      );
 
       # A submodule (like typed attribute set). See NixOS manual.
       submodule =
