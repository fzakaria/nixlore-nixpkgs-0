From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.gitrev-typed: unbreak for ghc 9.10, 9.12
Date: Mon, 04 Aug 2025 06:53:48 +0000
Message-ID: <430803.r3082927698@nixpkgs.nixlore.dev>
In-Reply-To: <430803@nixpkgs.nixlore.dev>
References: <430803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430803#pullrequestreview-3082927698
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we're indeed already on GHC 9.10 by default on `haskell-updates`, this should be unbroken unconditionally.

To do so, please remove the package from `pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml` and then run `maintainers/scripts/haskell/regenerate-hackage-packages.nix --fast`.

You can also just wait, though: Before `haskell-updates` is merged, I will run `maintainers/scripts/haskell/unbreak.nu` , which should pick up on this automatically.
