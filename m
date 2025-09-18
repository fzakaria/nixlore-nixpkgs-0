From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tuxedo-drivers: use udev rules from tuxedo-drivers package
Date: Thu, 18 Sep 2025 18:44:29 +0000
Message-ID: <444087.patch.e1c11f9d3d63@nixpkgs.nixlore.dev>
In-Reply-To: <444087@nixpkgs.nixlore.dev>
References: <444087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444087/commits/e1c11f9d3d63c3a18c7f3feb2c34c4b5243e1169
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/tuxedo-drivers.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/hardware/tuxedo-drivers.nix b/nixos/modules/hardware/tuxedo-drivers.nix
index aa951782dbc0..154eb09fc895 100644
--- a/nixos/modules/hardware/tuxedo-drivers.nix
+++ b/nixos/modules/hardware/tuxedo-drivers.nix
@@ -31,5 +31,6 @@ in
   config = lib.mkIf cfg.enable {
     boot.kernelModules = [ "tuxedo_keyboard" ];
     boot.extraModulePackages = [ tuxedo-drivers ];
+    services.udev.packages = [ tuxedo-drivers ];
   };
 }
