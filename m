From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sat, 06 Sep 2025 21:33:11 +0000
Message-ID: <440271.c3263233727@nixpkgs.nixlore.dev>
In-Reply-To: <440271@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#issuecomment-3263233727
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve split this up in the way that makes sense to me: this PR is low‐rebuilds, removes all the dependencies on old LLVMs, keeps GHC 9.4.8 working on AArch64, and can target `master`, at the expense of temporarily breaking the LLVM backend for the source builds. The mass‐rebuilding patches to fix that have been split off into https://github.com/NixOS/nixpkgs/pull/440774.

We can still merge both of these to `staging` if we prefer not to regress this on `master`, but I figure that it’s rare enough to cross‐compile Haskell code for non‐AArch64 architectures that nobody will miss it for a couple weeks; presumably it’s not time‐critical to create cross‐compiled bootstrap bindists. Maybe cross to 32‐bit ARM sees some use? But there’s not much of that on phones or anything any more…

I did not re‐test the GHC 9.4.8 bootstrap on AArch64 for the LLVM 20 bump. It would be greatly appreciated if someone could repeat the verification procedure I gave in the commit/PR message. Otherwise I’ll try to get to it tomorrow.
