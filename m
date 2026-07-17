From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc966: bootstrap natively on riscv64-linux
Date: Fri, 17 Jul 2026 20:48:51 +0000
Message-ID: <541587.c5007351243@nixpkgs.nixlore.dev>
In-Reply-To: <541587@nixpkgs.nixlore.dev>
References: <541587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541587#issuecomment-5007351243
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why can this not add a riscv64-linux source to the existing `ghc966DebianBinary`? Why does it need a new bindist?

Hi,
For several reasons, but the first one is consistency with the current GHC: using the same version as the nixpkgs default avoids as many problems as possible with the applications already validated against 9.10.3.
As for why Debian: it provides this riscv64 deb, and that's where I saw you had taken this approach for 9.6.6, so I did the same for the newer version, which unblocked several issues on riscv. 9.12 brings a native riscv64 code generator, so it no longer needs LLVM* though upstream still ships no riscv64 bindist, so a Debian deb is still needed to bootstrap it.
But I’m not at all opposed to switching to 9.6.6 if you want.

Best Regards
