From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/fixed-point-arguments: restructure chapter to make it more approachable
Date: Thu, 02 Jul 2026 15:35:12 +0000
Message-ID: <537509.rc3514295941@nixpkgs.nixlore.dev>
In-Reply-To: <537509.rc3514206737@nixpkgs.nixlore.dev>
References: <537509@nixpkgs.nixlore.dev> <537509.rc3514206737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537509#discussion_r3514295941
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -1,46 +1,39 @@
> [...]
> +`rec` cannot do this: its self-references are fixed when the set is defined and ignore later overrides.
> +See [recursive-sets](https://nix.dev/manual/nix/stable/language/syntax#recursive-sets) for the underlying mechanism.
> 
> -# Example definition of `mkLocalDerivation` extended from `stdenv.mkDerivation` with `lib.extendMkDerivation`
> +## Define a build helper with `lib.extendMkDerivation` {#sec-build-helper-extendMkDerivation}
> 
> -We want to define a build helper named `mkLocalDerivation` that builds locally without using substitutes by default.
> +Use [`lib.customisation.extendMkDerivation`](#function-library-lib.customisation.extendMkDerivation) to define a build helper with fixed-point support from an existing one. It takes an attribute overlay similar to [`<pkg>.overrideAttrs`](#sec-pkg-overrideAttrs).

Should definitely mention currently reads as if overrideAttrs would be the mechanism for downstream overrides. 

Can you open another PR ideally just add some examples with little explanation. 

Order Example > Explanation
