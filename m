From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Mon, 02 Feb 2026 21:25:00 +0000
Message-ID: <444217.rc2756167596@nixpkgs.nixlore.dev>
In-Reply-To: <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2756167596
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,207 @@
> [...]
> +}:
> +
> +let
> +  # The dependencies of graphest-fftw-sys and graphest-arb-sys need to be static.
> +  fftwFloatStatic = pkgsStatic.fftwFloat;
> +  flintStatic = pkgsStatic.flint.override {
> +    withBlas = true; # Some functions used by Graphest require BLAS
> +  };

I'd also put these in `passthru` too, so it'll be easy to debug their build and reach their attribute.
