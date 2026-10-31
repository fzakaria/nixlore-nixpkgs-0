From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sd-image: fix strict shell checking for `expand-root-partition` service Signed-off-by: NotAShelf <raf@notashelf.dev> Change-Id: Ie62a2fc5c295017e1e78a0ffd2e9cccd6a6a6964
Date: Sat, 31 Oct 2026 10:10:10 +0000
Message-ID: <581325.patch.3278e5ab8e39@nixpkgs.nixlore.dev>
In-Reply-To: <581325@nixpkgs.nixlore.dev>
References: <581325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581325/commits/3278e5ab8e391cf1b5fc1d62805f2798b4431bb8
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/sd-card/sd-image.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
index 527a23dbe1e4..c7a994e21407 100644
--- a/nixos/modules/installer/sd-card/sd-image.nix
+++ b/nixos/modules/installer/sd-card/sd-image.nix
@@ -399,13 +399,13 @@ in
       script = ''
         # Figure out device names for the boot device and root filesystem.
         rootPart=$(${lib.getExe' pkgs.util-linux "findmnt"} -n -o SOURCE /)
-        bootDevice=$(${lib.getExe' pkgs.util-linux "lsblk"} -npo PKNAME $rootPart)
-        partNum=$(${lib.getExe' pkgs.util-linux "lsblk"} -npo MAJ:MIN $rootPart | ${lib.getExe pkgs.gawk} -F: '{print $2}')
+        bootDevice=$(${lib.getExe' pkgs.util-linux "lsblk"} -npo PKNAME "$rootPart")
+        partNum=$(${lib.getExe' pkgs.util-linux "lsblk"} -npo MAJ:MIN "$rootPart" | ${lib.getExe pkgs.gawk} -F: '{print $2}')
 
         # Resize the root partition and the filesystem to fit the disk
-        echo ",+," | ${lib.getExe' pkgs.util-linux "sfdisk"} -N$partNum --no-reread $bootDevice
+        echo ",+," | ${lib.getExe' pkgs.util-linux "sfdisk"} -N"$partNum" --no-reread "$bootDevice"
         ${lib.getExe' pkgs.parted "partprobe"}
-        ${lib.getExe' pkgs.e2fsprogs "resize2fs"} $rootPart
+        ${lib.getExe' pkgs.e2fsprogs "resize2fs"} "$rootPart"
       '';
     };
 
