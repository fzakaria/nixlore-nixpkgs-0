From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Fri, 05 Sep 2025 17:14:58 +0000
Message-ID: <439258.c3259182272@nixpkgs.nixlore.dev>
In-Reply-To: <439258@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3259182272
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try `pkgsCross.ppc64-elfv1.haskell.compiler.ghc84` and see how far it gets. Since it has a native code generator, there’s a reasonable chance it’ll even produce a usable GHC that can be used to bootstrap later versions natively. (I suppose you’d probably want to arrange to give it natively‐compiled LLVM tools as a dependency, etc., to shrink the size of the closure that is cross‐compiled, but that’s not required for a proof‐of‐concept.)

(Came here via https://github.com/NixOS/nixpkgs/pull/440271 and can affirm that the idea of keeping all these older GHCs working scares me, especially if LLVM becomes involved. For POWER that shouldn’t matter, but then it doesn’t seem obvious that having this chain in‐tree is worth it for POWER over uploading a cross‐compiled GHC to tarballs.nixos.org or the like. I am sympathetic to source‐based bootstrapping concerns, but in this case I believe that nobody has ever compiled a GHC that can’t eventually be traced to some unexplained binary from the 90s, so IMO the version proliferation here is not worth tracing back to a slightly older binary (and even then, I somewhat prefer the approach used by our in‐tree minimal bootstrap of having separate stripped‐down derivations that do the minimum required to get to the next stage rather than burdening the wider package set). However, I am not a Haskell maintainer, so this is just an unsolicited opinion with no real weight.)
