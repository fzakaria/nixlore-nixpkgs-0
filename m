From: "wellWINeo" <stepan@uspenskiy.su>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vaultwarden: respect DATA_FOLDER override in backup service
Date: Sat, 09 May 2026 15:57:05 +0000
Message-ID: <518425.patch.f5c3d4f9ddc4@nixpkgs.nixlore.dev>
In-Reply-To: <518425@nixpkgs.nixlore.dev>
References: <518425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518425/commits/f5c3d4f9ddc40164100270fdd9191c301f4774f2
X-GitHub-Login: wellWINeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The backup service hardcoded DATA_FOLDER to the local dataDir variable
(which always resolves to /var/lib/vaultwarden), ignoring any user
override set via services.vaultwarden.config.DATA_FOLDER.

This caused backups to always read from the default directory even when
the vaultwarden service itself was configured to use a different data
path.
---
 nixos/modules/services/security/vaultwarden/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index b43ecc58f156..8204e8ad6fc4 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -323,7 +323,7 @@ in
       services.backup-vaultwarden = lib.mkIf (cfg.backupDir != null) {
         description = "Backup vaultwarden";
         environment = {
-          DATA_FOLDER = dataDir;
+          DATA_FOLDER = configEnv.DATA_FOLDER;
           BACKUP_FOLDER = cfg.backupDir;
         };
         path = [ pkgs.sqlite ];
