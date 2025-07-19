From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler: (make built) add libnuma paths to pkg db
Date: Sat, 19 Jul 2025 13:49:32 +0000
Message-ID: <426196.c3092361601@nixpkgs.nixlore.dev>
In-Reply-To: <426196@nixpkgs.nixlore.dev>
References: <426196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426196#issuecomment-3092361601
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty confident about the patch since it just does what GHC does for libdw (which is very similar: an optional dependency of rts):

- [mk/config.mk.in](https://gitlab.haskell.org/ghc/ghc/-/blob/ghc-9.4.8-release/mk/config.mk.in?ref_type=tags#L319-321)
- [rts/ghc.mk](https://gitlab.haskell.org/ghc/ghc/-/blob/ghc-9.4.8-release/rts/ghc.mk?ref_type=tags#L568-574)
- [rts/rts.cabal](https://gitlab.haskell.org/ghc/ghc/-/blob/ghc-9.4.8-release/rts/package.conf.in) (just search for libdw)

We could possibly also duplicate the logic in [the rts cabal file](https://gitlab.haskell.org/ghc/ghc/-/blob/ghc-9.4.8-release/rts/package.conf.in), though that probably just matters for compiling rts which hasn't given us trouble so far.
