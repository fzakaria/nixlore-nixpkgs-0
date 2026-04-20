From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lvm2: 2.03.38 -> 2.03.39
Date: Mon, 20 Apr 2026 18:38:02 +0000
Message-ID: <511824.patch.af85cdee0a28@nixpkgs.nixlore.dev>
In-Reply-To: <511824@nixpkgs.nixlore.dev>
References: <511824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511824/commits/af85cdee0a2861efb22982acaeacffebdaa11a00
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lvmteam/lvm2/releases/tag/v2_03_39
---
 pkgs/os-specific/linux/lvm2/2_03.nix                | 4 ++--
 pkgs/os-specific/linux/lvm2/fix-blkdeactivate.patch | 4 +---
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/lvm2/2_03.nix b/pkgs/os-specific/linux/lvm2/2_03.nix
index 8a840541a28b..c288d56dcc03 100644
--- a/pkgs/os-specific/linux/lvm2/2_03.nix
+++ b/pkgs/os-specific/linux/lvm2/2_03.nix
@@ -1,4 +1,4 @@
 import ./common.nix {
-  version = "2.03.38";
-  hash = "sha256-Mi1Ev0DeMY5ua1LFaZmq64axbIJnGHrC4BpE1NxSaWA=";
+  version = "2.03.39";
+  hash = "sha256-I7yQZ+KP4NN7PMRB8oZbngIs48Ykur4ikYuN2QwDHug=";
 }
diff --git a/pkgs/os-specific/linux/lvm2/fix-blkdeactivate.patch b/pkgs/os-specific/linux/lvm2/fix-blkdeactivate.patch
index db8cfaeae9e3..3dd68b79000a 100644
--- a/pkgs/os-specific/linux/lvm2/fix-blkdeactivate.patch
+++ b/pkgs/os-specific/linux/lvm2/fix-blkdeactivate.patch
@@ -1,5 +1,3 @@
-diff --git a/scripts/blkdeactivate.sh.in b/scripts/blkdeactivate.sh.in
-index 7c517b87b..e51a33778 100644
 --- a/scripts/blkdeactivate.sh.in
 +++ b/scripts/blkdeactivate.sh.in
 @@ -34,11 +34,11 @@ TOOL=blkdeactivate
@@ -7,7 +5,7 @@ index 7c517b87b..e51a33778 100644
  SYS_BLK_DIR="/sys/block"
  
 -MDADM="/sbin/mdadm"
--MOUNTPOINT="/bin/mountpoint"
+-MOUNTPOINT="/usr/bin/mountpoint"
 -MPATHD="/sbin/multipathd"
 -UMOUNT="/bin/umount"
 -VDO="/bin/vdo"
