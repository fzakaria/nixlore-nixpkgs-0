From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: fix $mcu.serial guard when $mcu.enableKlipperFlash
Date: Mon, 01 Sep 2025 14:42:44 +0000
Message-ID: <439218.patch.01698a9baaad@nixpkgs.nixlore.dev>
In-Reply-To: <439218@nixpkgs.nixlore.dev>
References: <439218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439218/commits/01698a9baaad99a010ffe2e53762f480f39ff1ae
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch allows to set $mcu.canbus_uuid by setting
$mcu.enableKlipperFlash to false.
---
 nixos/modules/services/misc/klipper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index 223bc8125915..78bd208ca1b6 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -217,7 +217,7 @@ in
       }
     ]
     ++ lib.mapAttrsToList (mcu: firmware: {
-      assertion = firmware.enable -> firmware.serial != null;
+      assertion = firmware.enableKlipperFlash -> firmware.serial != null;
       message = ''
         Unable to determine the serial connection for services.klipper.firmwares."${mcu}". Please set one of the following:
 
