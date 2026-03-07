From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixosTests.systemd-initrd-luks-unl0kr: unbreak on aarch64
Date: Sat, 07 Mar 2026 16:29:36 +0000
Message-ID: <497616.patch.a966386bfb37@nixpkgs.nixlore.dev>
In-Reply-To: <497616@nixpkgs.nixlore.dev>
References: <497616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497616/commits/a966386bfb37a39245b1e4f8f83310fa3b4a042b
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
