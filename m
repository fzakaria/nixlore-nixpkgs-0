From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/budgie: Add bluejay
Date: Sun, 08 Mar 2026 06:05:33 +0000
Message-ID: <497820.patch.f27ef67ba57f@nixpkgs.nixlore.dev>
In-Reply-To: <497820@nixpkgs.nixlore.dev>
References: <497820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497820/commits/f27ef67ba57f8b83ec3491838ac0e31c508d7923
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://buddiesofbudgie.org/blog/budgie-10-10-released#budgie-control-center
---
 nixos/modules/services/desktop-managers/budgie.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktop-managers/budgie.nix b/nixos/modules/services/desktop-managers/budgie.nix
index 4816b1312b74..5f7abf82e7b0 100644
--- a/nixos/modules/services/desktop-managers/budgie.nix
+++ b/nixos/modules/services/desktop-managers/budgie.nix
@@ -185,6 +185,7 @@ in
       ]
       ++ lib.optional config.networking.networkmanager.enable pkgs.networkmanagerapplet
       ++ (utils.removePackagesByName [
+        bluejay
         nemo
         eom
         pluma
@@ -248,7 +249,7 @@ in
     programs.nm-applet.enable = config.networking.networkmanager.enable; # Budgie has no Network applet.
     programs.nm-applet.indicator = true; # Budgie uses AppIndicators.
 
-    hardware.bluetooth.enable = mkDefault true; # for Budgie's Status Indicator and BCC's Bluetooth panel.
+    hardware.bluetooth.enable = mkDefault true; # for Budgie's Status Indicator and Bluejay.
 
     xdg.portal.enable = mkDefault true; # for BCC's Applications panel.
     xdg.portal.extraPortals = with pkgs; [
