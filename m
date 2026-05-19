From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] borgbackup: implement fileBackup contract provider
Date: Tue, 19 May 2026 20:35:46 +0000
Message-ID: <522054.patch.f8ea94f21622@nixpkgs.nixlore.dev>
In-Reply-To: <522054@nixpkgs.nixlore.dev>
References: <522054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522054/commits/f8ea94f216221ac615ed4170877b8f87448bed92
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgbackup.nix  | 146 +++++++++++++++++-
 nixos/tests/contracts/default.nix             |   1 +
 .../tests/contracts/fileBackup/borgbackup.nix |   5 +-
 3 files changed, 141 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 59581daeb721..1d2f80ad2ba1 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -220,10 +220,9 @@ let
           )}
       '';
 
-  # Returns a singleton list, due to usage of lib.optional
   mkBorgWrapper =
     name: cfg:
-    lib.optional (cfg.wrapper != "" && cfg.wrapper != null) (mkWrapperDrv {
+    mkWrapperDrv {
       original = lib.getExe config.services.borgbackup.package;
       name = cfg.wrapper;
       set = {
@@ -232,7 +231,58 @@ let
       // (mkPassEnv cfg)
       // cfg.environment;
       extraArgs = cfg.extraArgs or null;
-    });
+    };
+
+  mkBackupContractScript =
+    name: backup:
+    let
+      script = mkBorgWrapper name backup;
+    in
+    # I chose to base the contract script on the existing script
+    # to avoid duplicating the environment variables logic.
+    # Similarly, I based the backup command on the systemd service
+    # because it already handled giving the source directories.
+    # I prioritized a small diff size.
+    pkgs.writeShellApplication {
+      name = "borgbackup-${name}";
+      text = ''
+        usage() {
+          echo "$0 snapshots"
+          echo "$0 backup"
+          echo "$0 restore <snapshot>"
+          echo "$0 exec <arg> [<arg>...]"
+        }
+
+        if [ -z "''${1:-}" ]; then
+          usage
+          exit 0
+        fi
+
+        if [ "$1" = "restore" ]; then
+          shift
+          snapshot="$1"
+
+          echo "Will restore snapshot '$snapshot'"
+
+          (cd / && exec ${script}/bin/borg-job-${name} extract "::$snapshot")
+        elif [ "$1" = "backup" ]; then
+          shift
+
+          systemctl start --wait borgbackup-job-${name}
+        elif [ "$1" = "snapshots" ]; then
+          shift
+
+          ${script}/bin/borg-job-${name} list --short
+        elif [ "$1" = "exec" ]; then
+          shift
+
+          exec ${script}/bin/borg-job-${name} "$@"
+        else
+          usage
+          exit 1
+        fi
+      '';
+    };
 
   # Paths listed in ReadWritePaths must exist before service is started
   mkTmpfiles =
@@ -423,7 +473,11 @@ in
 
             paths = lib.mkOption {
               type = with lib.types; nullOr (coercedTo str lib.singleton (listOf str));
-              default = null;
+              default =
+                if config.fileBackupContract == null then
+                  null
+                else
+                  config.fileBackupContract.input.sourceDirectories;
               description = ''
                 Path(s) to back up.
                 Mutually exclusive with {option}`dumpCommand`.
@@ -518,7 +572,8 @@ in
                 User or group need read permission
                 for the specified {option}`paths`.
               '';
-              default = "root";
+              default =
+                if config.fileBackupContract == null then "root" else config.fileBackupContract.input.user;
             };
 
             group = lib.mkOption {
@@ -603,7 +658,9 @@ in
                 Can not be set when {option}`createCommand` is set to
                 `import-tar`.
               '';
-              default = [ ];
+              default = lib.optionals (config.fileBackupContract == null) (
+                map (n: "sh:**/${n}") config.fileBackupContract.input.excludePatterns
+              );
               example = [
                 "/home/*/.cache"
                 "/nix"
@@ -830,6 +887,79 @@ in
               default = [ ];
               example = [ "--cleanup-commits" ];
             };
+
+            fileBackupContract = lib.mkOption {
+              description = "Provider of the fileBackup contract.";
+              default = null;
+              type = lib.types.nullOr (
+                lib.types.submodule {
+                  options = {
+                    input = {
+                      user = lib.mkOption {
+                        description = ''
+                          As which user the backup should run.
+                        '';
+                        type = lib.types.str;
+                        example = "vaultwarden";
+                      };
+
+                      sourceDirectories = lib.mkOption {
+                        description = ''
+                          Directories to backup.
+                        '';
+                        type = lib.types.nonEmptyListOf lib.types.str;
+                        example = [
+                          "/var/lib/vaultwarden"
+                        ];
+                      };
+
+                      excludePatterns = lib.mkOption {
+                        description = ''
+                          File patterns to exclude.
+                        '';
+                        type = lib.types.listOf lib.types.str;
+                        default = [ ];
+                      };
+                    };
+                    output = {
+                      script = lib.mkOption {
+                        description = ''
+                          Script that provide the following commands
+                          and runs with the necessary environment variables:
+
+                          - Listing snapshots:
+
+                            ```bash
+                            <script> snaphots
+                            ```
+
+                          - Restore a snapshot:
+
+                            ```bash
+                            <script> restore <snapshot>
+                            ```
+
+                          - Take a backup:
+
+                            ```bash
+                            <script> backup
+                            ```
+
+                          - Pass a custom command to the underlying provider:
+
+                            ```bash
+                            <script> exec <arg> [<arg> ...]
+                            ```
+                        '';
+                        type = lib.types.package;
+                        default = mkBackupContractScript name config;
+                        defaultText = "/path/to/script";
+                      };
+                    };
+                  };
+                }
+              );
+            };
           };
         }
       )
@@ -961,7 +1091,9 @@ in
       environment.systemPackages = [
         config.services.borgbackup.package
       ]
-      ++ (lib.flatten (lib.mapAttrsToList mkBorgWrapper jobs));
+      ++ (lib.mapAttrsToList mkBorgWrapper (
+        lib.filterAttrs (_: cfg: cfg.wrapper != "" && cfg.wrapper != null) jobs
+      ));
     }
   );
 }
diff --git a/nixos/tests/contracts/default.nix b/nixos/tests/contracts/default.nix
index 976e5d674c34..358d9d95ac03 100644
--- a/nixos/tests/contracts/default.nix
+++ b/nixos/tests/contracts/default.nix
@@ -10,5 +10,6 @@
 
        <contract name>-<provider name> = runTest ./<contract name>/<provider name>.nix
   */
+  fileBackup-borgbackup = runTest ./fileBackup/borgbackup.nix;
   fileBackup-restic = runTest ./fileBackup/restic.nix;
 }
diff --git a/nixos/tests/contracts/fileBackup/borgbackup.nix b/nixos/tests/contracts/fileBackup/borgbackup.nix
index 4c892075e1fd..8b2be6764090 100644
--- a/nixos/tests/contracts/fileBackup/borgbackup.nix
+++ b/nixos/tests/contracts/fileBackup/borgbackup.nix
@@ -19,12 +19,9 @@ genericTest {
     (
       { config, ... }:
       {
-        # systemd.tmpfiles.rules = [
-        #   "d /opt/repos/mytest 0750 ${config.test.input.user} root - -"
-        # ];
-
         services.borgbackup.jobs.mytest = {
           doInit = true;
+          encryption.mode = "repokey";
           encryption.passphrase = "${pkgs.writeText "passphrase" "mypassphrase"}";
           repo = "/opt/repos/mytest";
         };
