From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hostapd: set ieee80211w to 2 for wpa3-sae
Date: Mon, 12 Jan 2026 03:13:50 +0000
Message-ID: <478616.rc2680746301@nixpkgs.nixlore.dev>
In-Reply-To: <478616.rc2678561718@nixpkgs.nixlore.dev>
References: <478616@nixpkgs.nixlore.dev> <478616.rc2678561718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478616#discussion_r2680746301
X-GitHub-Login: tomfitzhenry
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

I left this to allow a user to opt into setting `2` in case they wanted to raise security but not switch to full WPA3, whereas for WPA3 it doesn't make sense to want to opt-into `1`, since ~everything will break.

More broadly, I'm not sure how much hand-holding the hostapd module should do. I'm a fan of lightweight RFC42 modules, but I think hostapd is too complex to justify a hands-off approach, so I had figured keeping things flexible where that was plausibly valid.

For ieee80211w, I opted for mkDefault rather than a new option, to avoid some of the issues resulting from too many options (as listed in https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-2-balancing-module-option-count ).

I will remove `lib.mkDefault`, since it overriding it would be spec-noncompliant, and "spec compliant" feels like a decent abstraction that `services.hostapd` can aim for.
