From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sat, 06 Sep 2025 13:49:22 +0000
Message-ID: <440271.c3262205736@nixpkgs.nixlore.dev>
In-Reply-To: <440271@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#issuecomment-3262205736
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Thoughts on this approach? It would reduce the blocking part of the review here to just `9.0.2-binary.nix` and `subopt.bash` (well, plus the bump in `haskell-packages.nix` and the `broken` markers), which could be sent to `master`, and then I can send the patches to re‐enable LLVM support to `haskell-updates` or wherever else to be reviewed at whatever pace works for your availability.

> Anyway, merging the `opt(1)` bootstrap thing separately and just marking the source builds as broken with LLVM would be a much smaller diff than this and not differ meaningfully based on what compilers are present or what the long‐term goal is for GHC LLVM support. Since it can be mechanically verified to successfully produce a bootstrapped GHC 9.4 with identical machine code on AArch64, there’s no question that it works perfectly for all the cases that matter to Hydra. I believe it would result in zero regressions in terms of Hydra jobs outside of GHC 8.10 and 9.0 themselves, and only a handful of rebuilds.
>
> The commit to patch the source releases for newer LLVMs could then be sent to `haskell-updates` or `staging` and it doesn’t make a big difference to me how long that process takes. The only question there is whether it’s considered palatable to _temporarily_ break GHC < 9.12 on RISC‐V, GHC ≥ 9.4 on SPARC, and all GHCs targeting more obscure architectures. I opened this to bump everything at once as a starting point, to leave that call to the Haskell maintainers. But I would personally prefer that route, as it avoids bringing `staging` into the critical chain of work that is already essentially complete.
