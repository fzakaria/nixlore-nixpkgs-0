From: "jarppiko" <jarppiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: Use sensible defaults so that the module does not fail when simply enabling it
Date: Sat, 27 Dec 2025 09:37:10 +0000
Message-ID: <445342.c3693865386@nixpkgs.nixlore.dev>
In-Reply-To: <445342@nixpkgs.nixlore.dev>
References: <445342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445342#issuecomment-3693865386
X-GitHub-Login: jarppiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hola @TornaxO7 , 

First of all massive thanks for developing and maintaining the NixOS module for Crowdsec! It's quite a complex service and not very well compatible with NixOS' IaaC / declarative nature not to mention impermeability.

- `/var/lib/crowdsec` permissions

Unless the `crowdsec` process has to write to the `/var/lib/crowdsec`, I would keep the permissions as `0750` and `root:crowdsec`. If `crowdsec` user has to write the directory, then the `crowdsec:crowdsec` is correct. 

-  registering with the central api

I think you are correct. It should not  register automatically, but maybe a warning/info message to the stdout/stderr during `nixos-rebuild` would be good to guide the user? 

- GeoLite2 db issue

This disappeared once I added a single acquisition. So maybe there should be a safe default acquisition so a user does not end up with this kind of odd error? 

- Restarting Firewall bouncer when firewall is restarted?

Should there be an option to restart `crowdsec-firewall-bouncer.service` whenever firewall service is being restarted? This requires `PartOf=nftables.service` under `[Unit]` section to restart the bouncer whenever firewall is restarted. This should work with other firewalls than Nftables too. A nice to have feature. 

- Testing #446307

I made few comments to the PR. I forgot to mention an error I came by (`cat` not found in PATH). I am still learning Nixos. How can I test the PR?


Btw. I got Crowdsec working 🚀
