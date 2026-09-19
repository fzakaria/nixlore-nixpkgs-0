From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add support for setting wireless regdom
Date: Sat, 19 Sep 2026 16:36:01 +0000
Message-ID: <528908.c5743535941@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908#issuecomment-5743535941
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm, i know nothing about hostapd, how does its country_code interact with iw reg set?

There are multuple values: one for each card and a global one. `iw reg set` sets the global one, while hostapd sets the device-specific ones.
Ultimately they both interact with the linux cfg80211 subsystem, which holds the value in memory.

I'm not sure what happens when they're different. I think that cards with unset domain will use the global value by default (until they discover it) and if both are set and different, I would guess the most restrictive one wins (excluding Intel cards that completely ignore all of this).

> oh, and there is country for wpa_supplicant, [General] Country for iwd. I don't know if they are all set with the same mechanism. idk if NetworkManager has a similar option.

I think so, ultimately it's the kernel that handles this, so one way or another they're going to set the values in cfg80211.
