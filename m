From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/fixed-point-arguments: restructure chapter to make it more approachable
Date: Thu, 02 Jul 2026 15:17:06 +0000
Message-ID: <537509.rc3514176618@nixpkgs.nixlore.dev>
In-Reply-To: <537509.patch.993dc495e86f@nixpkgs.nixlore.dev>
References: <537509@nixpkgs.nixlore.dev> <537509.patch.993dc495e86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537509#discussion_r3514176618
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -1,46 +1,39 @@
> [...]
> -# Example definition of `mkLocalDerivation` extended from `stdenv.mkDerivation` with `lib.extendMkDerivation`
> +## Define a build helper with `lib.extendMkDerivation` {#sec-build-helper-extendMkDerivation}
> 
> -We want to define a build helper named `mkLocalDerivation` that builds locally without using substitutes by default.
> +Use [`lib.customisation.extendMkDerivation`](#function-library-lib.customisation.extendMkDerivation) to define a build helper with fixed-point support from an existing one. It takes an attribute overlay similar to [`<pkg>.overrideAttrs`](#sec-pkg-overrideAttrs).
> 
> -Instead of taking a plain attribute set,
> +Besides overriding, `lib.extendMkDerivation` also supports `excludeDrvArgNames` to optionally exclude some arguments in the input fixed-point arguments from passing down to the base build helper (specified as `constructDrv`).

I find it clever that you wrote about excluding "some arguments in the input fixed-point arguments"!
Those arguments can still be passed down, but only if `extendDrvArgs` specifies them.
