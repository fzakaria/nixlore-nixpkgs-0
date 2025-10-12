From: =?utf-8?q?Ramona_=C5=81uczkiewicz?= <ja@agares.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stage-1: work around bcachefs mount failures
Date: Sun, 12 Oct 2025 19:27:02 +0000
Message-ID: <451444.patch.37cb0e79d70f@nixpkgs.nixlore.dev>
In-Reply-To: <451444@nixpkgs.nixlore.dev>
References: <451444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451444/commits/37cb0e79d70f274c361edbd0af7ed7153b247be4
X-GitHub-Login: ramonacat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the device node in /dev/disk/by-uuid/ might be created
before all of the devices required for bcacehfs are available, leading
to mount failures. If we wait, the devices will appear and the
filesystem will be mountable.
---
 nixos/modules/system/boot/stage-1-init.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index b8dbfb70c0bb..39e9af4f5d5f 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -415,7 +415,7 @@ mountFS() {
     local n=0
     while true; do
         mount "/mnt-root$mountPoint" && break
-        if [ \( "$fsType" != cifs -a "$fsType" != zfs \) -o "$n" -ge 10 ]; then fail; break; fi
+        if [ \( "$fsType" != cifs -a "$fsType" != zfs -a "$fsType" != "bcachefs" \) -o "$n" -ge 10 ]; then fail; break; fi
         echo "retrying..."
         sleep 1
         n=$((n + 1))
