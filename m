From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vaultwarden: refactor
Date: Mon, 29 Dec 2025 17:21:18 +0000
Message-ID: <475097.patch.fe401c41da0c@nixpkgs.nixlore.dev>
In-Reply-To: <475097@nixpkgs.nixlore.dev>
References: <475097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475097/commits/fe401c41da0c50b1a49badc80044eadeb14bcd8f
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove unnecessary `with pkgs` in systemd service definition
---
 nixos/modules/services/security/vaultwarden/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index d8b19dfb282d..b43ecc58f156 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -270,7 +270,7 @@ in
         after = [ "network-online.target" ] ++ lib.optional cfg.configurePostgres "postgresql.target";
         requires = lib.mkIf cfg.configurePostgres [ "postgresql.target" ];
         wants = [ "network-online.target" ];
-        path = with pkgs; [ openssl ];
+        path = [ pkgs.openssl ];
         serviceConfig = {
           User = user;
           Group = group;
@@ -326,7 +326,7 @@ in
           DATA_FOLDER = dataDir;
           BACKUP_FOLDER = cfg.backupDir;
         };
-        path = with pkgs; [ sqlite ];
+        path = [ pkgs.sqlite ];
         # if both services are started at the same time, vaultwarden fails with "database is locked"
         before = [ "vaultwarden.service" ];
         serviceConfig = {
