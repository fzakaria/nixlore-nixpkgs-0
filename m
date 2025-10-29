From: "Artem Sheremet" <dot.doom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/borgbackup: Add option createCommand
Date: Wed, 29 Oct 2025 19:40:59 +0000
Message-ID: <456803.patch.628afad9a120@nixpkgs.nixlore.dev>
In-Reply-To: <456803@nixpkgs.nixlore.dev>
References: <456803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456803/commits/628afad9a120e0deb67bfb1b50ed677c1b1840d7
X-GitHub-Login: dotdoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an option `service.borgbackup.jobs.<name>.createCommand`
that allows using `borg import-tar` rather than `borg create` to import
an archive.
---
 nixos/modules/services/backup/borgbackup.nix | 64 ++++++++++++--------
 nixos/tests/borgbackup.nix                   |  2 +-
 2 files changed, 41 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 505f25199d1a..2512f4643c68 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -91,13 +91,13 @@ let
       ''
       + (
         let
-          import-tar = cfg.dumpCommand != null && cfg.dumpCommandProducesTar;
+          import-tar = cfg.createCommand == "import-tar";
         in
         ''
           (
             set -o pipefail
             ${lib.optionalString (cfg.dumpCommand != null) ''${lib.escapeShellArg cfg.dumpCommand} | \''}
-            borgWrapper ${if import-tar then "import-tar" else "create"} "''${extraArgs[@]}" \
+            borgWrapper ${lib.escapeShellArg cfg.createCommand} "''${extraArgs[@]}" \
               --compression ${cfg.compression} \
               ${lib.optionalString (!import-tar) "--exclude-from ${mkExcludeFile cfg}"} \
               ${lib.optionalString (!import-tar) "--patterns-from ${mkPatternsFile cfg}"} \
@@ -315,15 +315,20 @@ let
     '';
   };
 
-  mkCreateCommandAssertions = name: cfg: {
-    assertion =
-      (cfg.exclude == [ ] && cfg.patterns == [ ])
-      || cfg.dumpCommand == null
-      || !cfg.dumpCommandProducesTar;
+  mkCreateCommandImportTarDumpCommandAssertion = name: cfg: {
+    assertion = cfg.createCommand != "import-tar" || cfg.dumpCommand != null;
+    message = ''
+      Option borgbackup.jobs.${name}.dumpCommand is required when createCommand
+      is set to "import-tar".
+    '';
+  };
+
+  mkCreateCommandImportTarExclusionsAssertion = name: cfg: {
+    assertion = cfg.createCommand != "import-tar" || (cfg.exclude == [ ] && cfg.patterns == [ ]);
     message = ''
-      Options borgbackup.jobs.${name}.exclude and borgbackup.jobs.${name}.patterns
-      have no effect when dumpCommand is specified and dumpCommandProducesTar is
-      true, as they are not supported by "borg import-tar".
+      Options borgbackup.jobs.${name}.exclude and
+      borgbackup.jobs.${name}.patterns have no effect when createCommand is set
+      to "import-tar".
     '';
   };
 
@@ -394,6 +399,25 @@ in
         { name, config, ... }:
         {
           options = {
+            createCommand = lib.mkOption {
+              type = lib.types.enum [
+                "create"
+                "import-tar"
+              ];
+              description = ''
+                Borg command to use for archive creation. The default (`create`)
+                creates a regular Borg archive.
+
+                Use `import-tar` to instead read a tar archive stream from
+                {option}`dumpCommand` output and import its contents into the
+                repository.
+
+                `import-tar` can not be used together with {option}`exclude` or
+                {option}`patterns`.
+              '';
+              default = "create";
+              example = "import-tar";
+            };
 
             paths = lib.mkOption {
               type = with lib.types; nullOr (coercedTo str lib.singleton (listOf str));
@@ -415,17 +439,6 @@ in
               example = "/path/to/createZFSsend.sh";
             };
 
-            dumpCommandProducesTar = lib.mkOption {
-              type = lib.types.bool;
-              default = false;
-              description = ''
-                Set to `true` to use {command}`borg import-tar` instead of
-                {command}`borg create` when creating an archive. Has no effect
-                when {option}`dumpCommand` is unset.
-              '';
-              example = true;
-            };
-
             repo = lib.mkOption {
               type = lib.types.str;
               description = "Remote or local repository to back up to.";
@@ -585,7 +598,8 @@ in
                 Exclude paths matching any of the given patterns. See
                 {command}`borg help patterns` for pattern syntax.
 
-                Conflicts with {option}`dumpCommandProducesTar`.
+                Can not be set when {option}`createCommand` is set to
+                `import-tar`.
               '';
               default = [ ];
               example = [
@@ -602,7 +616,8 @@ in
                 matches before an exclude pattern (prefix `-`), the file is
                 backed up. See [{command}`borg help patterns`](https://borgbackup.readthedocs.io/en/stable/usage/help.html#borg-patterns) for pattern syntax.
 
-                Conflicts with {option}`dumpCommandProducesTar`.
+                Can not be set when {option}`createCommand` is set to
+                `import-tar`.
               '';
               default = [ ];
               example = [
@@ -920,7 +935,8 @@ in
         lib.mapAttrsToList mkPassAssertion jobs
         ++ lib.mapAttrsToList mkKeysAssertion repos
         ++ lib.mapAttrsToList mkSourceAssertions jobs
-        ++ lib.mapAttrsToList mkCreateCommandAssertions jobs
+        ++ lib.mapAttrsToList mkCreateCommandImportTarDumpCommandAssertion jobs
+        ++ lib.mapAttrsToList mkCreateCommandImportTarExclusionsAssertion jobs
         ++ lib.mapAttrsToList mkRemovableDeviceAssertions jobs;
 
       systemd.tmpfiles.settings = lib.mapAttrs' mkTmpfiles jobs;
diff --git a/nixos/tests/borgbackup.nix b/nixos/tests/borgbackup.nix
index 4233df57ad71..ed965600d277 100644
--- a/nixos/tests/borgbackup.nix
+++ b/nixos/tests/borgbackup.nix
@@ -98,7 +98,7 @@ in
             dumpCommand = pkgs.writeScript "createTarArchive" ''
               ${lib.getExe pkgs.gnutar} cf - ${dataDir}
             '';
-            dumpCommandProducesTar = true;
+            createCommand = "import-tar";
             repo = localTarRepo;
             # Make sure in import-tar mode encryption flags are still respected.
             encryption = {
