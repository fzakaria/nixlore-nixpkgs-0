From: "FabianRig" <88741530+FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/proxmox-image: write the vma archive through a pipe
Date: Mon, 02 Nov 2026 15:08:33 +0000
Message-ID: <582272.patch.20613dec70bc@nixpkgs.nixlore.dev>
In-Reply-To: <582272@nixpkgs.nixlore.dev>
References: <582272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582272/commits/20613dec70bc5c932fddef88308de5def7e635fc
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vma opens regular output files with O_DIRECT (unless the directory is on
tmpfs) and writes with 512-byte alignment. On block devices with
4096-byte logical sectors, e.g. LUKS2 with --sector-size 4096, this fails:

  vma_queue_write: write error - Invalid argument

Let vma write to its "exec:" target instead, which popen()s zstd. A pipe
is never opened with O_DIRECT, and the separate compression step and the
uncompressed intermediate .vma file go away.

vma only checks whether pclose() itself fails, not the exit status of
the command, so test the archive with zstd -t afterwards.

Assisted-by: Claude Code:claude-opus-5-5
---
 nixos/modules/virtualisation/proxmox-image.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
index 22113785c297..d35554f48c04 100644
--- a/nixos/modules/virtualisation/proxmox-image.nix
+++ b/nixos/modules/virtualisation/proxmox-image.nix
@@ -277,12 +277,16 @@ with lib;
               });
         in
         ''
-          ${vma}/bin/vma create "${config.image.baseName}.vma" \
+          # Write through a pipe: vma opens regular files with O_DIRECT and 512-byte
+          # aligned writes, which fails with EINVAL on 4K-sector block devices
+          # (e.g. LUKS2 with sector size 4096). The exec: target is a pipe, so no O_DIRECT.
+          ${vma}/bin/vma create "exec:${pkgs.zstd}/bin/zstd -q -o ${config.image.fileName}" \
             -c ${
               cfgFile "qemu-server.conf" (cfg.qemuConf // cfg.qemuExtraConf)
             }/qemu-server.conf drive-virtio0=$diskImage
           rm $diskImage
-          ${pkgs.zstd}/bin/zstd "${config.image.baseName}.vma"
+          # vma ignores the exit status of the exec: command, so check the archive
+          ${pkgs.zstd}/bin/zstd -q -t "${config.image.fileName}"
           mv "${config.image.fileName}" $out/
 
           mkdir -p $out/nix-support
