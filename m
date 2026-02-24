From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: Add iplvan support
Date: Tue, 24 Feb 2026 19:41:18 +0000
Message-ID: <493244.c3954332461@nixpkgs.nixlore.dev>
In-Reply-To: <493244@nixpkgs.nixlore.dev>
References: <493244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493244#issuecomment-3954332461
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The changes look good but the tests are still broken, I'm not sure if they even make sense... Isn't the point of an IPVLAN to share the underlying (physical) interface to multiples containers/VMs, each with its own IP address?
> 
> I think you need to get rid of the router and DHCP (this likely doesn't work as they share the same MAC address); create a pair of interfaces; assign manual addresses and test connectivity between virtual interfaces and with the host.

You are absolutely right. I fixed the test and added the last missing part in `nixos/lib/systemd-network-units.nix`

I never have done anything with the tests bevor, is there a better way to run the test then this command:

```bash
nix-build nixos/tests/networking/networkd-and-scripted.nix --arg networkd true --arg pkgs 'import ./. {}' -A ipvlan   
```
