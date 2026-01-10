From: =?utf-8?q?Ren=C3=A9_Neumann?= <necoro@necoro.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/borgbackup: Add option `randomizedOffset`
Date: Sat, 10 Jan 2026 14:22:12 +0000
Message-ID: <478737.patch.7ca623901606@nixpkgs.nixlore.dev>
In-Reply-To: <478737@nixpkgs.nixlore.dev>
References: <478737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478737/commits/7ca6239016067f4dcd2e72e8d4f32d12819a5e63
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running multiple borgbackup jobs at the same time is not possible:
Borg locks the state directory and concurrent jobs will be killed and
not run.

With the new option `randomizedOffset`, jobs can be staggered over a
timeframe. This has also the added benefit of stretching the load.
---
 nixos/modules/services/backup/borgbackup.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 2512f4643c68..472bdf650555 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -194,6 +194,7 @@ let
       timerConfig = {
         Persistent = cfg.persistentTimer;
         OnCalendar = cfg.startAt;
+        RandomizedOffsetSec = cfg.randomizedOffset;
       };
       # if remote-backup wait for network
       after = lib.optional (cfg.persistentTimer && !isLocalPath cfg.repo) "network-online.target";
@@ -500,6 +501,20 @@ in
               '';
             };
 
+            randomizedOffset = lib.mkOption {
+              default = "0";
+              type = lib.types.str;
+              example = "2h";
+              description = ''
+                Set the `RandomizedOffsetSec` option for the
+                {manpage}`systemd.timer(5)`
+                which adds a random but static offset to the starting time of
+                the different jobs. This prevents locking issues with borg and resource
+                exhaustion. Must be in the format described in
+                {manpage}`systemd.time(7)`.
+              '';
+            };
+
             inhibitsSleep = lib.mkOption {
               default = false;
               type = lib.types.bool;
