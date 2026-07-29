From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: backport regression fixes for boost.context
Date: Wed, 29 Jul 2026 21:06:19 +0000
Message-ID: <546405.rc3678026292@nixpkgs.nixlore.dev>
In-Reply-To: <546405.rc3660434166@nixpkgs.nixlore.dev>
References: <546405@nixpkgs.nixlore.dev> <546405.rc3660434166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546405#discussion_r3678026292
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -194,6 +194,35 @@ stdenv.mkDerivation {
> [...]
> +          relative = "include";
> +          hash = "sha256-nQYMd3HFsDLxijnGdyas0ZHs3ylQVMGQL14K7F6MkF0=";
> +        })
> +    # Backports https://github.com/boostorg/context/pull/337 which fixes a regression that breaks
> +    # std::uncaught_exceptions for abandoned coroutines under libstdc++ and fcontext implementation.
> +    # This bug also caused subtle breakage in Nix. See https://github.com/NixOS/nix/issues/16174.
> +    ++
> +      lib.optional (lib.versionAtLeast version "1.88.0" && lib.versionOlder version "1.93.0")

Merged, so reasonable to assume this works out just fine when released.
- https://github.com/boostorg/context/pull/337
