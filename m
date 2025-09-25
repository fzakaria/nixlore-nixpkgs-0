From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.buildDunePackage: support fixed point args with `lib.extendMkDerivation`
Date: Thu, 25 Sep 2025 12:13:43 +0000
Message-ID: <446007.rc2378882345@nixpkgs.nixlore.dev>
In-Reply-To: <446007.patch.73432f59e109@nixpkgs.nixlore.dev>
References: <446007@nixpkgs.nixlore.dev> <446007.patch.73432f59e109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446007#discussion_r2378882345
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -8,82 +8,83 @@
> [...]
> -  pname,
> -  version,
> -  nativeBuildInputs ? [ ],
> -  enableParallelBuilding ? true,
> -  ...
> -}@args:
> +lib.extendMkDerivation {
> +  constructDrv = stdenv.mkDerivation;

i haven't figure out with a way to replicate [this behavior](https://github.com/NixOS/nixpkgs/pull/446007/files#diff-56900efe3093e32bb2c5ea54305e88397d4376171ee094964a7b736da4661e2fL30) (`stdenv' = args.stdenv or stdenv;`) without adding another argument above `lib.extendMkDerivation`, but it seems that no in-tree code depends on this...

i personally think it'd be fine leaving this as is
