From: "Arno Vaara" <arnovaara@kirottu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/keycloak: Reworked vault secret loading and other cleanup
Date: Sun, 26 Apr 2026 21:02:56 +0000
Message-ID: <513785.patch.6c1dae6c3de9@nixpkgs.nixlore.dev>
In-Reply-To: <513785@nixpkgs.nixlore.dev>
References: <513785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513785/commits/6c1dae6c3de95e3999eb825d47bf27dcd454fec8
X-GitHub-Login: Kirottu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vault secret loading is now done through systemd credentials, in the same
way as it is done for the SSL certs. Enabling the vault is also now gated behind
`config.services.keycloak.vault != { }` to avoid unnecessarily rebuilding
Keycloak even if no secrets are actually specified.
---
 nixos/modules/services/web-apps/keycloak.nix | 40 ++++++++++++--------
 1 file changed, 24 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index e18f6c2c57ff..8033aedc77ed 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -149,11 +149,14 @@ in
       };
 
       vault = lib.mkOption {
-        type = lib.types.nullOr (lib.types.attrsOf lib.types.path);
+        type = nullOr (lib.types.attrsOf path);
+        apply = value: builtins.mapAttrs (name: value: assertStringPath name value) value;
         default = null;
         description = ''
-          Secrets that will available to Keycloak inside the file vault.
-          The `keycloak` user must have read access to the secret files.
+          Secrets that will be available to Keycloak inside the file vault.
+
+          The attribute name must be in the format of `<realm name>_<secret name>` for the
+          secrets to be accessible.
 
           See [Keycloak documentation](https://www.keycloak.org/server/vault) for more info.
         '';
@@ -533,7 +536,7 @@ in
             quarkus-systemd-notify
             quarkus-systemd-notify-deployment
           ]);
-        vaultType = if (cfg.vault != null) then "file" else null;
+        vaultType = if (cfg.vault != null && cfg.vault != { }) then "file" else null;
       };
     in
     mkIf cfg.enable {
@@ -726,18 +729,8 @@ in
               "L+".argument = "${f}";
             };
           }) cfg.realmFiles;
-          vaultList =
-            if (cfg.vault != null) then
-              (lib.mapAttrsToList (name: value: {
-                name = "/run/keycloak/secrets/${name}";
-                value = {
-                  "L+".argument = value;
-                };
-              }) cfg.vault)
-            else
-              [ ];
         in
-        builtins.listToAttrs (settingsList ++ vaultList);
+        builtins.listToAttrs settingsList;
 
       systemd.services.keycloak =
         let
@@ -786,7 +779,10 @@ in
               ++ optionals (cfg.sslCertificate != null && cfg.sslCertificateKey != null) [
                 "ssl_cert:${cfg.sslCertificate}"
                 "ssl_key:${cfg.sslCertificateKey}"
-              ];
+              ]
+              ++ optionals (cfg.vault != null && cfg.vault != { }) (
+                lib.mapAttrsToList (name: value: "${name}:${value}") cfg.vault
+              );
             User = "keycloak";
             Group = "keycloak";
             DynamicUser = true;
@@ -820,6 +816,18 @@ in
             mkdir -p /run/keycloak/ssl
             cp "$CREDENTIALS_DIRECTORY"/ssl_{cert,key} /run/keycloak/ssl/
           ''
+          + optionalString (cfg.vault != null && cfg.vault != { }) (
+            lib.concatStrings (
+              [
+                ''
+                  mkdir -p /run/keycloak/secrets
+                ''
+              ]
+              ++ (lib.mapAttrsToList (name: value: ''
+                cp "$CREDENTIALS_DIRECTORY"/${name} /run/keycloak/secrets/
+              '') cfg.vault)
+            )
+          )
           + ''
             kc.sh --verbose start --optimized ${lib.optionalString (cfg.realmFiles != [ ]) "--import-realm"}
           '';
