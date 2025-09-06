From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Sat, 06 Sep 2025 10:24:31 +0000
Message-ID: <439258.c3261775317@nixpkgs.nixlore.dev>
In-Reply-To: <439258@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3261775317
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can try `pkgsCross.ppc64-elfv1.haskell.compiler.ghc84` and see how far it gets.

`ghc94`, not `ghc98`. Starting with GHC 9.6, the build system does no longer allow cross compiling GHC (though this may get fixed [eventually](https://gitlab.haskell.org/ghc/ghc/-/merge_requests/11444)).

The big question for you is of course whether the result can actually be used on power, testing the build can be done by almost anyone. We were successful with riscv64-linux in the past.

> I am sympathetic to source‐based bootstrapping concerns, but in this case I believe that nobody has ever compiled a GHC that can’t eventually be traced to some unexplained binary from the 90s, so IMO the version proliferation here is not worth tracing back to a slightly older binary

The risk is also that these old binaries randomly stop working as happened with ppc64le, so a solution for getting fresh-ish binaries would be great. (Amjoseph determined that re-using other distribution's underexplained binaries is not an option since GHC is not sufficiently relocatable and patching in the /nix/store paths was not always feasible. However, this may have changed since.)
