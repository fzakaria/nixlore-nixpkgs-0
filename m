From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hostapd: windows 10/11 compatibility
Date: Sat, 03 Jan 2026 20:38:00 +0000
Message-ID: <476695.patch.dab23380a705@nixpkgs.nixlore.dev>
In-Reply-To: <476695@nixpkgs.nixlore.dev>
References: <476695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476695/commits/dab23380a7059536ef35388d223109607e680ec3
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Windows gives the helpful error message "Can't connect to network"
  unless `MFP-required` is set in the AP beacons. Setting `ieee80211w = 2`
  fixes that.

  MFP is Management Frame Protection, which helps mitigate KRACK-like
  attacks.
---
 nixos/modules/services/networking/hostapd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
index ef0094cf1aa7..70f92223220f 100644
--- a/nixos/modules/services/networking/hostapd.nix
+++ b/nixos/modules/services/networking/hostapd.nix
@@ -1047,7 +1047,7 @@ in
 
                           # IEEE 802.11i (authentication) related configuration
                           # Encrypt management frames to protect against deauthentication and similar attacks
-                          ieee80211w = mkDefault 1;
+                          ieee80211w = mkDefault 2;
                           sae_require_mfp = mkDefault 1;
 
                           # Only allow WPA by default and disable insecure WEP
