From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crowdsec-firewall-bouncer: use cscli from the nix store instead of /run/current-system/sw/bin
Date: Tue, 06 Jan 2026 17:10:52 +0000
Message-ID: <476312.c3715553746@nixpkgs.nixlore.dev>
In-Reply-To: <476312@nixpkgs.nixlore.dev>
References: <476312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476312#issuecomment-3715553746
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks. I also needed to add "/var/lib/private/crowdsec" to the ReadWritePaths
> 
> Hm... may I ask if you try to remove the whole `ReadWritePath` block? I don't use that in the `crowdsec` service and I think that the `/var/lib/crowdsec` in the `ReadWritePath` is the culprit why you need that.

I tested adding `crowdsec` to `StateDirectory` and removing `ReadWritePath` and it indeed seems to work! (I tested with the [latest version of the crowdsec module PR](https://github.com/TornaxO7/nixpkgs/blob/e0a494992a103bd50a11b5e698fcefea11142629/nixos/modules/services/security/crowdsec.nix))

I think I originally used `ReadWritePath` because I thought that the same `StateDirectory` could not be used by multiple services at once, but it seems I did not look at [the documentation](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=) enough ^^
