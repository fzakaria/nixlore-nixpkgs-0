From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Mon, 07 Sep 2026 20:02:56 +0000
Message-ID: <552662.rc3952356732@nixpkgs.nixlore.dev>
In-Reply-To: <552662.rc3940323148@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev> <552662.rc3940323148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#discussion_r3952356732
X-GitHub-Login: ShamrockLee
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

I find your approach (reusing the existing interface in a controlled manner) even better!

For the `_mirror_${site}` variables (the "default miror sites"), we could still white-list them actively so long as the implementation don't cause evaluation overhead.

For the `NIX_MIRRORS_${site}`, I hope that they cal all be listed explicitly under `env`. It would be great if there's a low-overhead way to add an evaluation assertion (maybe through `meta.problems`) enforcing all the mirror sites used in `finalAttrs.urls` are either a default mirror site or has a corresponding `finalAttrs.env."NIX_MIRRORS_${site}"`.

(`fetchurl`-call is a very hot path in evaluation. We gotta be carwful about the evaluation performance.)
