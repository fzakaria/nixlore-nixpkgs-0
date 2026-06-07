From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.qhs: fix dependency bounds and tests
Date: Sun, 07 Jun 2026 10:21:33 +0000
Message-ID: <517630.c4642201488@nixpkgs.nixlore.dev>
In-Reply-To: <517630@nixpkgs.nixlore.dev>
References: <517630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517630#issuecomment-4642201488
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made the following changes:
- Moved the code in `configuration-nix.nix` out of the haskell-language-server section, which is delimited by comments.
- Moved the declaration of the test tool dependency for hspec-discover into `configuration-nix.nix` - we have a few of those there as well.
- Added `warnAfterVersion` to the `overrideSrc` call, so that we're forced to remove this on the next hackage bump.
- Fixed the commit message prefix, which should be `haskellPackages.qhs`, not just `qhs`.

@ink-splatters if you care about this package, consider [becoming a maintainer](https://github.com/NixOS/nixpkgs/tree/master/maintainers#how-to-become-a-maintainer) and adding yourself to this package in `configuration-hackage2nix/main.yaml`! This can be done in a different PR, though.
