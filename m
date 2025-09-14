From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Sun, 14 Sep 2025 18:36:16 +0000
Message-ID: <440410.c3289765353@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3289765353
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It saves some contortions around https://github.com/NixOS/nixpkgs/blob/7201db431d05efb6df0b0ff40cdcae6e419b940d/pkgs/development/compilers/ghc/common-llvm-patches.nix#L29-L43 that cannot even be tested because of bugs in 9.6.3 that are fixed in 9.6.7 that prevent the test cross‐compiler build from succeeding, and reduces the amount of validation required for https://github.com/NixOS/nixpkgs/pull/440976.

IMO avoiding `forceLlvmCodegenBackend` in Nixpkgs is a bonus, since it feels like a bit of a hack to me, and is indeed to work around bugs in 9.6.3; “this compiler version has bugs we need to work around” doesn’t feel like a good reason to keep one to me.

I think “doesn’t seem urgent” is not a good reason by itself to not drop compilers per the declared policy, since it inevitably causes some maintenance burden, some of which is falling on me here (indirectly from LLVM maintenance in the first place…).
