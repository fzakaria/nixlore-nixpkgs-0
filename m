From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: enable by default
Date: Sun, 11 Jan 2026 00:21:56 +0000
Message-ID: <477049.c3733743231@nixpkgs.nixlore.dev>
In-Reply-To: <477049@nixpkgs.nixlore.dev>
References: <477049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477049#issuecomment-3733743231
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it enable `iptables-nft` for backward compatibility?

While `iptables-nft` is not made avaliable in systemPackages, any package that uses iptables should pull it in anyways making this a non-issue.

That includes waydroid, so if you set:
```nix
networking.nftables.enable = true; # which will be the default
virtualisation.waydroid.package = pkgs.waydroid; # not pkgs.waydroid-nftables!
```
Waydroid will start fine. (given you have a kernel version < 6.17 of course)
I have just tested this, to make sure.
