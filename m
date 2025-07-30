From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc928Bindist: produce bindist for loongarch64-linux
Date: Wed, 30 Jul 2025 11:23:28 +0000
Message-ID: <429571.c3135872656@nixpkgs.nixlore.dev>
In-Reply-To: <429571@nixpkgs.nixlore.dev>
References: <429571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429571#issuecomment-3135872656
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It's a very unfortunate situation that support only got added in >= 9.6 which doesn't have make, so we apparently do need to backport it if we want longaarch64-linux.

Yes, that's correct. Upstream is preparing a [MR](https://gitlab.haskell.org/ghc/ghc/-/merge_requests/11444) to fix cross-build for Hadrian, but it looks like there’s still quite a lot of work to be done.

>The bindists should go into their own namespace instead of being interleaved with the existing compilers. I'm happy to implement that myself.

That’s great to hear — thanks for taking it on!

> I'm happy to help with the steps here since I'm probably a lot more familiar with the moving parts than you. I'm also interested in the background behind this, i.e. what is this for and what other things do you have planned?

Thanks! I’m new to GHC and its Hadrian build system, so your help would be greatly appreciated. At the moment, I’m trying to use the tarball to bootstrap, but it’s proving more challenging than I expected. Here’s the commit I’m working with: https://github.com/Moraxyc/nixpkgs/commit/008f06729f57fc5c69cb4f83a25bfdf0481a85b7

> Do you know whether GHC upstream has any plans to release LoongArch bindists? How have they bootstrapped it ?

This is the tracking issue for ghc on loongarch64-linux: https://gitlab.haskell.org/ghc/ghc/-/issues/25868. Unfortunately, upstream doesn’t currently have plans to release LoongArch bindists. For now, the relevant work is essentially being handled by each distribution itself.

---

https://github.com/loongson-community/nixpkgs/issues/1
Here are some of our efforts to bring ghc to loongarch64-linux (discussed in Chinese), I'm glad to see you're interested! If there's anything I can help you with, please let me know!
