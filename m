From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Sat, 05 Dec 2026 23:56:36 +0000
Message-ID: <591060.c7447956528@nixpkgs.nixlore.dev>
In-Reply-To: <591060@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#issuecomment-7447956528
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what's the length of the final bootstrap chain, in terms of build time?

About 4 hours for a cold build of the whole chain on a GitHub Actions runner: Hugs, MicroHs, GHC 6.2.2 through five stages, and the tests.  Most of that is stage 2, where GHC compiles itself while running on the MicroHs evaluator.

> what are the prospects for bootstrapping on aarch64?

aarch64-linux and riscv64-linux are in #595759, stacked on this PR.  On aarch64 everything passes on a GitHub arm runner in about the same time, fixed-point check and tests included.  riscv64 works too but takes about a day on the RISE runners.

> Are there guarantees that upstream will see continued maintenance, seeing as it is less than 3 months old?

What Pandapip1 said: the chain is pinned to one upstream rev, so it keeps working if upstream stops.

> how do we ensure we get the "bootstrap value" from this? [...] it seems upstream code is chiefly machine-generated

From upstream we take a pinned rev of plain-text inputs: 25 patches to GHC 6.2.2's own 2004 source (about 1050 changed lines), 3 runtime patches, about 2000 lines of Haskell shims for library modules MicroHs lacks, and a few small helper scripts.  Unlike a configure script, all of it is in the form you'd edit, so it can be reviewed like any other patch.  Everything else (the GHC 6.2.2 release tarball, Hugs and MicroHs) is pinned by hash, and there's no Haskell binary seed: the chain starts from Hugs, which is written in C.

I agree it's worth a wider discussion before this becomes the default seed.  This PR only adds the chain alongside the existing binary bootstrap.
