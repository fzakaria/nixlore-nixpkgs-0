From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc924Binary: drop
Date: Sun, 07 Sep 2025 18:03:17 +0000
Message-ID: <440976.c3263943548@nixpkgs.nixlore.dev>
In-Reply-To: <440976@nixpkgs.nixlore.dev>
References: <440976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440976#issuecomment-3263943548
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure if I fully know it either, but my understanding is:

* GHC 9.4.8 is the last GHC we can cross‐compile, for now. So we have no way of producing a GHC > 9.4.8 binary with a `hostPlatform` that we don’t already have a GHC for.

* We can, in fact, cross‐compile GHC 9.4.8: I built an unregisterized GHC 9.4.8 that ran on RISC‐V while testing my recent changes, and that would at least try to compile programs via the C backend. (I did not set up enough binfmt machinery to confirm that it could, in fact, compile those programs, or that the compiled programs would run.)

* For newer architectures like RISC‐V and LoongArch64, you’d need to either accept an unregisterized via‐C thing, or you’d need to backport proper support for the architecture to 9.4.8. ARM and PowerPC shouldn’t have this problem, as they were presumably reasonably well‐supported even in 9.4.8, with PowerPC even having a native code generator.

* So, we can get Hydra to cross‐compile (a static build of?) GHC 9.4.8 for a prospective new platform, in the same way that Hydra will cross‐compile the `stdenv` bootstrap tools for such architectures.

* Then we can do the same dance of getting the infra team to upload that to tarballs.nixos.org, and package it up as a native binary package for the architecture. (See e.g. https://github.com/NixOS/nixpkgs/pull/419955 and https://github.com/NixOS/nixpkgs/pull/423133.)

* Now we have a `ghc948Binary` package for the platform. As long as we can construct a bootstrap chain from a GHC version back to that, it can be built natively on the platform.

This means that if we care about supporting a GHC version on a platform, and its bootstrap uses `ghc963Binary` and we don’t have a source‐based `ghc963` any more, then we have a problem, and would need to diverge and construct an alternative bootstrap path.

IMO, given 9.4.8’s unique status at present, it makes sense to prefer it for bootstrap paths. Whether that should be by using the source‐based `ghc948` or by packaging a `ghc948Binary` in preference to a `ghc963Binary`, I don’t know.

I don’t even use any of this stuff…
