From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking.firewall: trustedInterfaces not fully working with filterForward and checkReversePath
Date: Tue, 23 Sep 2025 09:10:00 +0000
Message-ID: <437920.c3323071403@nixpkgs.nixlore.dev>
In-Reply-To: <437920@nixpkgs.nixlore.dev>
References: <437920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437920#issuecomment-3323071403
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@jys1670](https://github.com/jys1670) I summited this on 28 of August which was after any of these have merged. I removed my fixes and it still doesn't work.

I guess you have `networking.nftables.enable = true`
Libvirt used to support only iptables, which works without extra steps. When nftables support was added, it broke iptables-based setups (that virbr0 issue that was fixed). However, if your nixos is nftables-based, manually adding virbr0 to the trusted interfaces seems to be the expected step (from https://github.com/NixOS/nixpkgs/pull/432610):

> With networking.nftables.enable = true, all guests still have no networking, but that's because of differing firewall implementations for iptables vs nftables. To have networking in the guests when using nftables, networking.firewall.trustedInterfaces needs to be set (e.g. [ "virbr0" ]).

Something similar is mentioned in [arch wiki ](https://wiki.archlinux.org/title/Libvirt#Using_nftables), extra steps are required for nftables-based setup.

> Do you guys think it's a good idea to just add the nat and trusted interface to the default nix files so others don't have to add it like me?

I think it's better to add reminder in wiki or docs without tweaking module defaults
