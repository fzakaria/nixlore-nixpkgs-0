From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Tue, 05 Aug 2025 12:22:31 +0000
Message-ID: <430490.rc2254183248@nixpkgs.nixlore.dev>
In-Reply-To: <430490.rc2254135238@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.rc2254135238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2254183248
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -387,6 +387,10 @@ let
>                in
>                php;
>              inherit ztsSupport;
> +
> +            services.default = {
> +              imports = [ ./service.nix ];
> +            };

It is basically risk-free in technical terms, but having both a `final` binding and a `finalAttrs` may feel uncomfortable. That's a correct intuition, because multiple stages of functions and overriding don't play nice together unless extreme care is taken and coupling is introduced as a consequence. However, this "extra" layer that `finalAttrs` is part of has existed for the longest time, as the `overrideAttrs` function. So what this does is make that existing complexity a bit more visible.
For context, I've done some work (https://github.com/NixOS/nixpkgs/issues/273815 etc) to find an alternative that does not have this problem of multiple layers that does not play nice, but that'd be a more invasive change of which I'm not sure what would be the right time to introduce it, or to what degree it should look like `mkDerivation`.

In this particular instance, an alternative solution is to add something like `modules.services.php` to the flake, and something analogous for non-flake users. Then we don't need this module in passthru to serve as the entrypoint, but it pushes a bit more change and complexity onto users.

EDIT: I would recommend to go with `finalAttrs`
