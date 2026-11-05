From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos/filesender: add auth option
Date: Thu, 05 Nov 2026 15:30:40 +0000
Message-ID: <583660.patch.914ae9ecc179@nixpkgs.nixlore.dev>
In-Reply-To: <583660@nixpkgs.nixlore.dev>
References: <583660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583660/commits/914ae9ecc179ffcd377a4a0bebf2321fbfb6451f
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: `DeepSeek V4.1 Flash Free`
---
 .../modules/services/web-apps/filesender.nix  | 165 +++++++++++++++++-
 pkgs/by-name/fi/filesender/package.nix        |  23 ++-
 2 files changed, 182 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/filesender.nix b/nixos/modules/services/web-apps/filesender.nix
index 3d83c8cf4479..0349ddc152c8 100644
--- a/nixos/modules/services/web-apps/filesender.nix
+++ b/nixos/modules/services/web-apps/filesender.nix
@@ -5,14 +5,34 @@
   ...
 }:
 let
-  format = pkgs.formats.php { finalVariable = "config"; };
+  inherit (lib)
+    mkEnableOption
+    mkPackageOption
+    mkOption
+    types
+    ;
 
   cfg = config.services.filesender;
   fpm = config.services.phpfpm.pools.filesender;
 
+  format = pkgs.formats.php { finalVariable = "config"; };
+  formatPrivate = pkgs.formats.php { };
+
+  configFile = format.generate "config.php" cfg.settings;
+  configFilePrivate = formatPrivate.generate "config_private.php" {
+    auth_sp_oidc_client_id = cfg.auth.oidc.clientID;
+    auth_sp_oidc_client_secret = formatPrivate.lib.mkRaw ''
+      trim(file_get_contents("${cfg.auth.oidc.clientSecretFile}"))
+    '';
+  };
+
   filesenderConfigDirectory = pkgs.runCommand "filesender-config" { } ''
     mkdir $out
-    cp ${format.generate "config.php" cfg.settings} $out/config.php
+    cp ${configFile} $out/config.php
+
+    ${lib.optionalString (cfg.auth.backend == "oidc") ''
+      cp ${configFilePrivate} $out/config_private.php
+    ''}
   '';
 in
 {
@@ -21,7 +41,7 @@ in
     teams = with lib.teams; [ ngi ];
   };
 
-  options.services.filesender = with lib; {
+  options.services.filesender = {
     enable = mkEnableOption "FileSender";
     package = mkPackageOption pkgs "filesender" { };
     user = mkOption {
@@ -138,8 +158,125 @@ in
         Options for FileSender's PHP pool. See the documentation on `php-fpm.conf` for details on configuration directives.
       '';
     };
+    auth = {
+      backend = lib.mkOption {
+        type = lib.types.enum [
+          "fake"
+          "header"
+          "oidc"
+          "saml"
+          "shibboleth"
+        ];
+        default = "oidc";
+        description = ''
+          FileSender authentication backend.
+
+          Note that `saml` requires an external SimpleSAMLphp installation, which
+          is not provided by this module and `fake` is for testing only.
+        '';
+      };
+
+      # https://docs.filesender.org/filesender/v3.0/admin/configuration/#:~:text=Authentication%3A%20SP%5Ffake
+      fake = {
+        authenticated = mkOption {
+          internal = true;
+          type = types.bool;
+          default = true;
+          description = "Whether the fake user is authenticated.";
+        };
+        name = mkOption {
+          internal = true;
+          type = types.str;
+          default = "User";
+          description = "Fake user name.";
+        };
+        uid = mkOption {
+          internal = true;
+          type = types.str;
+          default = "user";
+          description = "Fake user UID.";
+        };
+        email = mkOption {
+          internal = true;
+          type = types.str;
+          default = "user@example.org";
+          description = "Fake user email.";
+        };
+      };
+
+      # https://docs.filesender.org/filesender/v3.0/admin/configuration/#:~:text=Authentication%3A%20OpenIDConnectClient
+      oidc = {
+        issuer = mkOption {
+          type = types.str;
+          default = "";
+          example = "https://idp.example.org/realms/filesender";
+          description = "OIDC issuer URL.";
+        };
+        clientID = mkOption {
+          type = types.str;
+          default = "";
+          description = "OIDC client ID.";
+        };
+        clientSecretFile = mkOption {
+          type = types.nullOr types.externalPath;
+          default = null;
+          example = "/run/keys/filesender-oidc-client-secret";
+          description = ''
+            File containing the OIDC client secret.
+            Use a runtime path such as /run/keys/... so the secret is not copied
+            into the Nix store.
+          '';
+        };
+        scopes = mkOption {
+          type = types.listOf types.str;
+          default = [
+            "openid"
+            "profile"
+            "email"
+          ];
+        };
+        uidAttribute = mkOption {
+          type = types.str;
+          default = "sub";
+        };
+        emailAttribute = mkOption {
+          type = types.str;
+          default = "email";
+        };
+        nameAttribute = mkOption {
+          type = types.str;
+          default = "name";
+        };
+        groupsClaim = mkOption {
+          type = types.str;
+          default = "groups";
+        };
+        requiredGroups = mkOption {
+          type = types.listOf types.str;
+          default = [ ];
+        };
+        idpAttribute = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+        };
+      };
+    };
   };
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion =
+          cfg.auth.backend != "oidc"
+          || (
+            cfg.auth.oidc.issuer != "" && cfg.auth.oidc.clientID != "" && cfg.auth.oidc.clientSecretFile != null
+          );
+        message = ''
+          services.filesender.oidc.issuer, clientID and clientSecretFile are
+          required when services.filesender.settings.auth_sp_type = "oidc".
+        '';
+      }
+    ];
+
     services.phpfpm = {
       pools.filesender = {
         user = cfg.user;
@@ -204,6 +341,25 @@ in
         db_port = toString cfg.database.port;
         db_password = format.lib.mkRaw "file_get_contents('${cfg.database.passwordFile}')";
       })
+      (lib.mkIf (cfg.auth.backend == "oidc") {
+        # Without this, the session is started only after the auth check, so a
+        # successful OIDC callback is invisible to subsequent requests.
+        # See: https://docs.filesender.org/filesender/v3.0/admin/configuration/#auth_sp_force_session_start_first
+        auth_sp_force_session_start_first = true;
+
+        auth_sp_oidc_issuer = cfg.auth.oidc.issuer;
+        auth_sp_oidc_scopes = cfg.auth.oidc.scopes;
+        auth_sp_oidc_uid_attribute = cfg.auth.oidc.uidAttribute;
+        auth_sp_oidc_email_attribute = cfg.auth.oidc.emailAttribute;
+        auth_sp_oidc_name_attribute = cfg.auth.oidc.nameAttribute;
+        auth_sp_oidc_groups_claim = cfg.auth.oidc.groupsClaim;
+      })
+      (lib.mkIf (cfg.auth.backend == "oidc" && cfg.auth.oidc.requiredGroups != [ ]) {
+        auth_sp_oidc_required_groups = cfg.auth.oidc.requiredGroups;
+      })
+      (lib.mkIf (cfg.auth.backend == "oidc" && cfg.auth.oidc.idpAttribute != null) {
+        auth_sp_oidc_idp_attribute = cfg.auth.oidc.idpAttribute;
+      })
       {
         site_url = lib.mkDefault "https://${cfg.localDomain}";
         db_type = "pgsql";
@@ -213,6 +369,9 @@ in
         tmp_path = lib.mkDefault "/var/lib/filesender/tmp";
         storage_filesystem_path = lib.mkDefault "/var/lib/filesender/files";
         storage_filesystem_shred_path = lib.mkDefault "/var/lib/filesender/shredfiles";
+
+        auth_sp_type = cfg.auth.backend;
+        auth_remote_user_default_domain = lib.mkDefault cfg.localDomain;
       }
     ];
 
diff --git a/pkgs/by-name/fi/filesender/package.nix b/pkgs/by-name/fi/filesender/package.nix
index f444d7ea9a13..290080bd7708 100644
--- a/pkgs/by-name/fi/filesender/package.nix
+++ b/pkgs/by-name/fi/filesender/package.nix
@@ -1,8 +1,10 @@
 {
+  lib,
   stdenv,
   fetchFromGitHub,
-  lib,
+  php,
   nixosTests,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "filesender";
@@ -34,11 +36,26 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/
     cp -R . $out/
 
+    ln -s ${finalAttrs.passthru.oidcDeps}/share/php/filesender-oidc/vendor \
+      $out/optional-dependencies/oidc/vendor
+
     runHook postInstall
   '';
 
-  passthru.tests = {
-    inherit (nixosTests) filesender;
+  passthru = {
+    oidcDeps = php.buildComposerProject2 {
+      pname = "filesender-oidc";
+      inherit (finalAttrs) version;
+      src = "${finalAttrs.src}/optional-dependencies/oidc";
+      vendorHash = "sha256-0ovOcWxzieEffmrhdC3P5Xh395G629cbfB2GbXgoU8M=";
+      composerStrictValidation = false;
+    };
+    tests = {
+      inherit (nixosTests) filesender;
+    };
+    updateScript = nix-update-script {
+      extraArgs = [ "--subpackage=oidcDeps" ];
+    };
   };
 
   meta = {
