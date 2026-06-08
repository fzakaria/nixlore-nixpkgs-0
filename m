From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add support for setting wireless regdom
Date: Mon, 08 Jun 2026 06:54:08 +0000
Message-ID: <528908.c4646159991@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908#issuecomment-4646159991
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wdym (like how will the device be able to know the country code if it can't even see the AP,

As part of IEEE 802.11d, beacon frames sent out by the AP contain one or more "country information element" that tells the country code, available channels and max power. Clients need to follow that.

>  i don't think this is true for all cards?

I think it's mandatory to implement this, so all cards should do it.

> I have one MT7922 and I can't use 6Ghz frequencies without setting iw reg set GB.

You are not able to transmit on those channels without the domain set, but you should receive the beacon frames just fine. The AP will also very likely be transmitting on 2.4GHz or 5GHz channels.
