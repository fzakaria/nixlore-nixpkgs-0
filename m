From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Fri, 19 Sep 2025 15:46:33 +0000
Message-ID: <444217.rc2363373076@nixpkgs.nixlore.dev>
In-Reply-To: <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2363373076
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +    RUSTC_BOOTSTRAP = 1;
> +    # inari: error: RUSTFLAGS='-Ctarget-cpu=haswell' or later is required.
> +    # add -lblas to fix linking error regarding the function cblas_dgemm (bug of flint maybe???)
> +    RUSTFLAGS = "-C target-cpu=haswell -lblas";
> +    # see dependencies.patch; not sure whether this breaks cross-compilation
> +    GRAPHEST_FFTW_LIB = fftwFloatStatic.out;
> +    GRAPHEST_FFTW_DEV = fftwFloatStatic.dev;
> +    GRAPHEST_FLINT = flintStatic.out;

I would do one of two things:

1. Patch it so that it doesn't look for the static archives at all, then just provided the libraries via RUSTFLAGS
2. Rather than use envvars, just use `replaceVars`

tis up to you
