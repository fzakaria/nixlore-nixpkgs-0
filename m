From: "rokokol" <git@rokokol.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/forgejo: create the dump directory before the dump enters it
Date: Tue, 03 Nov 2026 09:21:07 +0000
Message-ID: <582601.patch.b4e300aad78b@nixpkgs.nixlore.dev>
In-Reply-To: <582601@nixpkgs.nixlore.dev>
References: <582601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582601/commits/b4e300aad78b428d001b72ec1800011d08682caa
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.forgejo.dump.backupDir` only works while the directory exists. A
systemd.tmpfiles rule declares it, and a rule cannot be ordered after an
arbitrary mount: on a filesystem of its own the rule runs before the mount and
creates the directory on the root filesystem, where the mount then hides it.
Two units then fail on the missing path:

- forgejo.service lists it in ReadWritePaths= and dies setting up its mount
  namespace: "Failed to set up mount namespacing: /dump/backup: No such file or
  directory"
- forgejo-dump.service sets WorkingDirectory= to it, and systemd changes into
  that directory before running any command of the unit, so an ExecStartPre=
  cannot create it

forgejo.service now ignores the dump directory while it does not exist.
forgejo-dump.service waits for a separate filesystem with RequiresMountsFor=,
creates the directory as root, which a mountpoint of its own requires, and
enters it from a script instead of WorkingDirectory=.

The forgejo test gains a dump-filesystem specialisation whose backupDir sits on
a tmpfs, and a subtest removes the directory, restarts forgejo and starts the
dump. Without the module change that restart fails with the mount namespace
error above.

Assisted-by: pi (deepseek-v4.1-flash)
---
 nixos/modules/services/misc/forgejo.nix | 36 +++++++++++++++++++++----
 nixos/tests/forgejo.nix                 | 30 +++++++++++++++++++++
 2 files changed, 61 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index a1d01f8db214..b85c500ab726 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -13,6 +13,20 @@ let
 
   exe = lib.getExe cfg.package;
 
+  # The dump writes into the working directory, which the service enters before running it
+  dumpCommand = lib.escapeShellArgs (
+    [
+      exe
+      "dump"
+      "--type"
+      cfg.dump.type
+    ]
+    ++ lib.optionals (cfg.dump.file != null) [
+      "--file"
+      cfg.dump.file
+    ]
+  );
+
   pg = config.services.postgresql;
   useMysql = cfg.database.type == "mysql";
   usePostgresql = cfg.database.type == "postgres";
@@ -748,7 +762,9 @@ in
         # Access write directories
         ReadWritePaths = [
           cfg.customDir
-          cfg.dump.backupDir
+          # The directory is created by forgejo-dump, and may live on a filesystem that is not
+          # mounted when this unit starts
+          "-${cfg.dump.backupDir}"
           cfg.repositoryRoot
           cfg.stateDir
           cfg.lfs.contentDir
@@ -832,13 +848,23 @@ in
         FORGEJO_CUSTOM = cfg.customDir;
       };
 
+      # The dump may live on a filesystem of its own, which is mounted only once its unit has run
+      unitConfig.RequiresMountsFor = [ cfg.dump.backupDir ];
+
       serviceConfig = {
         Type = "oneshot";
         User = cfg.user;
-        ExecStart =
-          "${exe} dump --type ${cfg.dump.type}"
-          + optionalString (cfg.dump.file != null) " --file ${cfg.dump.file}";
-        WorkingDirectory = cfg.dump.backupDir;
+        # WorkingDirectory= applies to every command of the unit, so an ExecStartPre= cannot create
+        # a directory that is not there yet: systemd changes into it before it runs the first one
+        ExecStartPre = [
+          # + because the dump may live on a mountpoint that belongs to root
+          "+${lib.getExe' pkgs.coreutils "install"} -d -m 0750 -o ${cfg.user} -g ${cfg.group} ${lib.escapeShellArg cfg.dump.backupDir}"
+        ];
+        ExecStart = pkgs.writeShellScript "forgejo-dump" ''
+          set -eu
+          cd ${lib.escapeShellArg cfg.dump.backupDir}
+          exec ${dumpCommand}
+        '';
       };
     };
 
diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
index 7c39fac06e47..1b4d57efc61e 100644
--- a/nixos/tests/forgejo.nix
+++ b/nixos/tests/forgejo.nix
@@ -107,6 +107,23 @@ let
                 file = "dump.tar.zst";
               };
             };
+            # The dump directory on a filesystem of its own, which exists only once its mount unit
+            # has run, so the tmpfiles rule for the directory cannot make it
+            specialisation.dump-filesystem = {
+              inheritParentConfig = true;
+              configuration = {
+                fileSystems."/dump" = {
+                  device = "tmpfs";
+                  fsType = "tmpfs";
+                };
+                services.forgejo.dump = {
+                  enable = true;
+                  type = "tar.zst";
+                  file = "dump.tar.zst";
+                  backupDir = "/dump/backup";
+                };
+              };
+            };
           };
         client =
           { ... }:
@@ -135,6 +152,9 @@ let
           dumpFile =
             with nodes.server.specialisation.dump.configuration.services.forgejo.dump;
             "${backupDir}/${file}";
+          dumpFileOnFilesystem =
+            with nodes.server.specialisation.dump-filesystem.configuration.services.forgejo.dump;
+            "${backupDir}/${file}";
           remoteUri = "forgejo@server:test/repo";
           remoteUriCheckoutAction = "forgejo@server:test/checkout";
 
@@ -293,6 +313,16 @@ let
               server.systemctl("start forgejo-dump")
               assert "Zstandard compressed data" in server.succeed("file ${dumpFile}")
               server.copy_from_machine("${dumpFile}")
+
+          with subtest("Testing backup service with a directory on a filesystem of its own"):
+              server.succeed("${serverSystem}/specialisation/dump-filesystem/bin/switch-to-configuration test")
+              # The activation of the switch runs the tmpfiles rule after the mount and so makes the
+              # directory; a boot into that filesystem finds it missing, because the rule runs first
+              server.succeed("rm -rf /dump/backup && systemctl reset-failed forgejo.service forgejo-dump.service")
+              server.succeed("systemctl restart forgejo.service")
+              server.systemctl("start forgejo-dump")
+              assert "Zstandard compressed data" in server.succeed("file ${dumpFileOnFilesystem}")
+              server.copy_from_machine("${dumpFileOnFilesystem}")
         '';
     };
 in
