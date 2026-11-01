From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula: 1.11.2 -> 1.12.0
Date: Sun, 01 Nov 2026 17:32:30 +0000
Message-ID: <581734.c6561426040@nixpkgs.nixlore.dev>
In-Reply-To: <581734@nixpkgs.nixlore.dev>
References: <581734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581734#issuecomment-6561426040
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building Nebula, or embedding it as a library, now requires go v1.27.3 

Nix fixes this. 

> A firewall rule group that YAML reads as a float, a date, a map, or a nested array is now rejected on startup

We should never hit this in the module, it was just for people using hand coded configs.

> A pki.blocklist entry that isn't a hex SHA-256 fingerprint now refuses to start and fails a reload. 

This was [already documented](https://www.defined.net/blog/blocklisting/).

> On Linux, Nebula refuses a tun.dev that already exists, including a persistent device created ahead of time with ip tuntap add or systemd-networkd

We would never hit this in the module. 

> tun.mtu, and any route mtu, above 8937 is capped to 8937 with a warning so relayed packets always fit. 

Not really even breaking, as with the last two.
