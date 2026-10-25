From: =?utf-8?q?Aaron_W=C3=BCrth?= <aaron.wuerth@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/autoUpgrade: escape arguments passed to `nixos-upgrade` and introduce `stateRevision` option
Date: Sun, 25 Oct 2026 20:15:02 +0000
Message-ID: <578965.patch.c3bf1932b833@nixpkgs.nixlore.dev>
In-Reply-To: <578965@nixpkgs.nixlore.dev>
References: <578965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578965/commits/c3bf1932b833227491d340dd15f3f8934bfda86c
X-GitHub-Login: aaronwuerth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025201502.WlJJtVP35HJfXVDCHgzICsQoDaO57l5m2fz3OrCzCNY@z>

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
index 9c2436bae5df..f1a5adf64329 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -26,6 +26,8 @@
 
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
+- `system.autoUpgrade`'s `channel`, `flags` and `flake` options will be properly escaped in the upgrade script if `system.stateVersion` is at least 27.05. Users with older `stateVersion`s can opt into the new behavior by following the migration steps and setting the newly introduced `stateRevision` option to 1.
+
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
   Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
   Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.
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
