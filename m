From: "Ivan Oleynikov" <ivan.oleynikov95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sd-card: mark the firmware partition as bootable, not root
Date: Wed, 07 Jan 2026 15:39:36 +0000
Message-ID: <477779.patch.00850412e84a@nixpkgs.nixlore.dev>
In-Reply-To: <477779@nixpkgs.nixlore.dev>
References: <477779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477779/commits/00850412e84afb131272c7d14d7bdfe0717bbb6e
X-GitHub-Login: gnull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/sd-card/sd-image.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
index b3251f9c6e1d..83bafabce772 100644
--- a/nixos/modules/installer/sd-card/sd-image.nix
+++ b/nixos/modules/installer/sd-card/sd-image.nix
@@ -300,8 +300,8 @@ in
               label: dos
               label-id: ${config.sdImage.firmwarePartitionID}
 
-              start=''${gap}M, size=$firmwareSizeBlocks, type=b
-              start=$((gap + ${toString config.sdImage.firmwareSize}))M, type=83, bootable
+              start=''${gap}M, size=$firmwareSizeBlocks, type=b, bootable
+              start=$((gap + ${toString config.sdImage.firmwareSize}))M, type=83
           EOF
 
           # Copy the rootfs into the SD image
