From: "Birdee" <85372418+BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types.lua: (extending types.serializableValueWith)
Date: Tue, 05 May 2026 09:20:54 +0000
Message-ID: <516798.patch.fcedfbf296f7@nixpkgs.nixlore.dev>
In-Reply-To: <516798@nixpkgs.nixlore.dev>
References: <516798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516798/commits/fcedfbf296f708c71c050ca35bca97b869f22bfa
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of the ongoing effort to make these types available without relying
on an instantiated pkgs instance.
---
 lib/types.nix | 28 +++++++++++++++++++---------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index f2c5f7897cdc..b09882d28d40 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1034,6 +1034,10 @@ rec {
       };
     };
 
+  lua = serializableValueWith {
+    typeName = "lua";
+    extraValueTypes = [ luaInline ];
+  };
   # A value produced by `lib.mkLuaInline`
   luaInline = mkOptionType {
     name = "luaInline";
@@ -1453,26 +1457,32 @@ rec {
     Parameters:
     - typeName: String describing the format (e.g. "JSON", "YAML", "XML")
     - nullable: Whether the structured value type allows `null` values.
+    - extraValueTypes: List of extra value types to allow, e.g. "[ lib.types.luaInline ]"
 
     Returns a type suitable for structured data formats that supports:
     - Basic types: boolean, integer, float, string, path
     - Complex types: attribute sets and lists
+    - Other user provided value types
   */
   serializableValueWith =
     {
       typeName,
       nullable ? true,
+      extraValueTypes ? [ ],
     }:
     let
-      baseType = oneOf [
-        bool
-        int
-        float
-        str
-        path
-        (attrsOf valueType)
-        (listOf valueType)
-      ];
+      baseType = oneOf (
+        extraValueTypes
+        ++ [
+          bool
+          int
+          float
+          str
+          path
+          (attrsOf valueType)
+          (listOf valueType)
+        ]
+      );
       valueType = (if nullable then nullOr baseType else baseType) // {
         description = "${typeName} value";
       };
