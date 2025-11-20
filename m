From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git.hq.sig7.se blocks connections due to overly strict rate limits
Date: Thu, 20 Nov 2025 10:47:01 +0000
Message-ID: <463147.c3557247575@nixpkgs.nixlore.dev>
In-Reply-To: <463147@nixpkgs.nixlore.dev>
References: <463147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463147#issuecomment-3557247575
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm talking strictly about GHA. If they block GHA (in its entirety, which I doubt they actually do!), you won't even make it past Eval in a PR to update the package, so Hydra doesn't even come into play.

I actually doubt that Hydra is "abusing" that upstream in any way. Once the source is cached, it won't request anything anymore, I believe.

> Because GHA, as shown in [this log from upstream](https://git.hq.sig7.se/github-actions-checkout.txt), seems to check out way more than what you describe.
> Of course that might very well be from other distros and projects, but that doesn't change anything from upstreams pov.

The log certainly shows somebody else checking out the repo with `actions/checkout` (because of the `github-actions-checkout` user agent), not Nixpkgs' Eval. But they say they block on the firewall level, so they'd block GHA's IP addresses, I assume - so this should actually block *our* usecase as well.
