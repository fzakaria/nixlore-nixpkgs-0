From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/pocket-id: add warnings for all currently known secrets
Date: Thu, 08 Jan 2026 01:02:50 +0000
Message-ID: <477919.patch.eff07668add9@nixpkgs.nixlore.dev>
In-Reply-To: <477919@nixpkgs.nixlore.dev>
References: <477919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477919/commits/eff07668add9ef2cad569d04231000f2c57b34a1
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/pocket-id.nix | 56 +++++++++++--------
 1 file changed, 34 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/security/pocket-id.nix b/nixos/modules/services/security/pocket-id.nix
index 2b986e9d521b..3f1ca7453407 100644
--- a/nixos/modules/services/security/pocket-id.nix
+++ b/nixos/modules/services/security/pocket-id.nix
@@ -144,28 +144,40 @@ in
 
   config = mkIf cfg.enable {
     warnings =
-      optional (cfg.settings ? MAXMIND_LICENSE_KEY)
-        "`services.pocket-id.settings.MAXMIND_LICENSE_KEY` will be stored as plaintext in the Nix store. Use `services.pocket-id.credentials.MAXMIND_LICENSE_KEY` or `services.pocket-id.environmentFile` instead."
-      ++
-        concatMap
-          (
-            # Added 2025-05-27
-            setting:
-            optional (cfg.settings ? "${setting}") ''
-              `services.pocket-id.settings.${setting}` is deprecated.
-              See [v1 migration guide](https://pocket-id.org/docs/setup/major-releases/migrate-v1).
-            ''
-          )
-          [
-            "PUBLIC_APP_URL"
-            "PUBLIC_UI_CONFIG_DISABLED"
-            "CADDY_DISABLED"
-            "CADDY_PORT"
-            "BACKEND_PORT"
-            "POSTGRES_CONNECTION_STRING"
-            "SQLITE_DB_PATH"
-            "INTERNAL_BACKEND_URL"
-          ];
+      (concatMap
+        (
+          setting:
+          optional (cfg.settings ? "${setting}") ''
+            `services.pocket-id.settings.${setting}` will be stored as plaintext in the Nix store. Use `services.pocket-id.credentials.${setting}` or `services.pocket-id.environmentFile` instead.
+          ''
+        )
+        [
+          "ENCRYPTION_KEY"
+          "MAXMIND_LICENSE_KEY"
+          "SMTP_PASSWORD"
+          "LDAP_BIND_PASSWORD"
+        ]
+      )
+      ++ (concatMap
+        (
+          # Added 2025-05-27
+          setting:
+          optional (cfg.settings ? "${setting}") ''
+            `services.pocket-id.settings.${setting}` is deprecated.
+            See [v1 migration guide](https://pocket-id.org/docs/setup/major-releases/migrate-v1).
+          ''
+        )
+        [
+          "PUBLIC_APP_URL"
+          "PUBLIC_UI_CONFIG_DISABLED"
+          "CADDY_DISABLED"
+          "CADDY_PORT"
+          "BACKEND_PORT"
+          "POSTGRES_CONNECTION_STRING"
+          "SQLITE_DB_PATH"
+          "INTERNAL_BACKEND_URL"
+        ]
+      );
 
     systemd.tmpfiles.rules = [
       "d ${cfg.dataDir} 0755 ${cfg.user} ${cfg.group}"
