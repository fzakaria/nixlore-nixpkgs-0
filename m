From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: use waydroid-nftables by default also if kernel.version >= 6.17
Date: Sun, 11 Jan 2026 02:15:39 +0000
Message-ID: <466473.c3733834377@nixpkgs.nixlore.dev>
In-Reply-To: <466473@nixpkgs.nixlore.dev>
References: <466473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466473#issuecomment-3733834377
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `waydroid-nftables` makes iptables support unavailable, what are you missing?

It makes iptables support unavaliable, but provides nftables to waydroid, which in my testing makes it work regardless. At least waydroid starts and has access to the internet.

As mentioned in a previous post, I set:
```nix
networking.nftables.enable = false;
networking.firewall.package = pkgs.iptables-legacy;
virtualization.waydroid.enable = true;
virtualisation.waydroid.package = pkgs.waydroid-nftables;
```
rebooted, and waydroid started, working just fine.

> And btw, I wrote the code you're quoting 😉
> 
> * [waydroid-nftables: init #455257](https://github.com/NixOS/nixpkgs/pull/455257)

I'm aware, thanks for that btw!
