From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: 26Q1 -> 26Q2
Date: Wed, 15 Apr 2026 16:23:00 +0000
Message-ID: <509411.rc3087892890@nixpkgs.nixlore.dev>
In-Reply-To: <509411.rc3087769949@nixpkgs.nixlore.dev>
References: <509411@nixpkgs.nixlore.dev> <509411.rc3087769949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509411#discussion_r3087892890
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
> @@ -104,6 +96,34 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.openmp ];
>  
> +  patches = [
> +    # Fix UB in OpenSTA dcalc tests: fake Pin* pointers dereference via
> +    # PinIdLess comparator, crashing with GCC 15's hardened vector bounds check.
> +    # https://github.com/The-OpenROAD-Project/OpenSTA/pull/346
> +    (fetchpatch {
> +      url = "https://github.com/The-OpenROAD-Project/OpenSTA/pull/346.patch";

Done.
