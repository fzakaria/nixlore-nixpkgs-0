From: "Banaantje04" <banaantje27@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/minecraft-server: Add operators file
Date: Fri, 06 Nov 2026 21:09:30 +0000
Message-ID: <584158.patch.f06e53ec8561@nixpkgs.nixlore.dev>
In-Reply-To: <584158@nixpkgs.nixlore.dev>
References: <584158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584158/commits/f06e53ec8561ebb221a617ba82fa63fd83810fd6
X-GitHub-Login: Banaantje04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add ops.json in a similar way to whitelist.json
- Since currently ops.json is stateful even if the server is configured
  declaratively, only overwrite ops.json when operators are actually
  defined to not clobber an existing ops.json.
---
 .../services/games/minecraft-server.nix       | 77 ++++++++++++++++---
 1 file changed, 68 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
index e92db9c1c11a..accacc7f5991 100644
--- a/nixos/modules/services/games/minecraft-server.nix
+++ b/nixos/modules/services/games/minecraft-server.nix
@@ -22,6 +22,8 @@ let
     )
   );
 
+  opsFile = pkgs.writeText "ops.json" (builtins.toJSON (lib.attrValues cfg.ops));
+
   cfgToString = v: if builtins.isBool v then lib.boolToString v else toString v;
 
   serverPropertiesFile = pkgs.writeText "server.properties" (
@@ -62,6 +64,12 @@ let
     else
       null;
 
+  minecraftUUID =
+    lib.types.strMatching "[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}"
+    // {
+      description = "Minecraft UUID";
+    };
+
 in
 {
   options = {
@@ -115,15 +123,7 @@ in
       };
 
       whitelist = lib.mkOption {
-        type =
-          let
-            minecraftUUID =
-              lib.types.strMatching "[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}"
-              // {
-                description = "Minecraft UUID";
-              };
-          in
-          lib.types.attrsOf minecraftUUID;
+        type = lib.types.attrsOf minecraftUUID;
         default = { };
         description = ''
           Whitelisted players, only has an effect when
@@ -143,6 +143,59 @@ in
         '';
       };
 
+      ops = lib.mkOption {
+        type = lib.types.attrsOf (
+            lib.types.submodule (
+              { name, ... }:
+              {
+                options = {
+                  name = lib.mkOption {
+                    type = lib.types.str;
+                    default = name;
+                    defaultText = "<name>";
+                    description = "Username of the operator";
+                  };
+
+                  uuid = lib.mkOption {
+                    type = minecraftUUID;
+                    default = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx";
+                    description = "UUID of the operator";
+                  };
+
+                  level = lib.mkOption {
+                    type = lib.types.ints.between 0 4;
+                    default = cfg.serverProperties.op-permission-level or 4;
+                    description = "Permission level of the operator";
+                  };
+
+                  bypassesPlayerLimit = lib.mkOption {
+                    type = lib.types.bool;
+                    default = false;
+                    description = "Can join full server";
+                  };
+                };
+              }
+            )
+          );
+        default = { };
+        description = ''
+          Operators, only has an effect when
+          {option}`services.minecraft-server.declarative` is
+          `true`.
+          This is a mapping from Minecraft usernames to UUIDs.
+          You can use <https://mcuuid.net/> to get a
+          Minecraft UUID for a username.
+        '';
+        example = lib.literalExpression ''
+          {
+            username1 = {
+              uuid = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx";
+              level = 4;
+            }
+          };
+        '';
+      };
+
       serverProperties = lib.mkOption {
         type =
           with lib.types;
@@ -272,10 +325,16 @@ in
               ln -sf ${whitelistFile} whitelist.json
               cp -f ${serverPropertiesFile} server.properties
 
+              ${if cfg.ops != { } then # provide a valid upgrade path for people with a stateful ops file but declarative properties
+                "ln -sf ${opsFile} ops.json"
+              else
+                ""}
+
             else
 
               # Declarative for the first time, backup stateful files
               ln -sb --suffix=.stateful ${whitelistFile} whitelist.json
+              ln -sb --suffix=.stateful ${opsFile} ops.json
               cp -b --suffix=.stateful ${serverPropertiesFile} server.properties
 
               # server.properties must have write permissions, because every time
