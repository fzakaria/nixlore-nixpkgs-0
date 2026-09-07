From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nordvpn fix nix update, 5.2.0 -> 5.3.0
Date: Mon, 07 Sep 2026 01:35:24 +0000
Message-ID: <549793.c5563782737@nixpkgs.nixlore.dev>
In-Reply-To: <549793@nixpkgs.nixlore.dev>
References: <549793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549793#issuecomment-5563782737
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No internet connection after any `nordvpn c xxx`

On NixOS 26.05 + KDE Plasma (x86_64), after this landed on nixpkgs-unstable:

nordvpn version → 5.3.0
nordvpn connect → connected to XXX #XX (XXXX.nordvpn.com), NORDLYNX/UDP
nordvpn status → Connected
nordvpn disconnect → ok

Internet worked for me during the short session (status showed transfer counters). I already use `networking.firewall.checkReversePath = "loose"` as the module docs recommend.

If `nordvpn c …` leaves you with no internet, a new issue with `nordvpn version`, `nordvpn status`, firewall/rpfilter settings, and `journalctl -u nordvpnd -b` would be easier to track than this merged PR.
