From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] restic: implement streaming backup contract provider
Date: Sun, 10 Aug 2025 13:48:15 +0000
Message-ID: <432529.patch.434c6be32fb5@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529/commits/434c6be32fb53ab56737de959552241733203334
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 46 ++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index cff217aa93e6..004354228734 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -323,6 +323,10 @@ in
               type = lib.types.nullOr config.contracts.fileBackup.provider;
               default = null;
             };
+            streamingBackup = lib.mkOption {
+              type = lib.types.nullOr config.contracts.streamingBackup.provider;
+              default = null;
+            };
           };
 
           config = lib.mkMerge [
@@ -356,6 +360,48 @@ in
                 );
               };
             }
+
+            (lib.mkIf (mod.config.streamingBackup.input != null) (
+              let
+                inherit (mod.config.streamingBackup) input;
+              in
+              {
+                command = [
+                  (lib.getExe (
+                    pkgs.writeShellApplication {
+                      name = "dump.sh";
+                      text = input.backupCmd;
+                    }
+                  ))
+                ];
+                extraBackupArgs = [
+                  "--stdin-filename ${input.backupName}"
+                ];
+              }
+            ))
+            (
+              let
+                inherit (mod.config.streamingBackup) input;
+              in
+              {
+                streamingBackup.output = {
+                  backupService = "restic-backups-${name}.service";
+                  restoreScript = lib.getExe (
+                    pkgs.writeShellApplication {
+                      name = "restic-${name}";
+                      text = ''
+                        if [ "$1" = "snapshots" ]; then
+                          restic-${name} snapshots
+                        elif [ "$1" = "restore" ]; then
+                          shift
+                          restic-${name} dump "$1" ${input.backupName} | ${input.restoreCmd}
+                        fi
+                      '';
+                    }
+                  );
+                };
+              }
+            )
           ];
         }
       )
