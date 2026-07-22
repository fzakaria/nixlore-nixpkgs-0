From: "Josh Hoffer" <jhoffer@sansorgan.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd-boot: use correct flag for EFI variables
Date: Wed, 22 Jul 2026 16:51:43 +0000
Message-ID: <544611.patch.8f9c7e519ec3@nixpkgs.nixlore.dev>
In-Reply-To: <544611@nixpkgs.nixlore.dev>
References: <544611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544611/commits/8f9c7e519ec3fdc70f8a91645f2c2bd08299b3c9
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd 258 changed this flag to a form that takes a boolean.
This can be used to force EFI variable enrollment inside
chroot and container environments.
---
 .../system/boot/loader/systemd-boot/systemd-boot-builder.py     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 3e917a7cf48f..6ee42b7957d7 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -496,7 +496,7 @@ def install_bootloader(args: argparse.Namespace) -> None:
         bootctl_flags.append(f"--boot-path={BOOT_MOUNT_POINT}")
 
     if not CAN_TOUCH_EFI_VARIABLES:
-        bootctl_flags.append("--no-variables")
+        bootctl_flags.append("--variables=no")
 
     if GRACEFUL:
         bootctl_flags.append("--graceful")
