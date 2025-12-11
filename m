From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.disjoint-containers: jailbreak
Date: Thu, 11 Dec 2025 10:12:13 +0000
Message-ID: <469847.rc2609989236@nixpkgs.nixlore.dev>
In-Reply-To: <469847.patch.c703233fcf0b@nixpkgs.nixlore.dev>
References: <469847@nixpkgs.nixlore.dev> <469847.patch.c703233fcf0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469847#discussion_r2609989236
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

Instead of manually removing the broken attribute, please run `maintainers/scripts/haskell/regenerate-hackage-packages.sh` here. This will then also remove `hydraPlatforms` and possibly unbreak reverse dependencies.

And it will then give us a rebuild label different from "0 rebuilds", so we can actually test this with nixpkgs-review :)
