From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Fri, 05 Sep 2025 16:11:10 +0000
Message-ID: <440271.c3258912884@nixpkgs.nixlore.dev>
In-Reply-To: <440271@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#issuecomment-3258912884
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My inclination is actually the reverse: why not send those compiler drops to `master`?

Not all of them would be able to go to master, but not opposed in general. I already merged a bunch of uncontroversial drops to haskell-updates, but it should not be a problem to cherry-pick these back to master, too, I think.

For example #440410 affects the bootstrap for darwin, so that must certainly go via haskell-updates (or staging, for that matter).

> It’s true that this PR will rebuild all the Haskell packages, due to patching the default GHC version, but the rebuilds should not be risky: the patches here only change the LLVM backend, which is not used for any Hydra platform for GHC ≥ 9.2; the main thing it is used for is to bootstrap 9.4 on AArch64, which I have shown results in essentially bit‐identical executable code. As long as the compilers bootstrap and function to a basic level, they shouldn’t regress anything that Hydra builds could catch in the first place, and that can be verified outside of `haskell-updates`.

Yeah, I'm not worried about the rebuild introducing regressions, that looks fine.

> Do you have an ETA for when the current `haskell-updates` will merge into `staging`?

Certainly not soon enough for your schedule, so that won't work out :)

> There is another option that may be more palatable: we could mark the LLVM backend broken across the board on `master`, and then send the changes to fix it back up again to `staging` or `haskell-updates`. The main temporary casualty would be 9.4 on AArch64, so Haskell would be broken in `pkgsStatic` on AArch64, and apparently Hedgewars would be too.

Personally, I'd not be too worried about that, because from my experience `pkgsStatic` on AArch64 only works well from GHC 9.6 on. IIRC, I would always hit some GHC bugs when trying that with GHC 9.4. So from my perspective, this is not supported well right now anyway.

Marking the LLVM backend broken temporarily would be an OK alternative *for me*.

> Or the middle‐ground option: land the `opt(1)` wrapper on `master` to unlock bootstrap of 9.4 via the 9.0.2 binary, but mark everything else as broken under LLVM while waiting for the merge, which will ensure that the only thing that regresses on `master` is cross‐compiling/cross‐compiled GHCs not built by Hydra in the first place, and which should keep the rebuilds minimal. If that sounds sensible to you then I’d be very happy to proceed with that path, as it would take `staging` out of the LLVM‐dropping equation entirely. But I wanted to propose the option that breaks the fewest things (even temporarily) first before getting clever about the rebuilds.

I don't feel comfortable reviewing / approving this PR myself, I'm not deep enough into the whole business of building GHC, yet. Thus, I can't really judge this approach. I certainly want an approval from @sternenseemann before this one gets merged.

In general, I think it would make most sense to try to drop as many of the GHC versions first and *then* figure out how to fix the remaining ones instead of the other way around. Now.. that ship has sailed, because you already did the work :D
