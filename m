From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add support for setting wireless regdom
Date: Tue, 23 Jun 2026 18:11:42 +0000
Message-ID: <528908.c4782126862@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908#issuecomment-4782126862
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Being a intel iwlwifi driver user, I can see why this option is needed after all.

Note that Intel cards completely disregard the regdom set by the kernel. 

> Intel's iwlwifi driver has been broken for years for its LAR implementation.

>  strongly believe that this is a thing that iwlwifi should fix in the future. But after some searching on the internet, I think this will not happen soon

LAR is implemented in the card firmware (proprietary and signed, of course), not iwlwifi. Otherwise it would be trivial to disable.

It used to be possible a long ago, using that option `lar_disable` you discovered, but it has been removed from the kernel because it was causing crashes and I don't think newer firmware versions would even allow it.

> Exactly for the 5GHz AP thing, I want to set wireless regdom manually, because my device's regdom is automatically managed as global by iwlwifi driver. iw reg get gives

Sorry, but Intel cards are essentially client-only. You can get the 2.4 GHz to work mostly ok, but 5GHz and 6GHz you can forget. Even if you hack hostapd and iwlwifi, it's completely unreliable and the performance is kind of crap anyway because the card doesn't have DBS, MIMO and other modern features a proper AP needs. Believe me because I wasted a lot of time on this.
