From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Mon, 14 Jul 2025 19:30:18 +0000
Message-ID: <425068.rc2205653445@nixpkgs.nixlore.dev>
In-Reply-To: <425068.rc2205316498@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev> <425068.rc2205316498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2205653445
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
> @@ -1,5 +1,5 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git nixfmt-rfc-style -I nixpkgs=.
> +#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git nixfmt -I nixpkgs=.

Yeah, I guess in many cases this would mean having _multiple_ `nix-shell` shebangs. In my testing that seems to work fine.

In this instance, we'd need one line installing packages from `nixpkgs=.`, and another line entering the `ci` shell or installing nixfmt from `./ci`.

Currently `nix-shell ci -A shell` provides access to `treefmt` and `nixfmt`, so that may be a bit overkill if most of theses update scripts don't need our configured treefmt and all its formatters...

---

Since (AFAIK) `-p` can only work by using `nixpkgs` from the lookup path and `-A` only works by treating the attribute as a shell, I guess we'd need add a shell to `ci/default.nix` that makes nixfmt available? Or add an attribute to the main pkgs set that provides access to the pinned nixpkgs revision?

That way we could do something like:

```sh
#! /usr/bin/env nix-shell
#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git -I nixpkgs=.
#! nix-shell -i bash -p pinned.nixfmt -I nixpkgs=.
```
or
```sh
#! /usr/bin/env nix-shell
#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git -I nixpkgs=.
#! nix-shell -i bash ci -A nixfmt
```
