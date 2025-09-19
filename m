From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Fri, 19 Sep 2025 15:54:34 +0000
Message-ID: <444217.rc2363405375@nixpkgs.nixlore.dev>
In-Reply-To: <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2363405375
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +  nodejs,
> +  fetchNpmDeps,
> +  pkg-config,
> +  makeWrapper,
> +  gnum4,
> +  fftwFloat,
> +  flint, # Graphest was developed with flint2, so let's hope there are no breaking changes
> +  openblas,

Generally recommended to just use `blas` so users can swap out their preferred impl of blas (openblas, mkl, others). 

Unless this library only works with openblas, but usually consumers don't care
```suggestion
  blas,
```
