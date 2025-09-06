From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sat, 06 Sep 2025 18:47:26 +0000
Message-ID: <440271.rc2328199059@nixpkgs.nixlore.dev>
In-Reply-To: <440271.r3192387270@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev> <440271.r3192387270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#discussion_r2328199059
X-GitHub-Login: sternenseemann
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

(I guess in theory changes like this could theoretically break packages depending on `ghc` directly, however this is not really common anymore.)
