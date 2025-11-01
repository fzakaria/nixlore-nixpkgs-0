From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/searx: correct redis/valkey rename error
Date: Sat, 01 Nov 2025 18:41:03 +0000
Message-ID: <457602.patch.37778c666675@nixpkgs.nixlore.dev>
In-Reply-To: <457602@nixpkgs.nixlore.dev>
References: <457602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457602/commits/37778c6666756eb2f00f92a900aad52fa1f78dbd
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/searx.nix | 30 +++++++++++++++------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index e64bf6a9e792..8603084f0658 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -13,7 +13,9 @@ let
 
   cfg = config.services.searx;
 
-  settingsFile = pkgs.writeText "settings.yml" (builtins.toJSON cfg.settings);
+  settingsFile = pkgs.writeText "settings.yml" (
+    builtins.toJSON (builtins.removeAttrs cfg.settings [ "redis" ])
+  );
 
   faviconsSettingsFile = (pkgs.formats.toml { }).generate "favicons.toml" cfg.faviconsSettings;
   limiterSettingsFile = (pkgs.formats.toml { }).generate "limiter.toml" cfg.limiterSettings;
@@ -79,12 +81,22 @@ in
       };
 
       settings = mkOption {
-        type = types.submodule {
-          freeformType = settingType;
-          imports = [
-            (mkRenamedOptionModule [ "redis" ] [ "valkey" ])
-          ];
-        };
+        type = types.submodule (
+          { config, ... }:
+          {
+            options = {
+              valkey = lib.mkOption {
+                internal = true;
+                default = { };
+              };
+            };
+            config.valkey = lib.mkIf (config ? redis) (
+              lib.warn "Obsolete option `services.searx.settings.redis' is used. It was renamed to `services.searx.settings.valkey'" config.redis
+            );
+
+            freeformType = settingType;
+          }
+        );
         default = { };
         example = literalExpression ''
           {
@@ -287,7 +299,9 @@ in
               ]
             )) "s"
           }://${cfg.domain}/";
-          valkey.url = lib.mkIf cfg.redisCreateLocally "unix://${config.services.redis.servers.searx.unixSocket}";
+          valkey = lib.mkIf cfg.redisCreateLocally {
+            url = "unix://${config.services.redis.servers.searx.unixSocket}";
+          };
         };
       };
 
