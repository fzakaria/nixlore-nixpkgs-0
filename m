From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-networkd: add overrideStrategy to commonNetworkOptions
Date: Thu, 12 Mar 2026 15:56:06 +0000
Message-ID: <499284.rc2925673612@nixpkgs.nixlore.dev>
In-Reply-To: <499284.patch.06bffd5e8388@nixpkgs.nixlore.dev>
References: <499284@nixpkgs.nixlore.dev> <499284.patch.06bffd5e8388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499284#discussion_r2925673612
X-GitHub-Login: Ma27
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

Evaluation depends here on a build-result (essentially IFD), hence red CI.
