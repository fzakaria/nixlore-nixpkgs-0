From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: windows 10/11 compatibility
Date: Sat, 03 Jan 2026 21:42:30 +0000
Message-ID: <476695.c3707385502@nixpkgs.nixlore.dev>
In-Reply-To: <476695@nixpkgs.nixlore.dev>
References: <476695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476695#issuecomment-3707385502
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It took me a few hours to figure out why.

Debugging wifi issues is no fun!

> 9f7335d causes this regression.

https://github.com/NixOS/nixpkgs/commit/9f7335d44912c5af97e7dc01caba7c6340442f82 is a documentation change (though that's not entirely clear from just looking at the diff), and the option that doc suggests was removed in the next commit.

It could have been https://github.com/NixOS/nixpkgs/commit/9e7c877de75835018551bbd3029ac4d83f3e31cc that caused the regression though (or many other commits, hostapd changes can have surprising effects on compatibility).

That was 2y ago. Are you upgrading from an older NixOS?

Do we know if this is all Windows 10/11 clients, or just some? It would be surprising if Windows 10/11 support hadn't worked for 2 years.

> Windows gives the helpful error message "Can't connect to network"
unless MFP-required is set in the AP beacons.

In NixOS's default hostapd, hostapd will force MFP for SAE (i.e. for WPA3 clients). This is what sae_require_mfp=1 does.

Setting ieee80211w = 2 will break WPA2 devices that don't have MFP, e.g. ThinkPad x230. This is only device I know that would be impacted, but there are likely more.

It'd be great if we could prevent breaking clients. It's too easy in hostapd to make a change that fixes one thing, but breaks another, and often there's a setting allows the best of both worlds. Figuring that out requires knowing what clients actually need. Do we have any docs on what Windows 10/11 needs?

What does openwrt do here?
