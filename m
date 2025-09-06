From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Sat, 06 Sep 2025 13:43:54 +0000
Message-ID: <439258.c3262195993@nixpkgs.nixlore.dev>
In-Reply-To: <439258@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3262195993
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The risk is also that these old binaries randomly stop working as happened with ppc64le, so a solution for getting fresh-ish binaries would be great. (Amjoseph determined that re-using other distribution's underexplained binaries is not an option since GHC is not sufficiently relocatable and patching in the /nix/store paths was not always feasible. However, this may have changed since.)

Yeah, I mean – I’d like to see everything fully bootstrapped from source, ideally. I’d just also like clean separation of “ancient versions for bootstrap paths” and “fully‐supported members of the main package set”. Unfortunately, my understanding is that a fresh fully‐bootstrapped GHC build has never been accomplished and that it’s unclear what the path to making it work would even be. My guess is that it would involve a reasonably competent Haskell implementation in a language that already has a reasonable bootstrapping path, but it seemed like getting Hugs to work was too much, and what Haskeller is going to willingly write a compiler in a normie language?

The other nice thing about a second‐sourced implementation of a reasonably modern version of a language is that you can skip the “compile 20 versions in a row” nonsense and jump to the latest compiler reasonably quickly. But it doesn’t seem to me like this will happen any time soon, so practical concerns dominate, and using existing bindists or creating them when they don’t exist sounds like the right medium‐term path to me.

I assume the plan is that if bindists bitrot you can just do the same thing you’d do for cross but for native and treat them as another set of “GHC bootstrap tools”, possibly even bumping them semi‐regularly like we do the existing bootstrap tarballs?
