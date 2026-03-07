From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixosTests.systemd-initrd-luks-unl0kr: unbreak on aarch64
Date: Sat, 07 Mar 2026 04:52:12 +0000
Message-ID: <497449.patch.39fa8d94afb2@nixpkgs.nixlore.dev>
In-Reply-To: <497449@nixpkgs.nixlore.dev>
References: <497449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497449/commits/39fa8d94afb2a2c4726a1fe11954f0d6dcd75703
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd-initrd-luks-unl0kr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/systemd-initrd-luks-unl0kr.nix b/nixos/tests/systemd-initrd-luks-unl0kr.nix
index f9dbce1ccdd8..99c39b3f8677 100644
--- a/nixos/tests/systemd-initrd-luks-unl0kr.nix
+++ b/nixos/tests/systemd-initrd-luks-unl0kr.nix
@@ -31,7 +31,7 @@ in
         mountHostNixStore = true;
         useEFIBoot = true;
         qemu.options = [
-          "-vga virtio"
+          "-vga none -device virtio-gpu-pci"
         ];
       };
       boot.loader.systemd-boot.enable = true;
