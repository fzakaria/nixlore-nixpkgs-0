From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellModules.haskellSrc2nix: move LANG and LOCALE_ARCHIVE into env
Date: Mon, 23 Feb 2026 13:58:25 +0000
Message-ID: <484750.c3944938058@nixpkgs.nixlore.dev>
In-Reply-To: <484750@nixpkgs.nixlore.dev>
References: <484750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484750#issuecomment-3944938058
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I cannot - I don't know under which conditions it is important for cabal2nix to have `LANG` and `LOCALE_ARCHIVE` set and these have been set since `pkgs/development/haskell-modules/make-package-set.nix` was created in 2017. I can only confirm that with `__structuredAttrs` those variables are not in the environment (checked by adding `env` at the top of the `runCommand` body, and running `nix-build --check --expr 'let pkgs = import ./. { }; in pkgs.haskellPackages.hackage2nix "profunctors" "5.6.3"' 2>&1`), so if `cabal2nix` indeed needs them, they should be moved.

I'm hoping that someone more familiar with the nix + Haskell setup can shed some light.
