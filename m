From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Mon, 07 Sep 2026 22:23:45 +0000
Message-ID: <552662.rc3952889422@nixpkgs.nixlore.dev>
In-Reply-To: <552662.rc3940323148@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev> <552662.rc3940323148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#discussion_r3952889422
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -125,34 +129,61 @@ tryHashedMirrors() {
> [...]
> +
> +        # Allow command-line override by setting NIX_MIRRORS_$site.
> +        # This is a string we should split, not an array,
> +        # so we don't need arrName here.
> +        varName="NIX_MIRRORS_${site}"
> +        if test -n "${!varName}"; then
> +            IFS=' ' read -r -a mirrorUrls <<< "${!varName}"
> +        fi

I don't really see why we need to be super strict on deviations of the standard usage: if people are setting `NIX_MIRRORS_${site}` via `overrideAttrs` (arbitrary ones are not put into `impureEnvVars` so even simple command line use is guarded), I would kind of just assume they know what they are doing. They could also `overrideAttrs` the complete `mirrorsListFile` (right?) and append to the original or provide a completely new one  and then anything is fair game.

> For the `_mirror_${site}` variables (the "default miror sites"), we could still white-list them actively so long as the implementation don't cause evaluation overhead.

They are generated from the `mirrors.nix` file on the nix side, so I don't see what we would be guarding against here? Are you worried about people injecting their own `_mirror_${site}` variables via overrides? Existing / official ones would overridden when the `$mirrorsListFile` is sourced anyway, and if it's a new / custom one, I'm of the same opinion as above.
 
> For the `NIX_MIRRORS_${site}`, I hope that they cal all be listed explicitly under `env`. It would be great if there's a low-overhead way to add an evaluation assertion (maybe through `meta.problems`) enforcing all the mirror sites used in `finalAttrs.urls` are either a default mirror site or has a corresponding `finalAttrs.env."NIX_MIRRORS_${site}"`.
> 
> (`fetchurl`-call is a very hot path in evaluation. We gotta be carwful about the evaluation performance.)

Especially with potential eval overhead in mind, I kind of like just having check on the bash side as it is now: abort on invalid mirror format, which is always a bad thing, and warn on asking for a mirror site that is not defined. Although I could be convinced that it's a good idea make the latter an error as well.
