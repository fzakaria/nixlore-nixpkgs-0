From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Fri, 05 Sep 2025 15:49:12 +0000
Message-ID: <440271.c3258848518@nixpkgs.nixlore.dev>
In-Reply-To: <440271@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#issuecomment-3258848518
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My inclination is actually the reverse: why not send those compiler drops to `master`? I certainly support dropping unneeded GHCs – IIRC @sternenseemann said 8.10, the 9.0 source build, and 9.2 could be dropped for 25.11 when we talked about it in the Staging room – and perhaps I could have gotten away with building fewer of them to validate this PR! But they don’t cause a meaningful number of rebuilds, so there’s no need to batch them with Haskell package updates. They could land directly in `master` with no issues, and get cherry‐picked or merged back into `haskell-updates` if necessary with no issues too.

I know that `haskell-updates` often progresses quite slowly, and these GHC changes are one of only three remaining PRs that block [removing six versions of LLVM](https://github.com/NixOS/nixpkgs/pull/440273). I’d expect the 25.11 freeze process to start in about a month, and there are other LLVM changes pending that would be made easier by the drops landing, e.g. https://github.com/NixOS/nixpkgs/pull/436350. So I am anxious to not block the LLVM removals on a somewhat indefinite process, especially as I have other breaking changes I would like to switch gears to working on before the freeze. Waiting for a `staging` cycle before merging the LLVM drops (or else merging them into `staging` and dealing with periodic merge fun) already gives me a bit of timing anxiety here. It seems like there is some disagreement on both https://github.com/NixOS/nixpkgs/pull/439323 and https://github.com/NixOS/nixpkgs/pull/422342, too, so I would rather not block on those, although I understand the desire to avoid postponing resolving the merge conflicts.

It’s true that this PR will rebuild all the Haskell packages, due to patching the default GHC version, but the rebuilds should not be risky: the patches here only change the LLVM backend, which is not used for any Hydra platform for GHC ≥ 9.2; the main thing it is used for is to bootstrap 9.4 on AArch64, which I have shown results in essentially bit‐identical executable code. As long as the compilers bootstrap and function to a basic level, they shouldn’t regress anything that Hydra builds could catch in the first place, and that can be verified outside of `haskell-updates`.

Do you have an ETA for when the current `haskell-updates` will merge into `staging`? Is the [major GHC bump](https://github.com/NixOS/nixpkgs/pull/429810) planned for this cycle or the next? There is another option that may be more palatable: we could mark the LLVM backend broken across the board on `master`, and then send the changes to fix it back up again to `staging` or `haskell-updates`. The main temporary casualty would be 9.4 on AArch64, so Haskell would be broken in `pkgsStatic` on AArch64, and apparently Hedgewars would be too. Or the middle‐ground option: land the `opt(1)` wrapper on `master` to unlock bootstrap of 9.4 via the 9.0.2 binary, but mark everything else as broken under LLVM while waiting for the merge, which will ensure that the only thing that regresses on `master` is cross‐compiling/cross‐compiled GHCs not built by Hydra in the first place, and which should keep the rebuilds minimal. If that sounds sensible to you then I’d be very happy to proceed with that path, as it would take `staging` out of the LLVM‐dropping equation entirely. But I wanted to propose the option that breaks the fewest things (even temporarily) first before getting clever about the rebuilds.
