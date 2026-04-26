From: "Arno Vaara" <arnovaara@kirottu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/keycloak: added `vault` option for configuring secrets with the Keycloak vault
Date: Sun, 26 Apr 2026 21:02:55 +0000
Message-ID: <513785.patch.1c7d6fa72b0f@nixpkgs.nixlore.dev>
In-Reply-To: <513785@nixpkgs.nixlore.dev>
References: <513785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513785/commits/1c7d6fa72b0fdea2ddd51fded1941812ed421bd3
X-GitHub-Login: Kirottu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be used to declaratively configure secrets for the module,
making integration with other services and secret rotation easier.
---
 nixos/modules/services/web-apps/keycloak.md  |  9 ++++++
 nixos/modules/services/web-apps/keycloak.nix | 30 +++++++++++++++++++-
 2 files changed, 38 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/keycloak.md b/nixos/modules/services/web-apps/keycloak.md
index b22b5a8cd282..c84ede86bac1 100644
--- a/nixos/modules/services/web-apps/keycloak.md
+++ b/nixos/modules/services/web-apps/keycloak.md
@@ -128,6 +128,15 @@ Keycloak through [](#opt-services.keycloak.themes). See the
 ) and the description of the aforementioned NixOS option for
 more information.
 
+## Secret vault {#module-services-keycloak-vault}
+
+The Keycloak vault is a useful tool for managing secrets, and can easily
+integrate with secret management tools like [sops-nix](https://github.com/Mic92/sops-nix)
+through the file based nature. See the
+[Using a vault section of the Keycloak Server Administration Guide](
+  https://www.keycloak.org/server/vault
+) and the description of the NixOS option for more information.
+
 ## Configuration file settings {#module-services-keycloak-settings}
 
 Keycloak server configuration parameters can be set in
diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index 1be7f974c687..e18f6c2c57ff 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -148,6 +148,20 @@ in
         '';
       };
 
+      vault = lib.mkOption {
+        type = lib.types.nullOr (lib.types.attrsOf lib.types.path);
+        default = null;
+        description = ''
+          Secrets that will available to Keycloak inside the file vault.
+          The `keycloak` user must have read access to the secret files.
+
+          See [Keycloak documentation](https://www.keycloak.org/server/vault) for more info.
+        '';
+        example = {
+          master_smtpPassword = "/var/lib/secrets/smtpPassword";
+        };
+      };
+
       database = {
         type = mkOption {
           type = enum [
@@ -519,6 +533,7 @@ in
             quarkus-systemd-notify
             quarkus-systemd-notify-deployment
           ]);
+        vaultType = if (cfg.vault != null) then "file" else null;
       };
     in
     mkIf cfg.enable {
@@ -711,8 +726,18 @@ in
               "L+".argument = "${f}";
             };
           }) cfg.realmFiles;
+          vaultList =
+            if (cfg.vault != null) then
+              (lib.mapAttrsToList (name: value: {
+                name = "/run/keycloak/secrets/${name}";
+                value = {
+                  "L+".argument = value;
+                };
+              }) cfg.vault)
+            else
+              [ ];
         in
-        builtins.listToAttrs settingsList;
+        builtins.listToAttrs (settingsList ++ vaultList);
 
       systemd.services.keycloak =
         let
@@ -751,6 +776,9 @@ in
           // lib.optionalAttrs (cfg.initialAdminPassword != null) {
             KC_BOOTSTRAP_ADMIN_USERNAME = "admin";
             KC_BOOTSTRAP_ADMIN_PASSWORD = cfg.initialAdminPassword;
+          }
+          // lib.optionalAttrs (cfg.vault != null) {
+            KC_VAULT_DIR = "/run/keycloak/secrets";
           };
           serviceConfig = {
             LoadCredential =
