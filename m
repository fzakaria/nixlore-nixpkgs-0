From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/fixed-point-arguments: restructure chapter to make it more approachable
Date: Wed, 01 Jul 2026 21:40:33 +0000
Message-ID: <537509.rc3509187063@nixpkgs.nixlore.dev>
In-Reply-To: <537509.rc3508726722@nixpkgs.nixlore.dev>
References: <537509@nixpkgs.nixlore.dev> <537509.rc3508726722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537509#discussion_r3509187063
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -1,46 +1,41 @@
> [...]
> +This is what makes a package easy to override: attributes that reference each other through `finalAttrs` stay correct when someone changes one of them, because they all resolve to the final values. For an example of what an override looks like, see [`<pkg>.overrideAttrs`](#sec-pkg-overrideAttrs).
> 
> -:::{.example #ex-build-helpers-extendMkDerivation}
> +`rec` cannot do this: its self-references are fixed when the set is defined and ignore later overrides.
> +See [recursive attributes in `mkDerivation`](#mkderivation-recursive-attributes) for the underlying mechanism.
> 
> -# Example definition of `mkLocalDerivation` extended from `stdenv.mkDerivation` with `lib.extendMkDerivation`
> +Support for fixed-point arguments was added to [`stdenv.mkDerivation`](#mkderivation-recursive-attributes) in Nixpkgs 22.05.

I'll remove it. People can retrieve this from release notes. We might want some a feature compat table at some point. Not sure to what depth yet.
