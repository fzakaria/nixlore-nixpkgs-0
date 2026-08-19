From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.generic-builder: select matching Haddock when cross documentation is enabled
Date: Wed, 19 Aug 2026 00:56:25 +0000
Message-ID: <553415.c5336159411@nixpkgs.nixlore.dev>
In-Reply-To: <553415@nixpkgs.nixlore.dev>
References: <553415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553415#issuecomment-5336159411
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#275609 is relevant and its behavior should remain unchanged. It disables documentation for source-built cross GHCs but this patch does not enable documentation for them. The new flag is conditional on `doHaddock` which remains `false` when `ghc.hasHaddock` is `false`.

The wasm bindist ships a native `wasm32-wasi-haddock` executable built against the same GHC version as `wasm32-wasi-ghc`, so the bindist adapter can correctly set `hasHaddock = true`. Without `--with-haddock`, Cabal instead finds the ordinary native Haddock on `PATH` and rejects it because its internal GHC version does not match.

> Assuming this actually works, I guess that'd mean a pkgsCross.aarch64-linux or pkgsCross.ghcjs build of some haskell package and check the docs come out right?

Both currently have `ghc.hasHaddock = false`, so they would not be affected by this change or produce documentation.

I will create a small wasm bindist consumer repro that can be run against the PR parent and head.
