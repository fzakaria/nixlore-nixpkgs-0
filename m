From: "rszyma" <rszyma.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/35] nixos/qemu-vm: restore symlink resolution in sharedDirectories
Date: Fri, 25 Sep 2026 21:22:28 +0000
Message-ID: <566964.patch.08e23790f9f2@nixpkgs.nixlore.dev>
In-Reply-To: <566964@nixpkgs.nixlore.dev>
References: <566964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566964/commits/08e23790f9f2c6ed829fefb8a1f2f7ae0afde7c6
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

9p did resolve directory symlinks passed via
sharedDirectories.<item>.source, and new implementation doesn't.
Under the new virtiofs implementation, mounting symlinks manifests
failures only when trying to access the mount in the VM, with an error:
$ ls /mnt/my_shared_dir
ls: /mnt/my_shared_dir: Input/output error
---
 nixos/modules/virtualisation/qemu-vm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 3afe34f0a2a7..19d70a1d1447 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -333,7 +333,7 @@ let
         lib.mapAttrsToList (tag: share: ''
           ${lib.getExe hostPkgs.virtiofsd} \
             --socket-path="$NIX_VIRTIOFS_DIR"/"${tag}" \
-            --shared-dir="${share.source}" \
+            --shared-dir="$(readlink -f "${share.source}")" \
             ${if share.writable then "--writeback" else "--readonly"} \
             --sandbox=none \
             --seccomp=none \
