From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/vaultwarden: remove unnecessary `with pkgs` in path definitions
Date: Fri, 31 Oct 2025 13:17:06 +0000
Message-ID: <457241.patch.276b1608545a@nixpkgs.nixlore.dev>
In-Reply-To: <457241@nixpkgs.nixlore.dev>
References: <457241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457241/commits/276b1608545a0ae0cda1cf5622fa372e3e443a4b
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simplify `path` attribute definitions by removing redundant `with pkgs`
expressions. Package references are now explicitly qualified as
`pkgs.openssl` and `pkgs.sqlite`, improving clarity and consistency with
common Nixpkgs style conventions.
---
 nixos/modules/services/security/vaultwarden/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index dc38f90171e9..14d0d413cde4 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -228,7 +228,7 @@ in
       requires =
         (lib.optionals (cfg.dbBackend == "postgresql") [ "postgresql.service" ])
         ++ (lib.optionals (cfg.dbBackend == "mysql") [ "mysql.service" ]);
-      path = with pkgs; [ openssl ];
+      path = [ pkgs.openssl ];
       serviceConfig = {
         User = user;
         Group = group;
@@ -284,7 +284,7 @@ in
         DATA_FOLDER = dataDir;
         BACKUP_FOLDER = cfg.backupDir;
       };
-      path = with pkgs; [ sqlite ];
+      path = [ pkgs.sqlite ];
       # if both services are started at the same time, vaultwarden fails with "database is locked"
       before = [ "vaultwarden.service" ];
       serviceConfig = {
