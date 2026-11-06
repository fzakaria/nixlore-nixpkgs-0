From: "Banaantje04" <banaantje27@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/minecraft-server: fix formatting and default text of an option
Date: Fri, 06 Nov 2026 21:09:31 +0000
Message-ID: <584158.patch.3a53d50788ef@nixpkgs.nixlore.dev>
In-Reply-To: <584158@nixpkgs.nixlore.dev>
References: <584158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584158/commits/3a53d50788eff2db03459cd7a4a5262e400ba30f
X-GitHub-Login: Banaantje04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/games/minecraft-server.nix       | 73 ++++++++++---------
 1 file changed, 38 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
index accacc7f5991..06de9ef3187d 100644
--- a/nixos/modules/services/games/minecraft-server.nix
+++ b/nixos/modules/services/games/minecraft-server.nix
@@ -145,38 +145,39 @@ in
 
       ops = lib.mkOption {
         type = lib.types.attrsOf (
-            lib.types.submodule (
-              { name, ... }:
-              {
-                options = {
-                  name = lib.mkOption {
-                    type = lib.types.str;
-                    default = name;
-                    defaultText = "<name>";
-                    description = "Username of the operator";
-                  };
-
-                  uuid = lib.mkOption {
-                    type = minecraftUUID;
-                    default = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx";
-                    description = "UUID of the operator";
-                  };
-
-                  level = lib.mkOption {
-                    type = lib.types.ints.between 0 4;
-                    default = cfg.serverProperties.op-permission-level or 4;
-                    description = "Permission level of the operator";
-                  };
-
-                  bypassesPlayerLimit = lib.mkOption {
-                    type = lib.types.bool;
-                    default = false;
-                    description = "Can join full server";
-                  };
+          lib.types.submodule (
+            { name, ... }:
+            {
+              options = {
+                name = lib.mkOption {
+                  type = lib.types.str;
+                  default = name;
+                  defaultText = "<name>";
+                  description = "Username of the operator";
                 };
-              }
-            )
-          );
+
+                uuid = lib.mkOption {
+                  type = minecraftUUID;
+                  default = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx";
+                  description = "UUID of the operator";
+                };
+
+                level = lib.mkOption {
+                  type = lib.types.ints.between 0 4;
+                  default = cfg.serverProperties.op-permission-level or 4;
+                  defaultText = lib.literalExpression "config.services.minecraft-server.serverProperties.op-permission-level or 4";
+                  description = "Permission level of the operator";
+                };
+
+                bypassesPlayerLimit = lib.mkOption {
+                  type = lib.types.bool;
+                  default = false;
+                  description = "Can join full server";
+                };
+              };
+            }
+          )
+        );
         default = { };
         description = ''
           Operators, only has an effect when
@@ -325,10 +326,12 @@ in
               ln -sf ${whitelistFile} whitelist.json
               cp -f ${serverPropertiesFile} server.properties
 
-              ${if cfg.ops != { } then # provide a valid upgrade path for people with a stateful ops file but declarative properties
-                "ln -sf ${opsFile} ops.json"
-              else
-                ""}
+              ${
+                if cfg.ops != { } then # provide a valid upgrade path for people with a stateful ops file but declarative properties
+                  "ln -sf ${opsFile} ops.json"
+                else
+                  ""
+              }
 
             else
 
