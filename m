From: "rszyma" <rszyma.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qemu-vm: restore symlink resolution in sharedDirectories
Date: Thu, 17 Sep 2026 23:40:57 +0000
Message-ID: <564379.patch.08e23790f9f2@nixpkgs.nixlore.dev>
In-Reply-To: <564379@nixpkgs.nixlore.dev>
References: <564379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564379/commits/08e23790f9f2c6ed829fefb8a1f2f7ae0afde7c6
X-GitHub-Login: rszyma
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
