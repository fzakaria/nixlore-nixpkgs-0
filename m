From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: support cross tests in checkPhase
Date: Sat, 06 Dec 2025 01:05:30 +0000
Message-ID: <468007.c3619102068@nixpkgs.nixlore.dev>
In-Reply-To: <468007@nixpkgs.nixlore.dev>
References: <468007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468007#issuecomment-3619102068
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should be possible to test this with the right package as haskell.lib.doCheck pkgsCross.ghcjs.haskellPackages.xxx, right?

Not in general. Setting `doCheck` will only enable building the tests (via `enableFeature`) since `doCheck` as a `stdenv.mkDerivation` argument is disabled on cross unless `buildPlatform.canExecute hostPlatform`.

See https://github.com/NixOS/nixpkgs/blob/1f1c458c024770576c0efd08b995c4a10549fbe9/pkgs/stdenv/generic/make-derivation.nix#L389

For my own testing I've been calling `checkPhase` on arbitrary cross from inside `buildPhase` or `haddockPhase`. Don't really know a better way to run haskell cross tests by default since nixpkgs disables cross tests by default.

Maybe something can be done via `passthru.tests` ?
