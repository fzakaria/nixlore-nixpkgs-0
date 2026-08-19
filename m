From: "cethien" <cethien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pokemmo-installer: broken / outdated
Date: Wed, 19 Aug 2026 18:21:01 +0000
Message-ID: <554057.c5346268782@nixpkgs.nixlore.dev>
In-Reply-To: <554057@nixpkgs.nixlore.dev>
References: <554057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554057#issuecomment-5346268782
X-GitHub-Login: cethien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @kira-bruneau 
 
> Thanks for reporting this @cethien! I've been making sure every once in a while that the game still runs, but I haven't been actively playing it, so I didn't catch this.

from what i puzzeld, that change happened start of this month so its fresh. happens. also the package itself builds so makes sense that CI didnt catch that.

> Hmm worst case scenario, maybe now we'll have to use something like `buildFHSEnv`. It does look like the binary it's trying to launch is a bundled version of the game with GraalVM Runtime Environment 25.0.4+7.
> 
> I wonder if we could hook in our own version of JRE instead somehow? If not we can always fallback on `buildFHSEnv`.

this is honestly way out of my scope i know about packaging, the gradle part was also due to me daddling in gradle a while, copying the example in the docs, changing up a bit and a bit help of google AI mode on the dependencies. 

> Fixing this isn't a priority for me right now, but I will be happy to review anything you come up with [@cethien](https://github.com/cethien)! Hopefully you'd be willing to become a maintainer of this too so we can get more eyes on this.

no biggie the flatpak works. about the maintainer part: its propably a no, pokemmo is more a on-off every few month for a few days. just happened that it broke and i kinda happen to have nothing to do so investigated a bit.

> Oh one thing to note, if we do want to switch to using `pokemmo-launcher` directly, we should ensure that the wrapper creates & runs inside of `${XDG_DATA_HOME:-$HOME/.local/share}/pokemmo` for backwards compatibility with the `pokemmo-installer`.
> 
> Or potentially also auto-migrate to using the new XDG state dir standard: `${XDG_STATE_HOME:-$HOME/.local/state}/pokemmo`
> 
> https://specifications.freedesktop.org/basedir/latest

propably a good idea. doubt they changed the internals of where stuff gets saved
