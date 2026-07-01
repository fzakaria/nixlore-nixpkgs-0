From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Wed, 01 Jul 2026 19:34:44 +0000
Message-ID: <535285.c4859404372@nixpkgs.nixlore.dev>
In-Reply-To: <535285@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#issuecomment-4859404372
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @karlbeecken As far as I understand, the device builder doesn't really take the same place the dashboard currently has, it is pretty much a standalone application. As a result, it should be sufficient to simply remove the old dashboard completely with the next major release (upstream already removed it in master).

I must admit I did not look so deep into it yet, but that makes sense. Then it should be pretty much a drop-in replacement in the [NixOS module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/home-automation/esphome.nix) (apart from some things like socket listen which device-builder doesn't support (yet), although I'm planning to open a PR upstream for this sometime in the next weeks, as it should be trivial to add).

> Looking at zeroconf, apparently updating that has historically been a bit of an annoyance since lots of packages, including the entire Home Assistant ecosystem, depend on it, so I'm not sure how soon we'll be able to ship a newer version.

As HA 2026.7 also depends on it, I guess we need it rather soon anyway, right? But I would agree with you, lets keep device-builder at 1.0.22 for now to not be blocked by that.

> Finally, would you be interested in being added as a maintainer to the esphome-device-builder @karlbeecken? (anyone else is also welcome, of course)

I'd be glad to, feel free to add me in :)
