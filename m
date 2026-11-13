From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.cccl: build from source
Date: Fri, 13 Nov 2026 08:04:04 +0000
Message-ID: <587421.rc4561014393@nixpkgs.nixlore.dev>
In-Reply-To: <587421.patch.a5b0696e317d@nixpkgs.nixlore.dev>
References: <587421@nixpkgs.nixlore.dev> <587421.patch.a5b0696e317d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587421#discussion_r4561014393
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cccl/package.nix b/pkgs/development/cuda-modules/packages/cccl/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +  release =
> +    (import ./releases.nix { inherit fetchpatch; }).${redist.version}
> +      or (throw "cudaPackages.cccl: no CCCL release is known for the ${redist.version} redistributable; add it to releases.nix");
> +in
> +# NOTE: CCCL is header-only and its install rules need no CUDA compiler, so this is built with stdenv and without the
> +# CUDA name prefix: CUDA package sets shipping the same CCCL release share the same derivation.
> +stdenv.mkDerivation (finalAttrs: {

I still don't see a reason to not use `backendStdenv`
