From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modular-services: split system-specific config out of `pkgs.<pkg>.services.<service>`
Date: Sun, 12 Jul 2026 14:53:19 +0000
Message-ID: <540863.c4951612591@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863#issuecomment-4951612591
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260712145319.sQJewioqEjCBWp9GczpbPnlR7a1xO5YdWhcYTDRMLKE@z>

> @zimward:
>
> > i do think it would be better to have specific system dependent options in the same directory as the main modular service (like a convention to have `<init-system name>.nix` for the specific options next to the `service-<name>.nix`
>
> i think we need some better discoverability than just file path names, if we want to search.nixos.org to answer which modular services are supported for nixos user services.
>
> in addition, having nixos/finix stuff in `pkgs/` feels like a layer violation, that additionally raises questions on who does vs does not get to be in there.

My suggestion is take the existing policy for packages, but adjust it to something like:
- Is the service manager ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.

- How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.

- Is the service manager a fork? If it is a fork make sure that it doesn't have a specific niche to the upstream version like (Eg. a fork of nimi with a different niche to the module system).

> @Eveeifyeve: context switching:
>
> > now I have to create a pr in finix, merge it first then merge the upstream pr.
>
> i maybe expected you to say 'PR to nixpkgs first then to finix', but your mentioned order seems the other way around. could you maybe explain a bit further what you meant by having to PR to finix first this way?

I did mean the other around. It does gets really annoying to make sure that everything is synced while making sure the same functionality as the systemd module happens in finix for example. (if there is no portability module for it)
