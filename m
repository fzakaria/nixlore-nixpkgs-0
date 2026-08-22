From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: callCabal2nix does not support new-enough `cabal-version` of the cabal file
Date: Sat, 22 Aug 2026 00:22:51 +0000
Message-ID: <555255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555255
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I use a Haskell package set of a GHC newer than the default GHC, I expect `callCabal2nix` of my chosen Haskell package set supports newer `cabal-version` of the cabal file.  Currently, the expectation is wrong.

A complete reproducer is available in [this repo][1].

I think this bug is caused by [this line][2]: `buildPackages.cabal2nix` is used.

[1]: https://github.com/jian-lin/callCabal2nix-reproducer
[2]: https://github.com/NixOS/nixpkgs/blob/7046523d382bd39e287a214e4949e28cb8fa3dbd/pkgs/development/haskell-modules/make-package-set.nix#L195

cc @NixOS/haskell

---
GitHub: https://github.com/NixOS/nixpkgs/issues/555255
