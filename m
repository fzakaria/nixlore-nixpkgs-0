From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc928Bindist: produce bindist for loongarch64-linux
Date: Wed, 30 Jul 2025 11:01:27 +0000
Message-ID: <429571.c3135812344@nixpkgs.nixlore.dev>
In-Reply-To: <429571@nixpkgs.nixlore.dev>
References: <429571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429571#issuecomment-3135812344
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for getting the ball rolling on this.

1. The loongarch64 change should be split out and belongs in a separate PR. It's a very unfortunate situation that support only got added in >= 9.6 which doesn't have make, so we apparently do need to backport it if we want longaarch64-linux. In any case, this will require some discussion and careful review of the backport.
2. The bindists should go into their own namespace instead of being interleaved with the existing compilers. I'm happy to implement that myself.
3. We should make the change consistent and add support for building bindists to 8.10.7 and the hadrian compilers as well. This shouldn't be very difficult.
4. We should attempt to get the bindists down to zero references (i.e. `allowedReferences = [ ]`). This will be important for bootstrapping other GHCs since we'd have totally different paths in different nixpkgs revisions.
5. Most importantly, we need some sort of test (e.g. under `pkgs/test`) that verifies that the bindists we produce can actually be reused by us to compile Haskell.
6. We should figure out CI, i.e. what bindists to actually build and test. We should start small since bindists mean a lot of sort of redundant data gets put into the space. I think a good candidate would be cross compiling the riscv64-linux bindist which can be done from GHC 9.4.8.

I'm happy to help with the steps here since I'm probably a lot more familiar with the moving parts than you. I'm also interested in the background behind this, i.e. what is this for and what other things do you have planned?

With this, I take it, there is interest for `loongarch64-linux` support for Haskell. I'll add that to `riscv64-linux` which has been requested in the past, and `powerpc64le-linux` which we have working (even though it is pretty unreliable).

Do you know whether GHC upstream has any plans to release LoongArch bindists? How have they bootstrapped it ?
