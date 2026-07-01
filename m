From: "Paul Grandperrin" <paul.grandperrin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: fix systemd-boot assertion issue introducted in #535309
Date: Wed, 01 Jul 2026 17:15:52 +0000
Message-ID: <537505.patch.38351ad2746a@nixpkgs.nixlore.dev>
In-Reply-To: <537505@nixpkgs.nixlore.dev>
References: <537505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537505/commits/38351ad2746adfd1db38f10ac1854c010828b9d1
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 28ba374272f3..6dc5dfe4c15d 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -531,7 +531,7 @@ in
         message = "The XBOOTLDR mount point '${toString cfg.xbootldrMountPoint}' cannot be the same as the ESP mount point '${toString efi.efiSysMountPoint}'";
       }
       {
-        assertion = (config.boot.kernelPackages.kernel.features or { efiBootStub = true; }) ? efiBootStub;
+        assertion = config.boot.kernelPackages.kernel.features.efiBootStub or true;
         message = "This kernel does not support the EFI boot stub";
       }
       {
