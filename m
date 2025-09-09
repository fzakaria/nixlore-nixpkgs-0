From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Tue, 09 Sep 2025 10:05:41 +0000
Message-ID: <441204.c3269921931@nixpkgs.nixlore.dev>
In-Reply-To: <441204@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#issuecomment-3269921931
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, “is there any automated process for unexcluding a package?” was going to be one of my next questions. Though I question how useful it is to spend build resources on building the same dead things over and over.

I guess that script could be written to check the hackage API first and only rebuild a package when it had a recent update.

> You could look at it another way: if there are packages that we don’t consider “dead” that depend on other packages that we consider “dead and broken”, then it’s more likely that those “dead and broken” packages are broken because of a problem on our end, since other people are still using them (at least more recently than would count as “dead”). Thus we could exclude those packages from exclusion. OTOH, the fact that they’re broken in Nixpkgs is an indicator that Nixpkgs users don’t care about it, but it feels worth mentioning since you’re using Hackage releases as part of the metric to begin with. The more aggressive you make the timeline for being “dead”, the more this makes sense, I think.

I see your point. I think that just means that we should make it rather easy / obvious for the user what to do when they hit such a package.

I think we should:
- Set these packages to `null` without aliases.
- Add a `throw` alias for them, when these are enabled. The message would tell the user that this package first needs to be included, before they can use it.
- Add a script to automatically unexclude packages when they were updated.

I think we can keep things simple and keep the unbreak.nu script as is. Just adding an "unexclude" step to the new script to remove things when they had been updated should work out fine. These would become "not broken" at first. If they pass in hydra, all good. If they fail to build, they will be marked broken at the end of the next cycle.

With these mechanisms in place, I think we can be very aggressive with removal.

Although we'll have to consider that we might have marked some packages as broken, because they are *on the default GHC version*. We do have older versions in tree, though. Packages might build fine there and be used downstream that way by explicitly unbreaking them. I'd argue that this is likely not a problem, though:
- With the dropping of many older GHC versions, this becomes less of a thing.
- We only guarantee the package set to build on the default version anyway. Everything else is unsupported.
- We'd actually want bugfixes to be upstreamed to us and not just used as overlays - so this actually creates incentive to do so, I'd say.
