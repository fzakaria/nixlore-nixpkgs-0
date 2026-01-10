From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hostapd: set ieee80211w to 2 for wpa3-sae
Date: Sat, 10 Jan 2026 03:12:23 +0000
Message-ID: <478616.patch.7ae1e7bb8114@nixpkgs.nixlore.dev>
In-Reply-To: <478616@nixpkgs.nixlore.dev>
References: <478616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478616/commits/7ae1e7bb8114522e5929385532400a5c4e043b35
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation: Allow Windows 10/11 machines to connect on WPA3 APs, as seen in https://github.com/NixOS/nixpkgs/pull/476695.

What is ieee80211w? From the hostapd docs:

> # ieee80211w: Whether management frame protection (MFP) is enabled
> # 0 = disabled (default)
> # 1 = optional
> # 2 = required

Per the [WPA3 spec](https://www.wi-fi.org/system/files/WPA3%20Specification%20v3.4.pdf):

* For WPA3: "The AP's BSS Configuration shall be PMF Required, i.e., AP sets MFPC to 1 and MFPR to 1 in beacons and
probe responses of the BSS"
   * i.e. when [services.hostapd.radios.<name>.networks.<name>.authentication.mode](https://search.nixos.org/options?channel=25.11&show=services.hostapd.radios.%3Cname%3E.networks.%3Cname%3E.authentication.mode&query=hostapd+authentication.mode) == "wpa3-sae" (the default), MFP should be required, i.e. settings.ieee80211w should be "2"
* For WPA3-Transition: "The AP's BSS Configuration shall be PMF Capable, i.e., AP sets MFPC to 1 and MFPR to 0 in beacons and probe responses of the BSS."
    * i.e. when authentication.mode == "wpa3-sae-transition", MFP should be capable, i.e. settings.ieee80211w should be "1"

For WPA2, requiring this breaks many clients (which is presumably why WPA3-Transitional sets MFP to optional), so let's stick with that.

For open wifi, we shouldn't set MFP.
---
 nixos/modules/services/networking/hostapd.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
index c9deeb7753b2..c974e6548ed9 100644
--- a/nixos/modules/services/networking/hostapd.nix
+++ b/nixos/modules/services/networking/hostapd.nix
@@ -1047,7 +1047,6 @@ in
 
                           # IEEE 802.11i (authentication) related configuration
                           # Encrypt management frames to protect against deauthentication and similar attacks
-                          ieee80211w = mkDefault 1;
                           sae_require_mfp = mkDefault 1;
 
                           # Only allow WPA by default and disable insecure WEP
@@ -1079,18 +1078,23 @@ in
                           # Prevent downgrade attacks by indicating to clients that they should
                           # disable any transition modes from now on.
                           transition_disable = "0x01";
+                          # Per WPA3 spec, MFP is required.
+                          ieee80211w = 2;
                         }
                         // optionalAttrs (bssCfg.authentication.mode == "wpa3-sae-transition") {
                           wpa = 2;
                           wpa_key_mgmt = "WPA-PSK-SHA256 SAE";
+                          ieee80211w = 1;
                         }
                         // optionalAttrs (bssCfg.authentication.mode == "wpa2-sha1") {
                           wpa = 2;
                           wpa_key_mgmt = "WPA-PSK";
+                          ieee80211w = 1;
                         }
                         // optionalAttrs (bssCfg.authentication.mode == "wpa2-sha256") {
                           wpa = 2;
                           wpa_key_mgmt = "WPA-PSK-SHA256";
+                          ieee80211w = 1;
                         }
                         // optionalAttrs (bssCfg.authentication.mode != "none") {
                           wpa_pairwise = pairwiseCiphers;
