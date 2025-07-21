From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Mon, 21 Jul 2025 05:18:52 +0000
Message-ID: <426875.r3036398967@nixpkgs.nixlore.dev>
In-Reply-To: <426875@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#pullrequestreview-3036398967
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m out of time to keep looking through this tonight.
I didn’t get a chance to set it up and run it locally tonight, so I may have missed an obvious lint/formatting issue somewhere.

`dynamicUser` will likely require changing a bunch of the directory constants.

[systemd-confinement][1] ([source][2]) is something we could also potentially look into. Not many nixpkgs modules use it currently, as it was incompatible with `dynamicUser` in the past.

I’m unfamiliar with the nixos tests, so I don’t know what sort of testing would be expected of a service like crowdsec. ‘internetworked intrusion prevention system’ feels like a tricky category of module to test, but is perhaps doable with some sort of container setup.

[1]: https://search.nixos.org/options?show=systemd.services.%3Cname%3E.confinement
[2]: https://github.com/NixOS/nixpkgs/blob/3ad602a5104b81ac1e2c6c68494ae946e2a4eb41/nixos/modules/security/systemd-confinement.nix
