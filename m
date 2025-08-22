From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] nixos/tests/qemu-vm-external-disk-image: Increase bootSize
Date: Fri, 22 Aug 2025 05:45:34 +0000
Message-ID: <435781.patch.65090b23f6ec@nixpkgs.nixlore.dev>
In-Reply-To: <435781@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781/commits/65090b23f6ec329bcc1d54eb970299395ed85ccd
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd initrd is a little larger and it's gone over the threshold.
---
 nixos/tests/qemu-vm-external-disk-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/qemu-vm-external-disk-image.nix b/nixos/tests/qemu-vm-external-disk-image.nix
index b01cabbadb5d..6b6a2ef29a28 100644
--- a/nixos/tests/qemu-vm-external-disk-image.nix
+++ b/nixos/tests/qemu-vm-external-disk-image.nix
@@ -32,7 +32,7 @@ let
         label = rootFslabel;
         partitionTableType = "efi";
         format = "qcow2";
-        bootSize = "32M";
+        bootSize = "128M";
         additionalSpace = "0M";
         copyChannel = false;
       };
