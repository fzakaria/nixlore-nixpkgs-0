From: "Arno Vaara" <arnovaara@kirottu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/keycloak: Factored vault clause into a variable and fixed vault verification function
Date: Sun, 26 Apr 2026 21:02:58 +0000
Message-ID: <513785.patch.8843bbe07e77@nixpkgs.nixlore.dev>
In-Reply-To: <513785@nixpkgs.nixlore.dev>
References: <513785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513785/commits/8843bbe07e77f14748d9d0057fd36f1409cf8a5f
X-GitHub-Login: Kirottu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/keycloak.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index 8033aedc77ed..8d03effa630f 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -150,7 +150,7 @@ in
 
       vault = lib.mkOption {
         type = nullOr (lib.types.attrsOf path);
-        apply = value: builtins.mapAttrs (name: value: assertStringPath name value) value;
+        apply = lib.mapNullable (builtins.mapAttrs (name: assertStringPath "vault.${name}"));
         default = null;
         description = ''
           Secrets that will be available to Keycloak inside the file vault.
@@ -527,6 +527,7 @@ in
         ]
       )) cfg.settings;
       confFile = pkgs.writeText "keycloak.conf" (keycloakConfig filteredConfig);
+      hasVault = cfg.vault != null && cfg.vault != { };
       keycloakBuild = cfg.package.override {
         inherit confFile;
         plugins =
@@ -536,7 +537,7 @@ in
             quarkus-systemd-notify
             quarkus-systemd-notify-deployment
           ]);
-        vaultType = if (cfg.vault != null && cfg.vault != { }) then "file" else null;
+        vaultType = if hasVault then "file" else null;
       };
     in
     mkIf cfg.enable {
@@ -770,7 +771,7 @@ in
             KC_BOOTSTRAP_ADMIN_USERNAME = "admin";
             KC_BOOTSTRAP_ADMIN_PASSWORD = cfg.initialAdminPassword;
           }
-          // lib.optionalAttrs (cfg.vault != null) {
+          // lib.optionalAttrs hasVault {
             KC_VAULT_DIR = "/run/keycloak/secrets";
           };
           serviceConfig = {
@@ -780,9 +781,7 @@ in
                 "ssl_cert:${cfg.sslCertificate}"
                 "ssl_key:${cfg.sslCertificateKey}"
               ]
-              ++ optionals (cfg.vault != null && cfg.vault != { }) (
-                lib.mapAttrsToList (name: value: "${name}:${value}") cfg.vault
-              );
+              ++ optionals hasVault (lib.mapAttrsToList (name: value: "${name}:${value}") cfg.vault);
             User = "keycloak";
             Group = "keycloak";
             DynamicUser = true;
@@ -816,7 +815,7 @@ in
             mkdir -p /run/keycloak/ssl
             cp "$CREDENTIALS_DIRECTORY"/ssl_{cert,key} /run/keycloak/ssl/
           ''
-          + optionalString (cfg.vault != null && cfg.vault != { }) (
+          + optionalString hasVault (
             lib.concatStrings (
               [
                 ''
