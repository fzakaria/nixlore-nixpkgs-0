From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/48] lib/types: refactor unique
Date: Tue, 30 Sep 2025 17:02:43 +0000
Message-ID: <447536.patch.35e1b5768364@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/35e1b57683648ab7e804bc016ca75413d8c5cec1
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 779a536269cf..9395a90f9585 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1073,10 +1073,10 @@ let
 
       uniq = unique { message = ""; };
 
-      unique =
+      unique = mkOptionType (
+        self:
         { message }:
-        type:
-        mkOptionType rec {
+        type: {
           name = "unique";
           inherit (type) description descriptionClass check;
           merge = mergeUniqueOption {
@@ -1087,11 +1087,12 @@ let
           getSubOptions = type.getSubOptions;
           getSubModules = type.getSubModules;
           substSubModules = m: uniq (type.substSubModules m);
-          functor = elemTypeFunctor name { elemType = type; } // {
-            type = payload: types.unique { inherit message; } payload.elemType;
+          functor = elemTypeFunctor self.name { elemType = type; } // {
+            type = payload: self.__constructor__ { inherit message; } payload.elemType;
           };
           nestedTypes.elemType = type;
-        };
+        }
+      );
 
       # Null or value of ...
       nullOr =
