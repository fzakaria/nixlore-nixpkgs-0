From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hostapd: set ieee80211w to 2 for wpa3-sae
Date: Sun, 12 Apr 2026 01:41:39 +0000
Message-ID: <478616.c4230529284@nixpkgs.nixlore.dev>
In-Reply-To: <478616@nixpkgs.nixlore.dev>
References: <478616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478616#issuecomment-4230529284
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is it intended that `sae_require_mfp` is 0 in all of these configurations? I don't think I have the full picture of what the spec says here, but it sounds like something that should be enabled for `wpa3-sae-transition` to force mfp for SAE capable devices.
> 
> Prior to [9e7c877](https://github.com/NixOS/nixpkgs/commit/9e7c877de75835018551bbd3029ac4d83f3e31cc), sae_require_mfp wasn't set at all.
> 
> My interpretation of the docs for sae_require_mfp suggests it's for the limited usecase of when an AP admin is confident that non-SAE stations support MFP.
> 
> ```
> # Require MFP for all associations using SAE
> # This parameter can be used to enforce negotiation of MFP for all associations
> # that negotiate use of SAE. This is used in cases where SAE-capable devices are
> # known to be MFP-capable and the BSS is configured with optional MFP
> # (ieee80211w=1) for legacy support. The non-SAE stations can connect without
> # MFP while SAE stations are required to negotiate MFP if sae_require_mfp=1.
> #sae_require_mfp=0
> ```
> 
> https://git.w1.fi/cgit/hostap/tree/hostapd/hostapd.conf#n2184
> 
> My wifi-fu is weak, so my interpretation of all this could be mistaken.
> 
> I will try to get more confidence of this.

I think the hostapd docs are clear here. We shouldn't get see at a distro level. MFP can only be safely required for WPA3-SAE, which this PR does by enabling `ieee80211w = 2`.
