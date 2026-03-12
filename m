From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-networkd: add overrideStrategy to commonNetworkOptions
Date: Thu, 12 Mar 2026 16:04:38 +0000
Message-ID: <499284.rc2925725185@nixpkgs.nixlore.dev>
In-Reply-To: <499284.rc2925673612@nixpkgs.nixlore.dev>
References: <499284@nixpkgs.nixlore.dev> <499284.rc2925673612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499284#discussion_r2925725185
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -3192,13 +3211,27 @@ let
> [...]
> -    );
> +    prefix: package: cfg:
> +    let
> +      unitEntry = name:
> +        let
> +          unit = cfg.units.${name};
> +          strategy = unit.overrideStrategy;
> +          upstreamExists = builtins.pathExists "${package}/lib/systemd/network/${name}";

Yes, figured it out.

I have two options: 

1. Totally overhaul how we generated the unit files to align it with how the systemd unit files are generated
2. Don't do the automatic drop-in like we do there, but make `overrideStrategy` `replace` or `asDropin`, so either it creates a normal file or it creates a dropin. This would be a much smaller change and definitely backwards-compatible

Kind of leaning towards the latter, I don't really know what the dangers are in the former
