From: =?utf-8?q?Ramona_=C5=81uczkiewicz?= <ja@agares.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/restic: allow passing global flags to the restic binary
Date: Mon, 20 Oct 2025 14:24:28 +0000
Message-ID: <453881.patch.bfbd2165440c@nixpkgs.nixlore.dev>
In-Reply-To: <453881@nixpkgs.nixlore.dev>
References: <453881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453881/commits/bfbd2165440c7ed076b50cbc5e4f3b0dbf276e15
X-GitHub-Login: ramonacat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change it was impossible to pass global options, such as for
example `--retry-lock` to the restic binary without workarounds such as
passing a wrapper package.
This also makes the options more consistent (i.e. `extraOpts` is similar
to `pruneOpts`, `backupOpts`, etc.).
---
 nixos/modules/services/backup/restic.nix | 41 ++++++++++++++++++++----
 nixos/tests/restic.nix                   |  4 +--
 2 files changed, 36 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 85bb1cd0bf41..38746c2e053c 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -227,6 +227,18 @@ in
               ];
             };
 
+            extraOpts = lib.mkOption {
+              type = lib.types.listOf lib.types.str;
+              default = [ ];
+              description = ''
+                Extra global options to be passed to restic.
+              '';
+              example = [
+                "--retry-lock=15m"
+                "--option=sftp.command='ssh backup@192.168.1.100 -i /home/user/.ssh/id_rsa -s sftp'"
+              ];
+            };
+
             initialize = lib.mkOption {
               type = lib.types.bool;
               default = false;
@@ -335,8 +347,8 @@ in
         paths = [ "/home" ];
         repository = "sftp:backup@host:/backups/home";
         passwordFile = "/etc/nixos/secrets/restic-password";
-        extraOptions = [
-          "sftp.command='ssh backup@host -i /etc/nixos/secrets/backup-private-key -s sftp'"
+        extraOpts = [
+          "--option=sftp.command='ssh backup@host -i /etc/nixos/secrets/backup-private-key -s sftp'"
         ];
         timerConfig = {
           OnCalendar = "00:05";
@@ -387,18 +399,31 @@ in
         }
       ]) config.services.restic.backups
     );
+    warnings = lib.flatten (
+      lib.mapAttrsToList (
+        name: backup:
+        if builtins.length backup.extraOptions > 0 then
+          [
+            "services.restic.backups.${name}: the extraOptions option is deprecated. Pass extended options as arguments to --option in extraOpts instead."
+          ]
+        else
+          [ ]
+      ) config.services.restic.backups
+    );
     systemd.services = lib.mapAttrs' (
       name: backup:
       let
-        extraOptions = lib.concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
+        extraOptions = lib.concatStringsSep " " (
+          (builtins.map (arg: " -o ${arg}") backup.extraOptions) ++ backup.extraOpts
+        );
         inhibitCmd = lib.concatStringsSep " " [
           "${pkgs.systemd}/bin/systemd-inhibit"
           "--mode='block'"
           "--who='restic'"
           "--what='sleep'"
-          "--why=${lib.escapeShellArg "Scheduled backup ${name}"} "
+          "--why=${lib.escapeShellArg "Scheduled backup ${name}"}"
         ];
-        resticCmd = "${lib.optionalString backup.inhibitsSleep inhibitCmd}${lib.getExe backup.package}${extraOptions}";
+        resticCmd = "${lib.optionalString backup.inhibitsSleep inhibitCmd} ${lib.getExe backup.package} ${extraOptions}";
         excludeFlags = lib.optional (
           backup.exclude != [ ]
         ) "--exclude-file=${pkgs.writeText "exclude-patterns" (lib.concatStringsSep "\n" backup.exclude)}";
@@ -512,8 +537,10 @@ in
     environment.systemPackages = lib.mapAttrsToList (
       name: backup:
       let
-        extraOptions = lib.concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
-        resticCmd = "${lib.getExe backup.package}${extraOptions}";
+        extraOptions = lib.concatStringsSep " " (
+          (builtins.map (arg: " -o ${arg}") backup.extraOptions) ++ backup.extraOpts
+        );
+        resticCmd = "${lib.getExe backup.package} ${extraOptions}";
       in
       pkgs.writeShellScriptBin "restic-${name}" ''
         set -a  # automatically export variables
diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
index 68777215c035..0c573e3432eb 100644
--- a/nixos/tests/restic.nix
+++ b/nixos/tests/restic.nix
@@ -117,8 +117,8 @@ in
             repository = sftpRepository;
             initialize = true;
             timerConfig = null; # has no effect here, just checking that it doesn't break the service
-            extraOptions = [
-              "sftp.command='ssh alice@sftp -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -s sftp'"
+            extraOpts = [
+              "--option=sftp.command='ssh alice@sftp -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -s sftp'"
             ];
           };
           remote-from-file-backup = {
