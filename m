From: "Michael Buckley" <michaelcbuckley@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] nixos/udev: corrected assertion message
Date: Mon, 05 Jan 2026 21:00:09 +0000
Message-ID: <477278.patch.a931314f94bc@nixpkgs.nixlore.dev>
In-Reply-To: <477278@nixpkgs.nixlore.dev>
References: <477278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477278/commits/a931314f94bc1dc1e22719d702a4c082fac90ea6
X-GitHub-Login: c3lphie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The assertion message had the incorrect version versus what the logic
was assessing for, it was been corrected.

(cherry picked from commit 70a6602812ebb89cac35fd801a16902a265cc19b)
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
