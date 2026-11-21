From: "ostermayer" <ostermayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postgresql-backup: order units after postgresql.target
Date: Sat, 21 Nov 2026 13:47:06 +0000
Message-ID: <591320.patch.53305dfced00@nixpkgs.nixlore.dev>
In-Reply-To: <591320@nixpkgs.nixlore.dev>
References: <591320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591320/commits/53305dfced002053b46cd6b40938a481219ddcc0
X-GitHub-Login: ostermayer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/backup/postgresql-backup.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/backup/postgresql-backup.nix b/nixos/modules/services/backup/postgresql-backup.nix
index fb2c90f8b2e0..3b12d0fc65e5 100644
--- a/nixos/modules/services/backup/postgresql-backup.nix
+++ b/nixos/modules/services/backup/postgresql-backup.nix
@@ -36,6 +36,7 @@ let
       description = "Backup of ${db} database(s)";
 
       requires = [ "postgresql.target" ];
+      after = [ "postgresql.target" ];
 
       path = [
         pkgs.coreutils
