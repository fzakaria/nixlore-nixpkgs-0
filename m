From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Fri, 05 Sep 2025 16:45:21 +0000
Message-ID: <440271.c3259037671@nixpkgs.nixlore.dev>
In-Reply-To: <440271@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#issuecomment-3259037671
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not all of them would be able to go to master, but not opposed in general. I already merged a bunch of uncontroversial drops to haskell-updates, but it should not be a problem to cherry-pick these back to master, too, I think.

It seems like a good idea to me. I can rebase for such cherry‐picks, of course, regardless of the path chosen for these changes.

> Personally, I'd not be too worried about that, because from my experience `pkgsStatic` on AArch64 only works well from GHC 9.6 on. IIRC, I would always hit some GHC bugs when trying that with GHC 9.4. So from my perspective, this is not supported well right now anyway.

Then perhaps we shouldn’t specifically default to 9.4 solely for `pkgsStatic`…

> Marking the LLVM backend broken temporarily would be an OK alternative _for me_.

> In general, I think it would make most sense to try to drop as many of the GHC versions first and _then_ figure out how to fix the remaining ones instead of the other way around. Now.. that ship has sailed, because you already did the work :D

OTOH, I did this work because I first raised dropping old GHCs last year and even with the new policy it has not seemed tractable to achieve sufficient velocity on that to not end up depending on otherwise‐unused LLVM versions indefinitely. These changes decouple all GHC versions from maintenance of LLVM < 19, without sacrifice in backend support, and so provide maximum freedom for Haskell maintainers to make decisions around version support without it having an effect on LLVM version support decisions (at least until we start looking at dropping LLVM 19, but it looked like the in‐flight changes to enable LLVM 20 aren’t very complex either).

From discussion with @sternenseemann, it sounds like 9.4 is not going to get dropped until the issues Hadrian has with cross‐compiling GHCs are resolved, so making the bootstrap work there and patching it for newer LLVMs (to be able to cross‐compile a GHC for new platforms in the first place) is unavoidable. I would personally be happy to just mark the LLVM backend broken for versions above 9.4 and below 9.12, but most of the work here was just in corralling the patches required to fix 9.4; keeping the backend working for the intermediate versions is pretty cheap.

Anyway, merging the `opt(1)` bootstrap thing separately and just marking the source builds as broken with LLVM would be a much smaller diff than this and not differ meaningfully based on what compilers are present or what the long‐term goal is for GHC LLVM support. Since it can be mechanically verified to successfully produce a bootstrapped GHC 9.4 with identical machine code on AArch64, there’s no question that it works perfectly for all the cases that matter to Hydra. I believe it would result in zero regressions in terms of Hydra jobs outside of GHC 8.10 and 9.0 themselves, and only a handful of rebuilds.

The commit to patch the source releases for newer LLVMs could then be sent to `haskell-updates` or `staging` and it doesn’t make a big difference to me how long that process takes. The only question there is whether it’s considered palatable to *temporarily* break GHC < 9.12 on RISC‐V, GHC ≥ 9.4 on SPARC, and all GHCs targeting more obscure architectures. I opened this to bump everything at once as a starting point, to leave that call to the Haskell maintainers. But I would personally prefer that route, as it avoids bringing `staging` into the critical chain of work that is already essentially complete.
