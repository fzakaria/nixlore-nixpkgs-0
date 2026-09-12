From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qemu-vm: fix device model lookup for armv7
Date: Sat, 12 Sep 2026 07:16:33 +0000
Message-ID: <562501.patch.de1e2e36076e@nixpkgs.nixlore.dev>
In-Reply-To: <562501@nixpkgs.nixlore.dev>
References: <562501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562501/commits/de1e2e36076efec21ce7fecf9854636707dd38fa
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`armv7-linux` should be `armv7l-linux`, which is a valid nix system double.
---
 nixos/modules/virtualisation/qemu-vm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 5681165a4e15..3a794ce2994d 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1007,7 +1007,7 @@ in
             "i686-linux" = "tpm-tis";
             "x86_64-linux" = "tpm-tis";
             "ppc64-linux" = "tpm-spapr";
-            "armv7-linux" = "tpm-tis-device";
+            "armv7l-linux" = "tpm-tis-device";
             "aarch64-linux" = "tpm-tis-device";
           }
           .${pkgs.stdenv.hostPlatform.system} or (throw "Unsupported system for TPM2 emulation in QEMU")
