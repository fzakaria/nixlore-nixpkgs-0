From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xpadneo: enable bluetooth
Date: Mon, 26 Jan 2026 01:29:29 +0000
Message-ID: <483838.patch.9eae7a640c17@nixpkgs.nixlore.dev>
In-Reply-To: <483838@nixpkgs.nixlore.dev>
References: <483838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483838/commits/9eae7a640c17124848c41e4bd54dfcc968fc2cf0
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xpadneo requires a bluetooth implementation: https://github.com/atar-axis/xpadneo?tab=readme-ov-file#prerequisites
---
 nixos/modules/hardware/xpadneo.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/hardware/xpadneo.nix b/nixos/modules/hardware/xpadneo.nix
index 796aa9fc8d4a..f1ac6fd13919 100644
--- a/nixos/modules/hardware/xpadneo.nix
+++ b/nixos/modules/hardware/xpadneo.nix
@@ -11,14 +11,12 @@ in
     boot = {
       # Must disable Enhanced Retransmission Mode to support bluetooth pairing
       # https://wiki.archlinux.org/index.php/Gamepad#Connect_Xbox_Wireless_Controller_with_Bluetooth
-      extraModprobeConfig = lib.mkIf (
-        config.hardware.bluetooth.enable
-        && (lib.versionOlder config.boot.kernelPackages.kernel.version "5.12")
-      ) "options bluetooth disable_ertm=1";
-
+      extraModprobeConfig = lib.mkIf (lib.versionOlder config.boot.kernelPackages.kernel.version "5.12") "options bluetooth disable_ertm=1";
       extraModulePackages = with config.boot.kernelPackages; [ xpadneo ];
       kernelModules = [ "hid_xpadneo" ];
     };
+
+    hardware.bluetooth.enable = true;
   };
 
   meta = {
