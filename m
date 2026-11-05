From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nixos/filesender: remove dependency on simplesamlphp
Date: Thu, 05 Nov 2026 15:30:38 +0000
Message-ID: <583660.patch.01ffe1b90a83@nixpkgs.nixlore.dev>
In-Reply-To: <583660@nixpkgs.nixlore.dev>
References: <583660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583660/commits/01ffe1b90a83308b6ad68d96fff1e790c101dfa3
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/filesender.nix | 11 -----------
 nixos/tests/filesender.nix                     | 16 ----------------
 2 files changed, 27 deletions(-)

diff --git a/nixos/modules/services/web-apps/filesender.nix b/nixos/modules/services/web-apps/filesender.nix
index f2339e6e32b1..071070b60a9c 100644
--- a/nixos/modules/services/web-apps/filesender.nix
+++ b/nixos/modules/services/web-apps/filesender.nix
@@ -8,7 +8,6 @@ let
   format = pkgs.formats.php { finalVariable = "config"; };
 
   cfg = config.services.filesender;
-  simpleSamlCfg = config.services.simplesamlphp.filesender;
   fpm = config.services.phpfpm.pools.filesender;
 
   filesenderConfigDirectory = pkgs.runCommand "filesender-config" { } ''
@@ -141,19 +140,12 @@ in
     };
   };
   config = lib.mkIf cfg.enable {
-    services.simplesamlphp.filesender = {
-      phpfpmPool = "filesender";
-      localDomain = cfg.localDomain;
-      settings.baseurlpath = lib.mkDefault "https://${cfg.localDomain}/saml";
-    };
-
     services.phpfpm = {
       pools.filesender = {
         user = cfg.user;
         group = config.services.nginx.group;
         phpEnv = {
           FILESENDER_CONFIG_DIR = toString filesenderConfigDirectory;
-          SIMPLESAMLPHP_CONFIG_DIR = toString simpleSamlCfg.configDir;
         };
         settings = {
           "listen.owner" = config.services.nginx.user;
@@ -216,8 +208,6 @@ in
         db_type = "pgsql";
         db_username = cfg.database.user;
         db_database = cfg.database.name;
-        "auth_sp_saml_simplesamlphp_url" = "/saml";
-        "auth_sp_saml_simplesamlphp_location" = "${simpleSamlCfg.libDir}";
       }
     ];
 
@@ -235,7 +225,6 @@ in
       serviceConfig = {
         Environment = [
           "FILESENDER_CONFIG_DIR=${toString filesenderConfigDirectory}"
-          "SIMPLESAMLPHP_CONFIG_DIR=${toString simpleSamlCfg.configDir}"
         ];
         Type = "oneshot";
         Group = config.services.nginx.group;
diff --git a/nixos/tests/filesender.nix b/nixos/tests/filesender.nix
index b81b2ab04af3..17ded4827bda 100644
--- a/nixos/tests/filesender.nix
+++ b/nixos/tests/filesender.nix
@@ -26,22 +26,6 @@
         admin_email = "admin@localhost";
         email_reply_to = "noreply@localhost";
       };
-      services.simplesamlphp.filesender = {
-        settings = {
-          baseurlpath = "http://filesender/saml";
-          "module.enable".exampleauth = true;
-        };
-        authSources = {
-          admin = [ "core:AdminPassword" ];
-          default = format.lib.mkMixedArray [ "exampleauth:UserPass" ] {
-            "user:password" = {
-              uid = [ "user" ];
-              cn = [ "user" ];
-              mail = [ "user@nixos.org" ];
-            };
-          };
-        };
-      };
     };
 
   nodes.client =
