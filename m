From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc966: bootstrap natively on riscv64-linux
Date: Sat, 18 Jul 2026 10:05:19 +0000
Message-ID: <541587.c5010853794@nixpkgs.nixlore.dev>
In-Reply-To: <541587@nixpkgs.nixlore.dev>
References: <541587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541587#issuecomment-5010853794
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @wolfgangwalther 

You're right, the Debian GHC is only used to bootstrap, which is exactly why I added it. I've just rebased onto haskell-updates. One clarification though: moving to 9.12 does not remove the need for this bindist (Sorry, that's my mistake). [GHC 9.12.1](https://www.haskell.org/ghc/blog/20241216-ghc-9.12.1-released.html) added RISCV support with a native NCG, but a bootstrap compiler is still required. And on the Debian side there is currently no 9.12.x [available](https://tracker.debian.org/pkg/ghc).

PS: worth noting that 9.14.1 adds initial native code generator support for [LoongArch](https://www.haskell.org/ghc/blog/20251219-ghc-9.14.1-released.html)

Best Regards
