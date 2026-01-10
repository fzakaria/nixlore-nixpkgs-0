From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud-notify_push: assert that not the sqlite db backend is used
Date: Sat, 10 Jan 2026 23:29:34 +0000
Message-ID: <478869.patch.db5efd333de6@nixpkgs.nixlore.dev>
In-Reply-To: <478869@nixpkgs.nixlore.dev>
References: <478869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478869/commits/db5efd333de6dad08ad232994b90df572073ec9e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is only meant for development.
See https://github.com/NixOS/nixpkgs/issues/476262#issuecomment-3723699550

Closes #476262
---
 nixos/modules/services/web-apps/nextcloud-notify_push.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
index 66ad1fdc25ac..f6141e22d5c4 100644
--- a/nixos/modules/services/web-apps/nextcloud-notify_push.nix
+++ b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
@@ -72,6 +72,13 @@ in
   );
 
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = config.services.nextcloud.config.dbtype != "sqlite";
+        message = "notify_push only supports Nextcloud's with either a Postgres or MariaDB database, not sqlite.";
+      }
+    ];
+
     systemd.services = {
       nextcloud-notify_push = {
         description = "Push daemon for Nextcloud clients";
