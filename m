From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] restic: implement fileBackup contract provider
Date: Tue, 19 May 2026 20:35:45 +0000
Message-ID: <522054.patch.951f1b208b90@nixpkgs.nixlore.dev>
In-Reply-To: <522054@nixpkgs.nixlore.dev>
References: <522054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522054/commits/951f1b208b90f60078974e439074bdb77435f85d
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix    | 191 +++++++++++++++++---
 nixos/tests/contracts/default.nix           |   1 +
 nixos/tests/contracts/fileBackup/restic.nix |  34 ++++
 3 files changed, 201 insertions(+), 25 deletions(-)
 create mode 100644 nixos/tests/contracts/fileBackup/restic.nix

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index b7d6424fe424..342e337566a1 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -8,6 +8,78 @@
 let
   # Type for a valid systemd unit option. Needed for correctly passing "timerConfig" to "systemd.timers"
   inherit (utils.systemdUtils.unitOptions) unitOption;
+
+  mkScript =
+    name: backup:
+    let
+      extraOptions = lib.concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
+      resticCmd = "${lib.getExe backup.package}${extraOptions}";
+    in
+    pkgs.writeShellScriptBin "restic-${name}" ''
+      set -a  # automatically export variables
+      ${lib.optionalString (backup.environmentFile != null) "source ${backup.environmentFile}"}
+      # set same environment variables as the systemd service
+      ${lib.pipe config.systemd.services."restic-backups-${name}".environment [
+        (lib.filterAttrs (n: v: v != null && n != "PATH"))
+        (lib.mapAttrs (_: v: "${v}"))
+        lib.toShellVars
+      ]}
+      PATH=${config.systemd.services."restic-backups-${name}".environment.PATH}:$PATH
+
+      exec ${resticCmd} "$@"
+    '';
+
+  mkBackupContractScript =
+    name: backup:
+    let
+      script = mkScript name backup;
+    in
+    # I chose to base the contract script on the existing script
+    # to avoid duplicating the environment variables logic.
+    # Similarly, I based the backup command on the systemd service
+    # because it already handled giving the source directories.
+    # I prioritized a small diff size.
+    pkgs.writeShellApplication {
+      name = "restic-${name}";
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
+          exec ${lib.getExe script} restore "$snapshot" --target /
+        elif [ "$1" = "backup" ]; then
+          shift
+
+          systemctl start --wait restic-backups-${name}
+        elif [ "$1" = "snapshots" ]; then
+          shift
+
+          ${lib.getExe script} snapshots --json \
+            | ${pkgs.jq}/bin/jq '.[].id'
+        elif [ "$1" = "exec" ]; then
+          shift
+
+          exec ${lib.getExe script} "$@"
+        else
+          usage
+          exit 1
+        fi
+      '';
+    };
 in
 {
   options.services.restic.backups = lib.mkOption {
@@ -16,7 +88,7 @@ in
     '';
     type = lib.types.attrsOf (
       lib.types.submodule (
-        { name, ... }:
+        { name, config, ... }:
         {
           options = {
             passwordFile = lib.mkOption {
@@ -134,12 +206,19 @@ in
               # This is nullable for legacy reasons only. We should consider making it a pure listOf
               # after some time has passed since this comment was added.
               type = lib.types.nullOr (lib.types.listOf lib.types.str);
-              default = [ ];
+              default =
+                if config.fileBackupContract == null then
+                  [ ]
+                else
+                  config.fileBackupContract.input.sourceDirectories;
               description = ''
                 Which paths to backup, in addition to ones specified via
                 `dynamicFilesFrom`.  If null or an empty array and
                 `dynamicFilesFrom` is also null, no backup command will be run.
                  This can be used to create a prune-only job.
+
+                If using the `fileBackupContract`, this option is set through
+                the `sourceDirectories` option of the contract.
               '';
               example = [
                 "/var/lib/postgresql"
@@ -164,7 +243,8 @@ in
 
             exclude = lib.mkOption {
               type = lib.types.listOf lib.types.str;
-              default = [ ];
+              default =
+                if config.fileBackupContract == null then [ ] else config.fileBackupContract.input.excludePatterns;
               description = ''
                 Patterns to exclude when backing up. See
                 https://restic.readthedocs.io/en/latest/040_backup.html#excluding-files for
@@ -197,9 +277,13 @@ in
 
             user = lib.mkOption {
               type = lib.types.str;
-              default = "root";
+              default =
+                if config.fileBackupContract == null then "root" else config.fileBackupContract.input.user;
               description = ''
                 As which user the backup should run.
+
+                If using the `fileBackupContract`, this option is set through
+                the `user` option of the contract.
               '';
               example = "postgresql";
             };
@@ -254,7 +338,7 @@ in
 
             runCheck = lib.mkOption {
               type = lib.types.bool;
-              default = builtins.length config.services.restic.backups.${name}.checkOpts > 0;
+              default = builtins.length config.checkOpts > 0;
               defaultText = lib.literalExpression "builtins.length config.services.backups.${name}.checkOpts > 0";
               description = "Whether to run the `check` command with the provided `checkOpts` options.";
               example = true;
@@ -318,6 +402,79 @@ in
               '';
               example = 0.1;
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
@@ -500,6 +657,7 @@ in
         }
       )
     ) config.services.restic.backups;
+
     systemd.timers = lib.mapAttrs' (
       name: backup:
       lib.nameValuePair "restic-backups-${name}" {
@@ -510,25 +668,8 @@ in
     ) (lib.filterAttrs (_: backup: backup.timerConfig != null) config.services.restic.backups);
 
     # generate wrapper scripts, as described in the createWrapper option
-    environment.systemPackages = lib.mapAttrsToList (
-      name: backup:
-      let
-        extraOptions = lib.concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
-        resticCmd = "${lib.getExe backup.package}${extraOptions}";
-      in
-      pkgs.writeShellScriptBin "restic-${name}" ''
-        set -a  # automatically export variables
-        ${lib.optionalString (backup.environmentFile != null) "source ${backup.environmentFile}"}
-        # set same environment variables as the systemd service
-        ${lib.pipe config.systemd.services."restic-backups-${name}".environment [
-          (lib.filterAttrs (n: v: v != null && n != "PATH"))
-          (lib.mapAttrs (_: v: "${v}"))
-          lib.toShellVars
-        ]}
-        PATH=${config.systemd.services."restic-backups-${name}".environment.PATH}:$PATH
-
-        exec ${resticCmd} "$@"
-      ''
-    ) (lib.filterAttrs (_: v: v.createWrapper) config.services.restic.backups);
+    environment.systemPackages = (
+      lib.mapAttrsToList mkScript (lib.filterAttrs (_: v: v.createWrapper) config.services.restic.backups)
+    );
   };
 }
diff --git a/nixos/tests/contracts/default.nix b/nixos/tests/contracts/default.nix
index a0cb17be1ac8..976e5d674c34 100644
--- a/nixos/tests/contracts/default.nix
+++ b/nixos/tests/contracts/default.nix
@@ -10,4 +10,5 @@
 
        <contract name>-<provider name> = runTest ./<contract name>/<provider name>.nix
   */
+  fileBackup-restic = runTest ./fileBackup/restic.nix;
 }
diff --git a/nixos/tests/contracts/fileBackup/restic.nix b/nixos/tests/contracts/fileBackup/restic.nix
new file mode 100644
index 000000000000..a9a58dd45a21
--- /dev/null
+++ b/nixos/tests/contracts/fileBackup/restic.nix
@@ -0,0 +1,34 @@
+args@{ lib, pkgs, ... }:
+let
+  genericTest = import ./genericTest.nix args;
+in
+genericTest {
+  providerName = "restic";
+  maintainers = [ lib.maintainers.ibizaman ];
+
+  providerRoot = [
+    "services"
+    "restic"
+    "backups"
+    "mytest"
+    "fileBackupContract"
+  ];
+
+  imports = [
+    ../../../modules/services/backup/restic.nix
+    (
+      { config, ... }:
+      {
+        systemd.tmpfiles.rules = [
+          "d /opt/repos/mytest 0750 ${config.test.input.user} root - -"
+        ];
+
+        services.restic.backups.mytest = {
+          initialize = true;
+          passwordFile = "${pkgs.writeText "passphrase" "mypassphrase"}";
+          repository = "/opt/repos/mytest";
+        };
+      }
+    )
+  ];
+}
