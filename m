From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sd-card: expand-root-partition - rely directly upon the kernel
Date: Thu, 10 Dec 2026 10:18:58 +0000
Message-ID: <600271.patch.1a0962c09de4@nixpkgs.nixlore.dev>
In-Reply-To: <600271@nixpkgs.nixlore.dev>
References: <600271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600271/commits/1a0962c09de4a5c72a2203e9b6d867563fdb90cd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/554294#issuecomment-5467849122

(cherry picked from commit 9da4f549e09860edcb0d6b466b875e09aa1239eb)
---
 nixos/modules/installer/sd-card/sd-image.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
index c7a994e21407..13cf0d9424c8 100644
--- a/nixos/modules/installer/sd-card/sd-image.nix
+++ b/nixos/modules/installer/sd-card/sd-image.nix
@@ -400,7 +400,9 @@ in
         # Figure out device names for the boot device and root filesystem.
         rootPart=$(${lib.getExe' pkgs.util-linux "findmnt"} -n -o SOURCE /)
         bootDevice=$(${lib.getExe' pkgs.util-linux "lsblk"} -npo PKNAME "$rootPart")
-        partNum=$(${lib.getExe' pkgs.util-linux "lsblk"} -npo MAJ:MIN "$rootPart" | ${lib.getExe pkgs.gawk} -F: '{print $2}')
+        # Don't use `lsblk -npo MAJ:MIN` or `lsblk -npo PARTN` since these rely
+        # upon udev database populated. Instead, ask the kernel directly
+        partNum=$(< "/sys/class/block/''${rootPart##*/}/partition")
 
         # Resize the root partition and the filesystem to fit the disk
         echo ",+," | ${lib.getExe' pkgs.util-linux "sfdisk"} -N"$partNum" --no-reread "$bootDevice"
