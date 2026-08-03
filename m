From: "5aaee9" <7685264+5aaee9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/31] nixos/systemd: generate boot random seed with config esp path
Date: Mon, 03 Aug 2026 11:58:24 +0000
Message-ID: <548796.patch.4ffc664cd166@nixpkgs.nixlore.dev>
In-Reply-To: <548796@nixpkgs.nixlore.dev>
References: <548796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548796/commits/4ffc664cd166cfe74c033e54f5513237daa612d2
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/efi.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/efi.nix b/nixos/modules/system/boot/loader/efi.nix
index 2725d3678d52..523afbeed66e 100644
--- a/nixos/modules/system/boot/loader/efi.nix
+++ b/nixos/modules/system/boot/loader/efi.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ config, lib, ... }:
 {
   options.boot.loader.efi = {
 
@@ -14,4 +14,10 @@
       description = "Where the EFI System Partition is mounted.";
     };
   };
+
+  config = {
+    # Applied to all bootloader support random seed initialization
+    systemd.services.systemd-boot-random-seed.environment.SYSTEMD_ESP_PATH =
+      config.boot.loader.efi.efiSysMountPoint;
+  };
 }
