From: "redshiftltd" <redshiftltd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Fri, 12 Sep 2025 20:46:30 +0000
Message-ID: <438765.c3286776439@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3286776439
X-GitHub-Login: redshiftltd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what do you use for your config? just /etc/nixos ?
> 
> do this before rebuild and reboot: `sudo nix-channel --update`

Last update, sorry for flooding the channel. I'm adding this in case any other inexperienced users run into this issue.

Doing `nix-channel --update` and rebooting got me to kernel `6.12.46`. From there I was able to install Tailscale normally and I'm all set. I didn't need to run the `services.tailscale.package = pkgs.tailscale.overrideAttrs { doCheck = false; };` command at all.

@alexandre-hallaine thank you very much for your help. I'm still learning!
