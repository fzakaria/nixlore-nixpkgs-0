From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/zfs: remove udev settle hack
Date: Sat, 28 Mar 2026 22:05:54 +0000
Message-ID: <504510.patch.35c3b96ba868@nixpkgs.nixlore.dev>
In-Reply-To: <504510@nixpkgs.nixlore.dev>
References: <504510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504510/commits/35c3b96ba86853397b4b5b17b317cc7f85042774
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may not be actually needed, at least anymore.
All nixosTests.zfs are passing.
---
 nixos/modules/tasks/filesystems/zfs.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 48f85a913779..9ee7a5ff86dc 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -181,11 +181,6 @@ let
       serviceConfig = {
         Type = "oneshot";
         RemainAfterExit = true;
-        # We wait for the udev events queue to empty in the *hope* that the
-        # devices needed by the pool become available. This is terribly broken
-        # and essentially no better than a random sleep(), but we can't do any
-        # better, see upstream issue https://github.com/openzfs/zfs/issues/10891
-        ExecStartPre = "${lib.getExe' pkgs.systemd "udevadm"} settle --timeout=180";
       };
       environment.ZFS_FORCE = lib.optionalString force "-f";
       script =
