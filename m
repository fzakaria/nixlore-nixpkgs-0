From: =?utf-8?q?Aaron_W=C3=BCrth?= <aaron.wuerth@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/autoUpgrade: escape arguments passed to `nixos-upgrade` and introduce `stateRevision` option
Date: Sun, 25 Oct 2026 20:15:02 +0000
Message-ID: <578965.patch.97f5be6f48c3@nixpkgs.nixlore.dev>
In-Reply-To: <578965@nixpkgs.nixlore.dev>
References: <578965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578965/commits/97f5be6f48c3ca0e4f6d13696e02a83885d0594d
X-GitHub-Login: aaronwuerth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`system.autoUpgrade`'s `channel`, `flags` and `flake` options (the
arguments passed to `nixos-upgrade`) will only be escaped if
`system.stateVersion` is at least 26.11, since the new behavior will
likely break the auto upgrade process for anyone who is already escaping
those options. Users with older `stateVersion`s can opt into the new
behavior by following the migration steps and setting the newly
introduced `stateRevision` option to 1.


Closes #449213
---
 .../manual/release-notes/rl-2705.section.md   |  2 ++
 nixos/modules/tasks/auto-upgrade.nix          | 19 +++++++++++++++----
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index da0144922374..6821f3bb03d4 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -21,6 +21,8 @@
   - Values other than booleans, ints, strings, paths or packages will be rejected.
   - `null` values now unset the value instead of producing an empty string.
 
+- `system.autoUpgrade`'s `channel`, `flags` and `flake` options will be properly escaped in the upgrade script if `system.stateVersion` is at least 27.05. Users with older `stateVersion`s can opt into the new behavior by following the migration steps and setting the newly introduced `stateRevision` option to 1.
+
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index a60fa6732406..898026c0332f 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -2,6 +2,7 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 let
@@ -203,6 +204,12 @@ in
         '';
       };
 
+      stateRevision = utils.mkStateRevisionOption {
+        descriptionName = "autoUpgrade";
+        migrations = {
+          "27.05" = "Remove shell escaping for options `channel`, `flags` and `flake`";
+        };
+      };
     };
 
   };
@@ -234,7 +241,8 @@ in
       else
         [
           "--refresh"
-          "--flake ${cfg.flake}"
+          "--flake"
+          cfg.flake
         ]
     );
 
@@ -274,10 +282,11 @@ in
           readlink = "${pkgs.coreutils}/bin/readlink";
           shutdown = "${config.systemd.package}/bin/shutdown";
           upgradeFlag = lib.optional (cfg.channel == null && cfg.upgrade) "--upgrade";
+          handleShellArgs = if cfg.stateRevision < 1 then toString else lib.escapeShellArgs;
         in
         if cfg.allowReboot then
           ''
-            ${nixos-rebuild} boot ${toString (cfg.flags ++ upgradeFlag)}
+            ${nixos-rebuild} boot ${handleShellArgs (cfg.flags ++ upgradeFlag)}
             booted="$(${readlink} /run/booted-system/{initrd,kernel,kernel-modules})"
             built="$(${readlink} /nix/var/nix/profiles/system/{initrd,kernel,kernel-modules})"
 
@@ -307,7 +316,7 @@ in
             ''}
 
             if [ "''${booted}" = "''${built}" ]; then
-              ${nixos-rebuild} ${cfg.operation} ${toString cfg.flags}
+              ${nixos-rebuild} ${cfg.operation} ${handleShellArgs cfg.flags}
             ${lib.optionalString (cfg.rebootWindow != null) ''
               elif [ "''${do_reboot}" != true ]; then
                 echo "Outside of configured reboot window, skipping."
@@ -318,7 +327,7 @@ in
           ''
         else
           ''
-            ${nixos-rebuild} ${cfg.operation} ${toString (cfg.flags ++ upgradeFlag)}
+            ${nixos-rebuild} ${cfg.operation} ${handleShellArgs (cfg.flags ++ upgradeFlag)}
           '';
 
       startAt = cfg.dates;
@@ -334,6 +343,8 @@ in
         Persistent = cfg.persistent;
       };
     };
+
+    system.moduleStateRevisions."system.autoUpgrade" = cfg.stateRevision;
   };
 
 }
