From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wireless: remove restart on resume
Date: Mon, 12 Jan 2026 14:19:49 +0000
Message-ID: <479363.patch.e50363ff41b8@nixpkgs.nixlore.dev>
In-Reply-To: <479363@nixpkgs.nixlore.dev>
References: <479363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479363/commits/e50363ff41b83b72b5dd1d0be359d16f63ee510b
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This command was added a very long time ago (e9b2ef9fb7ba) and from
testing it doesn't seem to be necessary anymore: wpa_supplicant can
handle resuming from sleep just fine.

This also fixes a long delay when wpa_supplicant is controlled by
NetworkManager: https://github.com/NixOS/nixpkgs/issues/476906.
---
 nixos/modules/services/networking/wpa_supplicant.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index 7751308312ce..f73622af3458 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -721,12 +721,6 @@ in
       else
         listToAttrs (map (i: nameValuePair "wpa_supplicant-${i}" (mkUnit i)) cfg.interfaces);
 
-    # Restart wpa_supplicant after resuming from sleep
-    powerManagement.resumeCommands = concatStringsSep "\n" (
-      optional (cfg.interfaces == [ ]) "${systemctl} try-restart wpa_supplicant"
-      ++ map (i: "${systemctl} try-restart wpa_supplicant-${i}") cfg.interfaces
-    );
-
     # Restart wpa_supplicant when a wlan device appears or disappears. This is
     # only needed when an interface hasn't been specified by the user.
     services.udev.extraRules = optionalString (cfg.interfaces == [ ]) ''
