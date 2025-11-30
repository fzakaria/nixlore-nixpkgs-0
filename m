From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ddccontrol: add ddcci-driver kernel package
Date: Sun, 30 Nov 2025 09:17:52 +0000
Message-ID: <466511.patch.1e7a70f7bc50@nixpkgs.nixlore.dev>
In-Reply-To: <466511@nixpkgs.nixlore.dev>
References: <466511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466511/commits/1e7a70f7bc5067e99670c99ad0c4861725f6c331
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/ddccontrol.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/hardware/ddccontrol.nix b/nixos/modules/services/hardware/ddccontrol.nix
index 51761ea4e0ae..36070bb92477 100644
--- a/nixos/modules/services/hardware/ddccontrol.nix
+++ b/nixos/modules/services/hardware/ddccontrol.nix
@@ -38,6 +38,9 @@ in
     boot.kernelModules = [
       "ddcci_backlight"
     ];
+    boot.extraModulePackages = [
+      config.boot.kernelPackages.ddcci-driver
+    ];
     # Load the i2c-dev module
     hardware.i2c = {
       enable = true;
