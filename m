From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: fix overflowing `fromHexString` tests and example
Date: Sat, 16 Aug 2025 01:15:11 +0000
Message-ID: <433710.c3193096748@nixpkgs.nixlore.dev>
In-Reply-To: <433710@nixpkgs.nixlore.dev>
References: <433710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433710#issuecomment-3193096748
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And what is this new lib.network? It doesn't seem to be used anywhere in Nixpkgs, and it's the only thing that depends on fromHexString.

It seems like it’s used in the Akkoma module and [in a few out‐of‐tree repos](https://github.com/search?q=%22lib.network.ipv6%22+language%3Anix&type=code), and I don’t see any immediate issues with its interface or implementation. So I think there’s no reason to drop it – it’s providing value to people and not causing any harm.

`fromHexString` itself is [surprisingly popular already](https://github.com/search?q=fromHexString+language%3Anix&type=code). So deprecation/removal is probably not the way. It seems like the callers stick to a sensible `(0x)?[0-9A-Fa-f]+` format, so I think that we can follow up after this PR to add a warning for such inputs, and turn them into a `throw` after a release cycle or so. I won’t put that in this PR, since it wouldn’t be suitable for backport.

> Network library that was planned to be implemented as part of the "google summer of code" project. But after implementation I didn't see much activity in pull-requests (no reviews, suggestions, etc), and probably no one really needed it, so it wasn't fully merged and finished.
> 
> This happened because of some "political" nixpkgs stuff (that I haven't tried to understand), after which my mentor left the nixpkgs community.
> 
> P.S. My bad for not fixing blocking threads in cherry-picked commit. I'll take this as a lesson.

Sorry if you didn’t have a great GSoC experience, and sorry if I came off as a little cranky here! It’s a failure of review processes on our side more than anything; just a matter of figuring out how we can ensure `fromHexString` behaves sensibly now that people are relying on it. Thankfully I think we can restrict it to a sensible input format and it shouldn’t be too bad a compatibility break. Thanks for your contributions, and it does seem like there are people benefiting from the IPv6 interface you added, including in NixOS itself.
