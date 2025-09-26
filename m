From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: Use sensible defaults so that the module does not fail when simply enabling it
Date: Fri, 26 Sep 2025 11:05:07 +0000
Message-ID: <445342.c3338155538@nixpkgs.nixlore.dev>
In-Reply-To: <445342@nixpkgs.nixlore.dev>
References: <445342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445342#issuecomment-3338155538
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TornaxO7 `/etc/crowdsec` cannot be used as it is read-only on NixOS and we need a location where the `crowdsec` service will be able to write the file. It should also be a location that is not cleaned when the service stops, so somewhere inside `/var/lib/crowdsec` seems appropriate.
