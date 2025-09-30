From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/48] lib/types: refactor nullOr
Date: Tue, 30 Sep 2025 17:02:44 +0000
Message-ID: <447536.patch.d5b33c65f635@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/d5b33c65f635575a72dc962d42e27f0e16f5da22
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 9395a90f9585..e74b38ca2bf1 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1095,9 +1095,8 @@ let
       );
 
       # Null or value of ...
-      nullOr =
-        elemType:
-        mkOptionType rec {
+      nullOr = mkOptionType (
+        self: elemType: {
           name = "nullOr";
           description = "null or ${
             optionDescriptionPhrase (class: class == "noun" || class == "conjunction") elemType
@@ -1120,12 +1119,13 @@ let
           };
           getSubOptions = elemType.getSubOptions;
           getSubModules = elemType.getSubModules;
-          substSubModules = m: nullOr (elemType.substSubModules m);
-          functor = (elemTypeFunctor name { inherit elemType; }) // {
-            type = payload: types.nullOr payload.elemType;
+          substSubModules = m: self.__constructor__ (elemType.substSubModules m);
+          functor = (elemTypeFunctor self.name { inherit elemType; }) // {
+            type = payload: self.__constructor__ payload.elemType;
           };
           nestedTypes.elemType = elemType;
-        };
+        }
+      );
 
       functionTo =
         elemType:
