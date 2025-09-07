From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.hostapd: add assertions and warnings to detect conflict with `networking.wireless.iwd` or `networking.wireless`
Date: Sun, 07 Sep 2025 13:30:04 +0000
Message-ID: <440932.patch.e3a82366de1d@nixpkgs.nixlore.dev>
In-Reply-To: <440932@nixpkgs.nixlore.dev>
References: <440932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440932/commits/e3a82366de1dd54af698726119b2cc1beb49bf85
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michele Guerini Rocco <rnhmjoj@users.noreply.github.com>
---
 nixos/modules/services/networking/hostapd.nix | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
index c7c9c60b68f9..5fa3cadb9a7e 100644
--- a/nixos/modules/services/networking/hostapd.nix
+++ b/nixos/modules/services/networking/hostapd.nix
@@ -1325,11 +1325,35 @@ in
     ];
 
   config = mkIf cfg.enable {
+    warnings =
+      let
+        wirelessEnabled = config.networking.wireless.enable;
+        wirelessInterfaces = config.networking.wireless.interfaces;
+        hostapdInterfaces = lib.attrNames cfg.radios;
+        hasInterfaceConflict = lib.intersectLists hostapdInterfaces wirelessInterfaces != [ ];
+        # we check if wirelessInterfaces is empty as that means all interfaces implicit
+        shouldWarn = wirelessEnabled && (wirelessInterfaces == [ ] || hasInterfaceConflict);
+      in
+      if shouldWarn then
+        [
+          ''
+            Some wireless interface is configured for both for client and access point mode:
+            this is not allowed. Either specify `networking.wireless.interfaces` and exclude
+            those from `services.hostapd.radios` or make sure to not run the `wpa_supplicant`
+            and `hostapd` services simultaneously.
+          ''
+        ]
+      else
+        [ ];
     assertions = [
       {
         assertion = cfg.radios != { };
         message = "At least one radio must be configured with hostapd!";
       }
+      {
+        assertion = !config.networking.wireless.iwd.enable;
+        message = "hostapd and iwd conflict, use `networking.wireless.enable` in combination with `networking.wireless.interfaces`";
+      }
     ]
     # Radio warnings
     ++ (concatLists (
