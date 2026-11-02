From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/haskell: Fix relative imports to work with nix and lix
Date: Mon, 02 Nov 2026 10:00:19 +0000
Message-ID: <581707.rc4441022516@nixpkgs.nixlore.dev>
In-Reply-To: <581707.patch.097d609943e0@nixpkgs.nixlore.dev>
References: <581707@nixpkgs.nixlore.dev> <581707.patch.097d609943e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581707#discussion_r4441022516
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
> @@ -1,5 +1,5 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i bash -E 'with import ../../.. {}; mkShell { packages = [ bash coreutils haskellPackages.cabal2nix-unstable.bin git (import ../../../ci {}).fmt.pkg ]; }'
> +#! nix-shell -i bash -I nixpkgs=. -p bash coreutils haskellPackages.cabal2nix-unstable.bin git "(import <nixpkgs/ci> {}).fmt.pkg"

#554512 deliberately avoided using `-I nixpkgs=.` because that is resolved relative to the caller's CWD, rather than relative to the script itself. This is discussed in https://github.com/NixOS/nixpkgs/issues/425551.
