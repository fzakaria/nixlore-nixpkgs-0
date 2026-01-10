From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hostapd: set ieee80211w to 2 for wpa3-sae
Date: Sat, 10 Jan 2026 11:05:52 +0000
Message-ID: <478616.rc2678561718@nixpkgs.nixlore.dev>
In-Reply-To: <478616.patch.7ae1e7bb8114@nixpkgs.nixlore.dev>
References: <478616@nixpkgs.nixlore.dev> <478616.patch.7ae1e7bb8114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478616#discussion_r2678561718
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1079,18 +1074,27 @@ in
> [...]
> +                          # Per WPA3 spec, MFP is required.
> +                          ieee80211w = 2;
>                          }
>                          // optionalAttrs (bssCfg.authentication.mode == "wpa3-sae-transition") {
>                            wpa = 2;
>                            wpa_key_mgmt = "WPA-PSK-SHA256 SAE";
> +
> +                          ieee80211w = mkDefault 1;

> "The AP's BSS Configuration shall be PMF Capable, i.e., AP sets MFPC to 1 and MFPR to 0 in beacons and probe responses of the BSS."

If I interpret this quote from the spec correctly, it sounds like we should probably drop the `mkDefault` here. What do you think?
