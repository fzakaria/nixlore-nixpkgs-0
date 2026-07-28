From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/dawarich: add environmentSecrets option
Date: Tue, 28 Jul 2026 22:48:23 +0000
Message-ID: <546856.patch.6edf67daf30a@nixpkgs.nixlore.dev>
In-Reply-To: <546856@nixpkgs.nixlore.dev>
References: <546856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546856/commits/6edf67daf30a47427ca09eebf7e3a3a5e5b5e8b2
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #545545
---
 nixos/modules/services/web-apps/dawarich.nix | 33 ++++++++++++++------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
index a8f7af78a072..6defad50a639 100644
--- a/nixos/modules/services/web-apps/dawarich.nix
+++ b/nixos/modules/services/web-apps/dawarich.nix
@@ -131,15 +131,7 @@ let
 
   defaultSecretKeyBaseFile = "${dataDir}/secrets/secret-key-base";
   needsGenCredentialsUnit = cfg.secretKeyBaseFile == null;
-  credentials = {
-    SECRET_KEY_BASE = lib.defaultTo defaultSecretKeyBaseFile cfg.secretKeyBaseFile;
-  }
-  // lib.optionalAttrs (cfg.database.passwordFile != null) {
-    DATABASE_PASSWORD = cfg.database.passwordFile;
-  }
-  // lib.optionalAttrs (cfg.smtp.passwordFile != null) {
-    SMTP_PASSWORD = cfg.smtp.passwordFile;
-  };
+  credentials = cfg.environmentSecrets;
   loadCredentialsIntoEnv = lib.concatMapAttrsStringSep "\n" (
     name: _: ''export ${name}="$(systemd-creds cat ${name})"''
   ) credentials;
@@ -497,6 +489,17 @@ in
         '';
       };
 
+      environmentSecrets = lib.mkOption {
+        type = with lib.types; attrsOf path;
+        default = { };
+        description = ''
+          Extra environment variables to pass to all dawarich services, loaded from the given file via systemd credentials.
+        '';
+        example = {
+          OIDC_CLIENT_SECRET = "/run/keys/dawarich-oidc-client-secret";
+        };
+      };
+
       extraEnvFiles = lib.mkOption {
         type = with lib.types; listOf path;
         default = [ ];
@@ -526,6 +529,18 @@ in
           }
         ];
 
+        services.dawarich = {
+          environmentSecrets = {
+            SECRET_KEY_BASE = lib.defaultTo defaultSecretKeyBaseFile cfg.secretKeyBaseFile;
+          }
+          // lib.optionalAttrs (cfg.database.passwordFile != null) {
+            DATABASE_PASSWORD = cfg.database.passwordFile;
+          }
+          // lib.optionalAttrs (cfg.smtp.passwordFile != null) {
+            SMTP_PASSWORD = cfg.smtp.passwordFile;
+          };
+        };
+
         environment.systemPackages = [
           dawarichConsole
           dawarichRails
