From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/48] lib/types: refactor listOf
Date: Tue, 30 Sep 2025 17:02:39 +0000
Message-ID: <447536.patch.6e8d5aa6643d@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/6e8d5aa6643d53e915353324d99cd620da90529d
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 39e10dba6aa6..149f8d5fa021 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -763,9 +763,8 @@ let
           }
       );
 
-      listOf =
-        elemType:
-        mkOptionType rec {
+      listOf = mkOptionType (
+        self: elemType: {
           name = "listOf";
           description = "list of ${
             optionDescriptionPhrase (class: class == "noun" || class == "composite") elemType
@@ -797,7 +796,7 @@ let
                 );
               in
               {
-                headError = checkDefsForError check loc defs;
+                headError = checkDefsForError self.check loc defs;
                 value = map (x: x.optionalValue.value or x.mergedValue) evals;
                 valueMeta.list = map (v: v.checkedAndMerged.valueMeta) evals;
               };
@@ -807,12 +806,13 @@ let
           };
           getSubOptions = prefix: elemType.getSubOptions (prefix ++ [ "*" ]);
           getSubModules = elemType.getSubModules;
-          substSubModules = m: listOf (elemType.substSubModules m);
-          functor = (elemTypeFunctor name { inherit elemType; }) // {
-            type = payload: types.listOf payload.elemType;
+          substSubModules = m: self.__constructor__ (elemType.substSubModules m);
+          functor = (elemTypeFunctor self.name { inherit elemType; }) // {
+            type = payload: self.__constructor__ payload.elemType;
           };
           nestedTypes.elemType = elemType;
-        };
+        }
+      );
 
       nonEmptyListOf =
         elemType:
