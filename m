From: "Tert0" <tert0byte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/restic-rest-server: fix setting time in tests
Date: Thu, 06 Nov 2025 20:30:12 +0000
Message-ID: <459253.patch.be4d9c273257@nixpkgs.nixlore.dev>
In-Reply-To: <459253@nixpkgs.nixlore.dev>
References: <459253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459253/commits/be4d9c27325718e0d9530f12f7ea6eb86baa65e8
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `date -s` instead of `timedatectl set-time` because it fails with
`Failed to set time: Requested to set the clock to time before build time, refusing.`
---
 nixos/tests/restic-rest-server.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/restic-rest-server.nix b/nixos/tests/restic-rest-server.nix
index 9e6753d91b2a..c224515b586e 100644
--- a/nixos/tests/restic-rest-server.nix
+++ b/nixos/tests/restic-rest-server.nix
@@ -86,7 +86,7 @@ in
         "touch /opt/excluded_file_1 /opt/excluded_file_2",
 
         # test that remotebackup runs custom commands and produces a snapshot
-        "timedatectl set-time '2016-12-13 13:45'",
+        "date -s '2016-12-13 13:45'",
         "systemctl start restic-backups-remotebackup.service",
         "rm /root/backupCleanupCommand",
         'restic-remotebackup snapshots --json | ${pkgs.jq}/bin/jq "length | . == 1"',
@@ -97,23 +97,23 @@ in
         "diff -ru ${testDir} /tmp/restore-1/opt",
 
         # test that we can create four snapshots in remotebackup and rclonebackup
-        "timedatectl set-time '2017-12-13 13:45'",
+        "date -s '2017-12-13 13:45'",
         "systemctl start restic-backups-remotebackup.service",
         "rm /root/backupCleanupCommand",
 
-        "timedatectl set-time '2018-12-13 13:45'",
+        "date -s '2018-12-13 13:45'",
         "systemctl start restic-backups-remotebackup.service",
         "rm /root/backupCleanupCommand",
 
-        "timedatectl set-time '2018-12-14 13:45'",
+        "date -s '2018-12-14 13:45'",
         "systemctl start restic-backups-remotebackup.service",
         "rm /root/backupCleanupCommand",
 
-        "timedatectl set-time '2018-12-15 13:45'",
+        "date -s '2018-12-15 13:45'",
         "systemctl start restic-backups-remotebackup.service",
         "rm /root/backupCleanupCommand",
 
-        "timedatectl set-time '2018-12-16 13:45'",
+        "date -s '2018-12-16 13:45'",
         "systemctl start restic-backups-remotebackup.service",
         "rm /root/backupCleanupCommand",
 
