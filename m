From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-networkd: dependency cycle without resolved
Date: Thu, 09 Jul 2026 23:29:41 +0000
Message-ID: <540008.c4930485926@nixpkgs.nixlore.dev>
In-Reply-To: <540008@nixpkgs.nixlore.dev>
References: <540008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540008#issuecomment-4930485926
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Assuming](https://github.com/NixOS/nixpkgs/issues/360428) for a moment that NixOS' network related targets are somewhat comparable to [the upstream systemd description for network targets](https://systemd.io/NETWORK_ONLINE/), I would venture a guess that this issue stems from [*resolvconf* being a pre-requisite for *network-pre.target* by its own account](https://github.com/NixOS/nixpkgs/blob/d407951447dcd00442e97087bf374aad70c04cea/nixos/modules/config/resolvconf.nix#L192-L193).
To me it looks like *network-online.target* would be more appropriate as there is no valid point during the boot process before *network-online.target* during which DNS resolution would be possible to begin with, thus delaying the initialisation of *resolv.conf* until after network interfaces are starting to be managed, but potentially before initialisation has finished should make no substantial difference, while resolving (no pun intended) the dependency cycle (probably).
