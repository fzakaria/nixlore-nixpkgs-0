From: "Michael Buckley" <michaelcbuckley@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/udev: corrected assertion message
Date: Mon, 29 Dec 2025 03:14:05 +0000
Message-ID: <474948.patch.70a6602812eb@nixpkgs.nixlore.dev>
In-Reply-To: <474948@nixpkgs.nixlore.dev>
References: <474948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474948/commits/70a6602812ebb89cac35fd801a16902a265cc19b
X-GitHub-Login: Michael-C-Buckley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The assertion message had the incorrect version versus what the logic
was assessing for, it was been corrected.
---
 nixos/modules/services/hardware/udev.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 2a76e1a8b26f..6e779df94e77 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -410,7 +410,7 @@ in
           config.hardware.firmwareCompression == "zstd" -> config.boot.kernelPackages.kernelAtLeast "5.19";
         message = ''
           The firmware compression method is set to zstd, but the kernel version is too old.
-          The kernel version must be at least 5.3 to use zstd compression.
+          The kernel version must be at least 5.19 to use zstd compression.
         '';
       }
       {
