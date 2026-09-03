From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/btrfs: use systemd templates
Date: Thu, 03 Sep 2026 19:40:14 +0000
Message-ID: <559627.patch.62d1b8c71f04@nixpkgs.nixlore.dev>
In-Reply-To: <559627@nixpkgs.nixlore.dev>
References: <559627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559627/commits/62d1b8c71f04be436263c67a4f14421ffeb25356
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reduces the amount of generated services/scripts/timers
and implements some improvements:

- the command lines passed to systemd are now escaped
- the `CPUSchedulingPolicy` is set to `idle`
- fix possible race condition between cancellation and
  completion of a running scrub when stopping the service.
- the filesystem to be scrubbed is automatically mounted when the unit is started
---
 .../manual/release-notes/rl-2611.section.md   |   3 +
 nixos/modules/tasks/filesystems/btrfs.nix     | 141 ++++++++++--------
 2 files changed, 83 insertions(+), 61 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index f3bbaff4a25e..cf4e5117b754 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -322,6 +322,9 @@
   Migrating sites to Grav 2 is a [manual process](https://learn.getgrav.org/20/migration/manual-migration) with this package since the migration plugin cannot modify the Nix store.
   The [`services.grav.package`](#opt-services.grav.package) option defaults to `pkgs.grav_2` if [`system.stateVersion`](#opt-system.stateVersion) >=26.11.
 
+- The implementation of [`services.btrfs.autoScrub`](#opt-services.btrfs.autoScrub.enable) has been refactored to use systemd templates.
+  As part of this change, mountpoints to be scrubbed are now automatically mounted (if not already mounted) when the unit is started.
+
 - `services.plausible` can now again seed an initial admin user declaratively via [`services.plausible.adminUser.email`](#opt-services.plausible.adminUser.email).
   This makes fully declarative deployments safer: Otherwise the user needed to either accept Plausible's unauthenticated "first launch" setup wizard, which lets anyone reaching the instance create the first admin account, or do more work (deploying with NixOS's default binding to `localhost` without exposing it publicly, going through the wizard, and then deploying Plausible exposed to the Internet).
   This option was previously removed with NixOS 25.05 due to an upstream Plausible change making declarative admin creation more difficult, but this change re-implements the admin creation directly.
diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
index 80661e8e3af7..771e41816967 100644
--- a/nixos/modules/tasks/filesystems/btrfs.nix
+++ b/nixos/modules/tasks/filesystems/btrfs.nix
@@ -15,11 +15,12 @@ let
     mkIf
     optionals
     mkDefault
-    nameValuePair
-    listToAttrs
     filterAttrs
     mapAttrsToList
     foldl'
+    getExe
+    escape
+    versionOlder
     ;
 
   inInitrd = config.boot.initrd.supportedFilesystems.btrfs or false;
@@ -149,66 +150,84 @@ in
           )
         );
 
-      # TODO: Did not manage to do it via the usual btrfs-scrub@.timer/.service
-      # template units due to problems enabling the parameterized units,
-      # so settled with many units and templating via nix for now.
-      # https://github.com/NixOS/nixpkgs/pull/32496#discussion_r156527544
-      systemd.timers =
-        let
-          scrubTimer =
-            fs:
-            let
-              fs' = utils.escapeSystemdPath fs;
-            in
-            nameValuePair "btrfs-scrub-${fs'}" {
-              description = "regular btrfs scrub timer on ${fs}";
-
-              wantedBy = [ "timers.target" ];
-              timerConfig = {
-                OnCalendar = cfgScrub.interval;
-                AccuracySec = "1d";
-                Persistent = true;
-              };
-            };
-        in
-        listToAttrs (map scrubTimer cfgScrub.fileSystems);
+      systemd.services."btrfs-scrub@" = {
+        description = "btrfs scrub on %f";
+        documentation = [ "man:btrfs-scrub(8)" ];
+        # scrub prevents suspend2ram or proper shutdown on linux < 6.19
+        conflicts = optionals (versionOlder config.boot.kernelPackages.kernel.version "6.19") [
+          "shutdown.target"
+          "sleep.target"
+        ];
+        before = optionals (versionOlder config.boot.kernelPackages.kernel.version "6.19") [
+          "shutdown.target"
+          "sleep.target"
+        ];
+
+        unitConfig.RequiresMountsFor = "%f";
+
+        serviceConfig =
+          let
+            btrfsCmd = getExe pkgs.btrfs-progs;
+            btrfsCancelCmd = pkgs.writers.writePython3 "btrfs-scrub-maybe-cancel" { } ''
+              import subprocess
+              import sys
+
+              btrfs = "${escape [ "\"" "\\" ] btrfsCmd}"
+              result = subprocess.run(
+                  [btrfs, "scrub", "cancel"] + sys.argv[1:],
+                  stderr=subprocess.PIPE,
+                  check=False,
+                  shell=False
+              )
+
+              # ignore errors if there was no running scrub to cancel
+              if result.returncode == 2:
+                  sys.exit(0)
+
+              sys.stderr.buffer.write(result.stderr)
+              sys.exit(result.returncode)
+            '';
+            additionalScrubArgs = optionals (cfgScrub.limit != null) [
+              "--limit"
+              cfgScrub.limit
+            ];
+          in
+          {
+            # simple and not oneshot, otherwise ExecStop is not used
+            Type = "simple";
+            Nice = 19;
+            CPUSchedulingPolicy = "idle";
+            IOSchedulingClass = "idle";
+            ExecStart = "${
+              utils.escapeSystemdExecArgs (
+                [
+                  btrfsCmd
+                  "scrub"
+                  "start"
+                  "-B"
+                ]
+                ++ additionalScrubArgs
+              )
+            } %f";
+            # if the service is stopped before scrub end, cancel it
+            ExecStop = "${utils.escapeSystemdExecArg btrfsCancelCmd} %f";
+          };
+      };
 
-      systemd.services =
-        let
-          scrubService =
-            fs:
-            let
-              fs' = utils.escapeSystemdPath fs;
-            in
-            nameValuePair "btrfs-scrub-${fs'}" {
-              description = "btrfs scrub on ${fs}";
-              documentation = [ "man:btrfs-scrub(8)" ];
-              # scrub prevents suspend2ram or proper shutdown on linux < 6.19
-              conflicts = lib.optionals (lib.versionOlder config.boot.kernelPackages.kernel.version "6.19") [
-                "shutdown.target"
-                "sleep.target"
-              ];
-              before = lib.optionals (lib.versionOlder config.boot.kernelPackages.kernel.version "6.19") [
-                "shutdown.target"
-                "sleep.target"
-              ];
-
-              serviceConfig = {
-                # simple and not oneshot, otherwise ExecStop is not used
-                Type = "simple";
-                Nice = 19;
-                IOSchedulingClass = "idle";
-                ExecStart = "${pkgs.btrfs-progs}/bin/btrfs scrub start -B ${
-                  lib.optionalString (cfgScrub.limit != null) "--limit ${cfgScrub.limit}"
-                } ${fs}";
-                # if the service is stopped before scrub end, cancel it
-                ExecStop = pkgs.writeShellScript "btrfs-scrub-maybe-cancel" ''
-                  (${pkgs.btrfs-progs}/bin/btrfs scrub status ${fs} | ${pkgs.gnugrep}/bin/grep finished) || ${pkgs.btrfs-progs}/bin/btrfs scrub cancel ${fs}
-                '';
-              };
-            };
-        in
-        listToAttrs (map scrubService cfgScrub.fileSystems);
+      systemd.timers."btrfs-scrub@" = {
+        description = "Regular btrfs scrub on %f";
+        documentation = [ "man:btrfs-scrub(8)" ];
+
+        timerConfig = {
+          OnCalendar = cfgScrub.interval;
+          AccuracySec = "1d";
+          Persistent = true;
+        };
+      };
+
+      systemd.targets.timers.wants = map (
+        fs: "btrfs-scrub@${utils.escapeSystemdPath fs}.timer"
+      ) cfgScrub.fileSystems;
     })
   ];
 }
