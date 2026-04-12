From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.text-zipper: add hspec-discover
Date: Sun, 12 Apr 2026 23:52:22 +0000
Message-ID: <509371.c4233013205@nixpkgs.nixlore.dev>
In-Reply-To: <509371@nixpkgs.nixlore.dev>
References: <509371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509371#issuecomment-4233013205
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I ran into this myself yesterday while trying out `pkgsStatic` builds. There's a lot of them:
https://github.com/alexfmpe/nixpkgs/blob/27752ed2109458fdc93a0917123f9566920c13e6/pkgs/development/haskell-modules/configuration-nix.nix#L2271-L2287

Going ahead with merge while we figure out the more general cross scenario.

@sternenseemann maybe we can somehow do a `strictDeps` pass to catch 'em all? Also, this case seems different than the magically-injects-hspec-discover-when-hspec-present-but-only-for-native ones, as `hspec-discover` actually is declared here but `cabal2nix` drops it? Is the `pkg:lib` syntax throwing it off or something?
