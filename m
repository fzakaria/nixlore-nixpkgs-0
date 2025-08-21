From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actions/checkout: parallelize checkout of multiple commits on tmpfs
Date: Thu, 21 Aug 2025 11:42:03 +0000
Message-ID: <435526.c3210187551@nixpkgs.nixlore.dev>
In-Reply-To: <435526@nixpkgs.nixlore.dev>
References: <435526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435526#issuecomment-3210187551
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How much memory remains available when we have 3 worktrees checked out on a tmpfs volume? I assume this varies per runner, as they each have different memory capacities?
> 
> In the past, some jobs were running out of memory and using swap. Is this a non-issue now? Would these changes make that more likely to happen again?

Yeah, this is a valid concern. When considering it, we also need to take #435535 into account, which changes it to **4** checkouts of Nixpkgs on RAM for the Eval workflow. One checkout of Nixpkgs is 300 MB for me locally. So, we'd be at 1.2G. Most runners have 16G, so that's not a problem there for almost all workflows. The MacOS runners have only 7G - but we only have a single job there. See https://docs.github.com/en/actions/reference/runners/github-hosted-runners#standard-github-hosted-runners-for-public-repositories.

The Eval workflow is generally the only workflow that would be a problem. In that later PR, I didn't see any problem with Nix 2.30 - in fact, it even became faster. No swapping observed in https://github.com/NixOS/nixpkgs/actions/runs/17124280377/job/48572236799?pr=435535. In fact, even with the 4 checkouts, the available memory was the lowest at 2374 MiB.

Now, that might be different when we update `ci/pinned.json` and run all the other Nix/Lix versions. But that happens so infrequently that even if we were swapping there and taking a minute more or so, it wouldn't be a big concern. I'll still do a test to see - maybe we need to lower the chunkSize a tad for these. Otherwise the performance comparison we do there as well, doesn't make much sense anymore.
