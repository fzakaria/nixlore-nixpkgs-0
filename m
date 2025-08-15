From: "gignsky" <gignsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] carapace: 1.3.3 -> 1.4.1
Date: Fri, 15 Aug 2025 08:57:02 +0000
Message-ID: <433904.c3190994497@nixpkgs.nixlore.dev>
In-Reply-To: <433904@nixpkgs.nixlore.dev>
References: <433904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433904#issuecomment-3190994497
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any particular reason you have elected to include nushell 0.106 in this backport, alongside the suggested carapace update? The proposal was to update carapace alone specifically to avoid breaking other integrations.

The proposal specifically mentions that carapace v1.4.1 has an update to make carapace compatible with nushell v0.105, as seen [here](https://github.com/NixOS/nixpkgs/issues/431446#issue-3296511809):

> carapace 1.3.3 included a [change to support nushell 0.105.x](https://github.com/carapace-sh/carapace-bin/pull/2796), and was [backported to stable](https://github.com/NixOS/nixpkgs/pull/422509). But that change to carapace was not backwards-compatible with older nushell, and stable has nushell 0.104.0, [breaking carapace with nushell](https://github.com/nix-community/home-manager/issues/7517).

Since carapace v1.3.3 is not compatible with 25.05's nushell version (0.104) I elected to also update nushell in the backport.

Current nushell versions:
https://github.com/user-attachments/assets/7b3df236-ce0e-4849-9fb4-489b8c7e1b2b

While in theory the carapace update to v1.4.1 works with nushell v0.105, nixpkgs/master was updated directly from v0.104 to v0.106.1, therefore I simply copied that change over into the back port rather than instantiating an entirely new version of the package in the backport.

---

> If all the other integrations have been confirmed to work with 0.106 then that's good, but if not, this feels like an unnecessary risk.

I haven't directly tested the nushellPlugins (assuming that is what we are talking about when we say integrations) as I don't use them and wouldn't know where to start aside from verifying that as per [this comment](https://github.com/NixOS/nixpkgs/pull/433904#issuecomment-3190959036) all of the required rebuilds pass their checks. Additionally, I verified that nushell v0.106.1 and carapace v1.4.1 do indeed work together as can be seen [here](https://github.com/NixOS/nixpkgs/issues/431446#issuecomment-3190596115)

---

I hope that I've adequately answered your inquires, what else can I do to make sure that there isn't any undue risk with this package update and backport?
