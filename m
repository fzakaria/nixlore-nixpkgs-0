From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: don't write net.ipv4.conf.all.forwarding=0
Date: Tue, 14 Apr 2026 07:31:27 +0000
Message-ID: <509648.c4242039691@nixpkgs.nixlore.dev>
In-Reply-To: <509648@nixpkgs.nixlore.dev>
References: <509648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509648#issuecomment-4242039691
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would still mean that if systemd-sysctl gets restarted and networkd doesn't, you end up with broken settings.
Networkd gets reloaded or restarted, depending on what exactly changed, so you might still end up in this situation.

I think we might do both, but it definitely feels better to not explicitly turn off forwarding here to avoid surprises (especially when this is not being controlled by an explicit option for forwarding that the user turned off).
