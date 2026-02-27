From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/borgbackup: add randomizedDelaySec option
Date: Fri, 27 Feb 2026 17:06:58 +0000
Message-ID: <494875.patch.fae86632b5d9@nixpkgs.nixlore.dev>
In-Reply-To: <494875@nixpkgs.nixlore.dev>
References: <494875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494875/commits/fae86632b5d903436cc705527907f8dcc64f13f4
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a services.borgbackup.jobs.<name>.randomizedDelaySec option to
mitigate the thundering herd problem when abstracting several
repositories and distributing workloads by generating static
services.borgbackup.jobs.<name>.startAt values is undesired.
---
 nixos/modules/services/backup/borgbackup.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 59581daeb721..f0b1072f8c0b 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -194,6 +194,7 @@ let
       timerConfig = {
         Persistent = cfg.persistentTimer;
         OnCalendar = cfg.startAt;
+        RandomizedDelaySec = cfg.randomizedDelaySec;
       };
       # if remote-backup wait for network
       after = lib.optional (cfg.persistentTimer && !isLocalPath cfg.repo) "network-online.target";
@@ -502,6 +503,18 @@ in
               '';
             };
 
+            randomizedDelaySec = lib.mkOption {
+              default = "0";
+              type = lib.types.str;
+              example = "45min";
+              description = ''
+                Add a randomized delay before each backup.
+                The delay will be chosen between zero and this value.
+                This value must be a time span in the format specified by
+                {manpage}`systemd.time(7)`
+              '';
+            };
+
             inhibitsSleep = lib.mkOption {
               default = false;
               type = lib.types.bool;
