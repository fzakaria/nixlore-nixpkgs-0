From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git.hq.sig7.se blocks connections due to overly strict rate limits
Date: Thu, 20 Nov 2025 10:19:45 +0000
Message-ID: <463147.c3557087050@nixpkgs.nixlore.dev>
In-Reply-To: <463147@nixpkgs.nixlore.dev>
References: <463147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463147#issuecomment-3557087050
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When we are creating and merging PRs, the GitHub CI is evaluating things for all major 4 platforms for every push. So we may pull this repo a few times (like 10) within a short time frame.

This would only happen the first time a source is added or updated, though. On every subsequent push / PR / Eval run, the source will be taken from cache already.

> Would that be literally every push to the whole of nixpkgs, or only for changes in this package or it's dependencies?

Only when the *source* is actually updated.

> If I set meta.hydraPlatforms to an empty list, that would result in no pulls from hydra, but a pull from every individual nix user that wants this package, for every upgrade of this package or one of it's dependencies, correct?
> So that will make it impossible to block, but will probably lead to much more traffic for upstream, the opposite of what they want.

Setting `meta.hydraPlatforms` to an empty list will only work as long as we don't Eval the things that are not built by Hydra - this is something that we'd like to change in the future, though.

> If no other solution can be found, I will mirror the repo and change the pkg src to point there.
> Would that be OK as far as nixpkgs is concerned?

That's certainly discouraged. Maybe *they* can set up a mirror to GitHub for this project? If they sync this mirror on a push-basis, they will not have any requests coming in, because nothing needs to check upstream for an update.

Alternatively, they'll just need to allow GitHub Actions again - if you point them at this explanation and let them know that the requests from GHA are only happening during an update and everything after will be pulled from our cache, maybe that works for them.
