From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc924Binary: drop
Date: Mon, 13 Oct 2025 15:25:06 +0000
Message-ID: <440976.c3397981985@nixpkgs.nixlore.dev>
In-Reply-To: <440976@nixpkgs.nixlore.dev>
References: <440976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440976#issuecomment-3397981985
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will rebase this after https://github.com/NixOS/nixpkgs/pull/444249.

I am no longer sure `ghc948Binary` makes sense, at least in the short term:

* GHC 9.6.7 isn’t the default compiler, and we already have GHC bootstraps that hop through one source build. Introducing one more doesn’t seem like a big issue, as long as the chains don’t get longer than that on common platforms.

* We need `ghc902Binary` to cross‐compile GHC 9.4.8, and we really want a more modern binary to make the bootstrap chain of the default compiler short. After https://github.com/NixOS/nixpkgs/pull/444249, that would be `ghc984Binary`. Re‐introducing a third binary distribution seems undesirable unless it’s necessary.

* Cross‐compiled GHC 9.4.8 binary distributions would be a good reason for it, but would we want to bundle those in with a standard `ghc948Binary`? The provenance would be quite different, more like bootstrap tools. The Debian binary packages people have been experimentally bootstrapping new architectures with were different enough that you asked to separate them out. Would we be producing tarballs of the exact same format? I guess we would probably want to statically link the result? Anyway, it seems sufficiently unclear to me that assuming a `ghc948Binary` package for standard platforms could have shared logic with those seems premature, but maybe you have a better idea.

* AIUI, the Cabal‐driven GHC bootstrap you said you planned to look into soon would allow cross‐compiling of modern GHC versions and fix static TH – at which point, these versions would become nothing special and we wouldn’t need to carry them around longer than the Nixpkgs GHC support policy. GHC 9.4.8 would be immediately eligible for removal, and 9.6.7 when GHCup recommends a newer version and we bump our default to 9.12. We wouldn’t have any particular desire for bootstrap binaries of GHC 9.4.8 specifically at that point.

Maybe I am missing something, but going through the GHC 9.4.8 source build seems like the sensible option for now.
