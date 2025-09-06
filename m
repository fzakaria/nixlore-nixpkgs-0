From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sat, 06 Sep 2025 21:27:26 +0000
Message-ID: <440271.rc2328371256@nixpkgs.nixlore.dev>
In-Reply-To: <440271.rc2328199059@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev> <440271.rc2328199059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#discussion_r2328371256
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-llvm-patches.nix b/pkgs/development/compilers/ghc/common-llvm-patches.nix
> @@ -0,0 +1,128 @@
> [...]
> +    # omitted with no functional effect on the rest of the series on
> +    # earlier versions.
> +    if lib.versionOlder version "9.8" then
> +      null
> +    else
> +      fetchpatch {
> +        name = "ghc-9.8-move-feature-predicates-to-dynflags.patch";
> +        url = "https://gitlab.haskell.org/ghc/ghc/-/commit/86ce92a2f81a04aa980da2891d0e300cb3cb7efd.patch";

Fair point. I forgot that the internal compiler modules get used as API sometimes 😬

I originally omitted this commit, but it made the later patches apply more cleanly. I agree that it seems reasonable to defer doing it the more roundabout way until it causes an observable regression.
