From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ghc: 9.8.4 -> 9.10.3; Stackage LTS: 23.27 -> 24.9
Date: Fri, 12 Sep 2025 01:42:15 +0000
Message-ID: <429810.c3283331475@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810#issuecomment-3283331475
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> stackage-nightly: We discussed introducing a second overlay to use stackage LTS for all older GHCs and stackage nightly for all newer GHCs. This would require a bit more logic and a second/third override file but could ideally ease the burden of major version bumps and could help us to be a better breakage canary for the ecosystem. (okay, that’s a euphemism for pain. 😆). Further we were thinking about generating a dashboard from nixpkgs data which would facilitate this canary function at some point we could even over hackage maintainers a subscription function because we might be better suited than anyone else in the ecosystem to tell them the state of their package.

I still wonder if the best option isn't the other way around, having our package set be the source of truth and all nightly work happening here. Otherwise there'll constantly be bumps on stackage-nightly, bumps on nixpkgs-nightly and upstreaming the later to the former with all the duplication and overhead involved of having a `nixpkgs -> stackage -> hackage` upstreaming chain.
It sounds feasible to me to grab the `haskell.packages.ghcXY` attribute and spit out whatever format stackage's .yaml expects.

The main issue I see at a glance is that stackage doesn't allow patching (or source-overriding) packages whereas we heavily rely on that.
But maybe they could be persuaded to add support since it'd give them thousands of extra building packages and more maintainers?
