From: "goncalossantos" <goncalossantos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/proxmox: exclude diskSize from QEMU config
Date: Tue, 28 Jul 2026 11:18:48 +0000
Message-ID: <546632.patch.ec57e8215b85@nixpkgs.nixlore.dev>
In-Reply-To: <546632@nixpkgs.nixlore.dev>
References: <546632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546632/commits/ec57e8215b85f86aebf81a33b8d0d14acec1a89a
X-GitHub-Login: goncalossantos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The renamed diskSize alias was evaluated while serializing qemuConf, which emitted a deprecation warning even when users did not set the old option. Exclude the image-builder option from qemu-server.conf while preserving the renamed option mapping.

Assisted-by: OpenCode (OpenAI GPT-5.6 Sol)
---
 nixos/modules/virtualisation/proxmox-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
index 22113785c297..048d64d4e978 100644
--- a/nixos/modules/virtualisation/proxmox-image.nix
+++ b/nixos/modules/virtualisation/proxmox-image.nix
@@ -279,7 +279,7 @@ with lib;
         ''
           ${vma}/bin/vma create "${config.image.baseName}.vma" \
             -c ${
-              cfgFile "qemu-server.conf" (cfg.qemuConf // cfg.qemuExtraConf)
+              cfgFile "qemu-server.conf" (removeAttrs cfg.qemuConf [ "diskSize" ] // cfg.qemuExtraConf)
             }/qemu-server.conf drive-virtio0=$diskImage
           rm $diskImage
           ${pkgs.zstd}/bin/zstd "${config.image.baseName}.vma"
