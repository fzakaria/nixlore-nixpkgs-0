From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Mon, 14 Jul 2025 16:18:02 +0000
Message-ID: <425068.rc2205316498@nixpkgs.nixlore.dev>
In-Reply-To: <425068.patch.b68cc636d3d1@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev> <425068.patch.b68cc636d3d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2205316498
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
> @@ -1,5 +1,5 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git nixfmt-rfc-style -I nixpkgs=.
> +#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git nixfmt -I nixpkgs=.

This treewide highlights that a lot of update scripts are using nixfmt from `.` instead of the nixpkgs revision pinned in `ci/`.

> Otherwise all these update scripts will produce results that break CI.
> — https://github.com/NixOS/nixpkgs/pull/425068#issuecomment-3069885626

@emilazy is right that these update scripts will format using a different version of nixfmt to that used by CI. This isn't an issue with this PR, but this PR does highlight the issue.


Should we open a tracking issue for migrating update scripts to use correctly pinned dependencies?
