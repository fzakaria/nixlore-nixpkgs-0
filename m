From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] virtualisation/qemu-vm: add support for nix storePaths to virtualisation.diskImage
Date: Wed, 10 Sep 2025 18:35:37 +0000
Message-ID: <441851.patch.d9e41ba7494e@nixpkgs.nixlore.dev>
In-Reply-To: <441851@nixpkgs.nixlore.dev>
References: <441851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441851/commits/d9e41ba7494e6805a3b935db5705ce637aa247e5
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 0832ca937d32..7e6fa8fe4c14 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -136,6 +136,18 @@ let
 
     NIX_DISK_IMAGE=$(readlink -f "''${NIX_DISK_IMAGE:-${toString config.virtualisation.diskImage}}") || test -z "$NIX_DISK_IMAGE"
 
+    # If the disk image is in the Nix store (read-only), create a writable qcow2 copy in $TMPDIR
+    if [[ "$NIX_DISK_IMAGE" == ${builtins.storeDir}/* ]]; then
+        # Create a directory for storing temporary data of the running VM if not already created
+        if [ -z "$TMPDIR" ] || [ -z "$USE_TMPDIR" ]; then
+            TMPDIR=$(mktemp -d nix-vm.XXXXXXXXXX --tmpdir)
+        fi
+        TMP_DISK_IMAGE="$TMPDIR/root-disk.qcow2"
+        echo "Detected Nix store disk image, creating writable qcow2 copy at $TMP_DISK_IMAGE"
+        ${qemu}/bin/qemu-img create -f qcow2 -b "$NIX_DISK_IMAGE" -F raw "$TMP_DISK_IMAGE"
+        NIX_DISK_IMAGE="$TMP_DISK_IMAGE"
+    fi
+
     if test -n "$NIX_DISK_IMAGE" && ! test -e "$NIX_DISK_IMAGE"; then
         echo "Disk image do not exist, creating the virtualisation disk image..."
 
