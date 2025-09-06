From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Sat, 06 Sep 2025 13:37:54 +0000
Message-ID: <439258.c3262187215@nixpkgs.nixlore.dev>
In-Reply-To: <439258@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3262187215
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ghc94`, not `ghc98`.

I actually write `ghc84`, so we both typo’d :)

FWIW, @OPNA2608, it shouldn’t be meaningfully more expensive than any other given GHC build, unless you mean that we don’t have the cross toolchain for it cached, in which case I think it would be reasonable to ensure that gets built on Hydra like we do many other cross toolchains. And yes, I successfully cross‐compiled an *unregisterised* GHC 9.4 for RISC‐V when testing https://github.com/NixOS/nixpkgs/pull/440271; since PowerPC shouldn’t even involve LLVM (something I forgot when talking about injecting dependencies) and was presumably, uh, *registerised* before 9.4, I expect it should hopefully go quite smoothly. (Also, consider applying for access to the [community builders](https://nix-community.org/community-builders/) if you’d like time‐shared access to big machines to test Nixpkgs builds on? They have an Ampere, although of course one must be responsible with the shared resources.)

I guess what you’d actually want to cross‐build is a *static* `haskell.compiler.ghc94`, so that it can be fetched from a FOD without Nixpkgs dependencies? I’m not sure if GHC supports being built statically, though, especially since that would involve Musl. FODs that have Nix store dependencies are kind of awkward. I suppose you could treat it like the iSO or similar and just pack the entire closure in, and then do a bunch of splitting‐out and `patchelf(1)`ing. @sternenseemann probably has better ideas than me for how to productionize this.
