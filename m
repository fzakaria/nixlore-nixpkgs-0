From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/filesender: improve documentation
Date: Thu, 05 Nov 2026 15:30:41 +0000
Message-ID: <583660.patch.1de0b1496986@nixpkgs.nixlore.dev>
In-Reply-To: <583660@nixpkgs.nixlore.dev>
References: <583660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583660/commits/1de0b1496986a7075501f03447c436ab1bc7243f
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/filesender.md | 49 ++++++-------
 .../modules/services/web-apps/filesender.nix  | 71 ++++++++++++++++---
 2 files changed, 82 insertions(+), 38 deletions(-)

diff --git a/nixos/modules/services/web-apps/filesender.md b/nixos/modules/services/web-apps/filesender.md
index 0f768857e905..e7ef39bf9c7d 100644
--- a/nixos/modules/services/web-apps/filesender.md
+++ b/nixos/modules/services/web-apps/filesender.md
@@ -4,52 +4,47 @@
 
 ## Quickstart {#module-services-filesender-quickstart}
 
-FileSender uses [SimpleSAMLphp](https://simplesamlphp.org/) for authentication, which needs to be configured separately.
+FileSender needs an authentication backend.
+The module currently only supports `oidc` (the default) and `fake` (for testing).
+Other backends are listed under [](#opt-services.filesender.auth.backend).
 
-Minimal working instance of FileSender that uses password-authentication would look like this:
+A minimal instance that authenticates against an OpenID Connect provider looks like this:
 
 ```nix
-let
-  format = pkgs.formats.php { };
-in
 {
-  networking.firewall.allowedTCPPorts = [
-    80
-    443
-  ];
   services.filesender = {
     enable = true;
-    localDomain = "filesender.example.com";
     configureNginx = true;
     database.createLocally = true;
 
+    localDomain = "filesender.example.com";
+
     settings = {
-      auth_sp_saml_authentication_source = "default";
-      auth_sp_saml_uid_attribute = "uid";
-      storage_filesystem_path = "<STORAGE PATH FOR UPLOADED FILES>";
       admin = "admin";
       admin_email = "admin@example.com";
       email_reply_to = "noreply@example.com";
     };
-  };
-  services.simplesamlphp.filesender = {
-    settings = {
-      "module.enable".exampleauth = true;
-    };
-    authSources = {
-      admin = [ "core:AdminPassword" ];
-      default = format.lib.mkMixedArray [ "exampleauth:UserPass" ] {
-        "admin:admin123" = {
-          uid = [ "admin" ];
-          cn = [ "admin" ];
-          mail = [ "admin@example.com" ];
-        };
+
+    auth = {
+      oidc = {
+        issuer = "https://login.example.com";
+        clientID = "filesender";
+        clientSecretFile = "/run/keys/filesender-oidc-client-secret";
       };
+
+      backend = "oidc";
     };
   };
+
+  networking.firewall.allowedTCPPorts = [
+    443
+    80
+  ];
 }
 ```
 
+The OIDC provider must be configured with `https://filesender.example.com/oidc.php` as the redirect URI for the client and the `issuer` above must exactly match the issuer URL announced by your provider.
+
 ::: {.warning}
-Example above uses hardcoded clear-text password, in production you should use other authentication method like LDAP. You can check supported authentication methods [in SimpleSAMLphp documentation](https://simplesamlphp.org/docs/stable/simplesamlphp-idp.html).
+When passing `clientSecretFile`, make sure to use a path outside the Nix store, such as `/run/keys/...`, and make sure it is readable by [](#opt-services.filesender.user).
 :::
diff --git a/nixos/modules/services/web-apps/filesender.nix b/nixos/modules/services/web-apps/filesender.nix
index 0349ddc152c8..5add8f9105b8 100644
--- a/nixos/modules/services/web-apps/filesender.nix
+++ b/nixos/modules/services/web-apps/filesender.nix
@@ -1,7 +1,7 @@
 {
   config,
-  lib,
   pkgs,
+  lib,
   ...
 }:
 let
@@ -93,7 +93,11 @@ in
         options = {
           site_url = mkOption {
             type = types.str;
-            description = "Site URL. Used in emails, to build URLs for logging in, logging out, build URL for upload endpoint for web workers, to include scripts etc.";
+            description = ''
+              Site URL. Used in emails, to build URLs for logging in, logging
+              out, build URL for upload endpoint for web workers, to include
+              scripts etc.
+            '';
           };
           admin = mkOption {
             type = types.commas;
@@ -112,19 +116,36 @@ in
           };
           storage_filesystem_path = mkOption {
             type = types.nullOr types.str;
-            description = "When using storage type filesystem this is the absolute path to the file system where uploaded files are stored until they expire. Your FileSender storage root.";
+            description = ''
+              FileSender storage root.
+
+              When using a storage-type filesystem, this is the absolute path
+              to the file system where uploaded files are stored until they
+              expire.
+            '';
           };
           log_facilities = mkOption {
             type = format.type;
             default = [ { type = "error_log"; } ];
-            description = "Defines where FileSender logging is sent. You can sent logging to a file, to syslog or to the default PHP log facility (as configured through your webserver's PHP module). The directive takes an array of one or more logging targets. Logging can be sent to multiple targets simultaneously. Each logging target is a list containing the name of the logging target and a number of attributes which vary per log target. See below for the exact definiation of each log target.";
+            description = ''
+              Defines where FileSender logging is sent.
+
+              You can sent logging to a file, to syslog or to the default PHP
+              log facility (as configured through your webserver's PHP module).
+
+              The directive takes an array of one or more logging targets.
+              Logging can be sent to multiple targets simultaneously, each a
+              list containing the name of the logging target and a number of
+              attributes which vary per log target.
+            '';
           };
         };
       };
       default = { };
       description = ''
         Configuration options used by FileSender.
-        See [](https://docs.filesender.org/filesender/v2.0/admin/configuration/)
+
+        See [](https://docs.filesender.org/filesender/v3.0/admin/configuration/)
         for available options.
       '';
     };
@@ -155,7 +176,10 @@ in
         "pm.max_requests" = "500";
       };
       description = ''
-        Options for FileSender's PHP pool. See the documentation on `php-fpm.conf` for details on configuration directives.
+        Options for FileSender's PHP pool.
+
+        See the documentation on `php-fpm.conf` for details on configuration
+        directives.
       '';
     };
     auth = {
@@ -209,7 +233,7 @@ in
         issuer = mkOption {
           type = types.str;
           default = "";
-          example = "https://idp.example.org/realms/filesender";
+          example = "https://login.example.com/realms/yourrealm";
           description = "OIDC issuer URL.";
         };
         clientID = mkOption {
@@ -223,10 +247,18 @@ in
           example = "/run/keys/filesender-oidc-client-secret";
           description = ''
             File containing the OIDC client secret.
+
             Use a runtime path such as /run/keys/... so the secret is not copied
             into the Nix store.
           '';
         };
+        idpAttribute = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = ''
+            IdP identification for audit/statistics.
+          '';
+        };
         scopes = mkOption {
           type = types.listOf types.str;
           default = [
@@ -234,30 +266,47 @@ in
             "profile"
             "email"
           ];
+          description = ''
+            OIDC scopes to request during authentication.
+            This allows customization of the information requested from the
+            identity provider.
+          '';
         };
         uidAttribute = mkOption {
           type = types.str;
           default = "sub";
+          description = ''
+            Name of the claim that contains the user's unique identifier.
+          '';
         };
         emailAttribute = mkOption {
           type = types.str;
           default = "email";
+          description = ''
+            Name of the claim that contains the user's email address.
+          '';
         };
         nameAttribute = mkOption {
           type = types.str;
           default = "name";
+          description = ''
+            Name of the claim that contains the user's full name.
+          '';
         };
         groupsClaim = mkOption {
           type = types.str;
           default = "groups";
+          description = ''
+            Name of the claim that contains the user's groups.
+          '';
         };
         requiredGroups = mkOption {
           type = types.listOf types.str;
           default = [ ];
-        };
-        idpAttribute = mkOption {
-          type = types.nullOr types.str;
-          default = null;
+          description = ''
+            List of group names that users must belong to in order to access
+            FileSender.
+          '';
         };
       };
     };
