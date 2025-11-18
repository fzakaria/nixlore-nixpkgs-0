From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gjs: enable strictDeps, fix build for doCheck=false
Date: Tue, 18 Nov 2025 07:42:53 +0000
Message-ID: <461666.rc2536672185@nixpkgs.nixlore.dev>
In-Reply-To: <461666.rc2536434308@nixpkgs.nixlore.dev>
References: <461666@nixpkgs.nixlore.dev> <461666.rc2536434308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461666#discussion_r2536672185
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gj/gjs/package.nix b/pkgs/by-name/gj/gjs/package.nix
> @@ -95,22 +95,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    propagatedBuildInputs = [
>      glib
>    ];
>  
>    mesonFlags = [
>      "-Dinstalled_test_prefix=${placeholder "installedTests"}"
> +    (lib.mesonBool "skip_gtk_tests" (!finalAttrs.finalPackage.doCheck))

unfortunately `stdenv.mkDerivation` itself modifies `doCheck` in a way that's visible on the `finalPackage` but not the `finalAttrs`. particularly [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L388), [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L474) and [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L616) line.

those 3 lines in stdenv.mkDerivation are relevant for cross compilation: you can see the hash of `pkgsCross.aarch64-multiplatform.gjs` change between this line being `finalAttrs.finalPackage.doCheck` (evaluates to `false`) v.s. `finalAttrs.doCheck` (evaluates to _true_ -- despite that `mkDerivation` behaves as if it were false, by stripping out `checkInputs` etc).

so using `finalAttrs.finalPackage.doCheck` here is actually significant & intentional.
