From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsUnfree: init
Date: Mon, 29 Sep 2025 15:27:26 +0000
Message-ID: <435082.c3347645284@nixpkgs.nixlore.dev>
In-Reply-To: <435082@nixpkgs.nixlore.dev>
References: <435082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435082#issuecomment-3347645284
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther I do agree that from a strict perspective this sort of thing is somewhat out of place. Just like lib/pkgsUnfree/pkgsStatic/pkgsCUDA/pkgsi686Linux/config/__splicedPackages/callPackage/etc all being in the top-level isn't quite right. The reality is that we do have them. I'd be happy to have all of these things more organized (i believe this was the intention of the "packages" top-level in flakes, to separate this stuff) and move all of them into whatever place they should be in. Having another one doesn't make that job much easier/harder at this point.

Until then, this provides a marked improvement and UX over the current state. This isn't a flakes/non-flakes issue. Either way you would have to either go write Nix import+configuration statements somewhere, or rely upon impure eval's action-at-a-distance with env vars or files.

> Free software is our priority, but we also support our users' needs to use non-free software, when practical.

It comes down to a tradeoff in usability. I would never suggest we should turn on non-free by default - we should prioritize free software - but this is an opt-in mechanism that makes sense to me. This is an annoyance that comes up often as beginners try to use some software; this is part of our "learning cliff" that makes it much harder to use the overall system, especially when they are still learning. Considering that we have other similar non-compliant/lazy/redundant package sets, how often this comes up, and how much it would improve the UX, I think it would be a good addition that would be quite practical.
