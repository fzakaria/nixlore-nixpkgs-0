From: "adriansalamon" <adriansalamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nebula: enable reloadable configuration
Date: Wed, 22 Oct 2025 17:33:07 +0000
Message-ID: <444668.c3433457142@nixpkgs.nixlore.dev>
In-Reply-To: <444668@nixpkgs.nixlore.dev>
References: <444668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444668#issuecomment-3433457142
X-GitHub-Login: adriansalamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this. I have something very similar in my configurations.

While we are at it, should we add `stopIfChanged = false` to the service definition by default? My understanding is that since we don't have any `ExecStop`'s, this has no downsides (does a `systemctl restart` after activation instead of `stop` and `start` during activation). Shutting down network components during activation can have very negative effects (e.g. https://github.com/NixOS/nixpkgs/issues/375376).

It seems in line with other VPN client modules like [tailscale](https://github.com/NixOS/nixpkgs/blob/0e56f862680d265967daee30002cad470768b438/nixos/modules/services/networking/tailscale.nix#L180) and [netbird](https://github.com/NixOS/nixpkgs/blob/0e56f862680d265967daee30002cad470768b438/nixos/modules/services/networking/netbird.nix#L566).
