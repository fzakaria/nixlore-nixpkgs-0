From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.restic: check that ExecStart is generated
Date: Thu, 17 Sep 2026 12:00:33 +0000
Message-ID: <564192.patch.b1ff1db01a22@nixpkgs.nixlore.dev>
In-Reply-To: <564192@nixpkgs.nixlore.dev>
References: <564192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564192/commits/b1ff1db01a22b23202f8059052eaa5747f49502a
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that my backup service would not start because it had no
`ExecStart`. This can happen when no `paths`, `command` or
`dynamicFilesFrom` is set.
---
 nixos/modules/services/backup/restic.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 8344fc84246a..f5db2a69b3c6 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -372,6 +372,15 @@ in
             || (backup.environmentFile != null);
           message = "services.restic.backups.${name}: exactly one of repository, repositoryFile or environmentFile should be set";
         }
+        {
+          assertion =
+            let
+              fileBackup = (backup.paths != null && backup.paths != [ ]) || backup.dynamicFilesFrom != null;
+              commandBackup = backup.command != [ ];
+            in
+            fileBackup || commandBackup;
+          message = "services.restic.backups.${name}: please set one of `command`, `paths` or `dynamicFilesFrom`.";
+        }
         {
           assertion =
             let
