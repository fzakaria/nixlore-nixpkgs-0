From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval: fail on asserts when generating attrpaths
Date: Wed, 23 Jul 2025 20:39:14 +0000
Message-ID: <426629.rc2226631926@nixpkgs.nixlore.dev>
In-Reply-To: <426629.rc2224612254@nixpkgs.nixlore.dev>
References: <426629@nixpkgs.nixlore.dev> <426629.rc2224612254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426629#discussion_r2226631926
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -113,14 +113,6 @@ with pkgs;
> [...]
> -  ### Evaluating the entire Nixpkgs naively will fail, make failure fast
> -  AAAAAASomeThingsFailToEvaluate = throw ''
> -    Please be informed that this pseudo-package is not the only part
> -    of Nixpkgs that fails to evaluate. You should not evaluate
> -    entire Nixpkgs without some special measures to handle failing
> -    packages, like using pkgs/top-level/release-attrpaths-superset.nix.
> -  '';
> -

> Doesn’t a licence or platform check failing count as an eval failure, though?

No, that's not an eval failure for me. That's part of `meta.available`. *One* channel to report this is via `throw`, but only the user-facing one. The CI-facing channel is to just filter those out. Thus, not a failure.

> And isn’t recursing into non‐recursed‐on‐Hydra package sets still going to turn up failures this doesn’t check?

That's precisely what I meant with:

> that doesn't mean we actually test this in CI of course, so there surely are plenty of eval errors still. But they are not "OK".

The difference is that previously there were eval errors that were *expected*, aka *on purpose*. For example assertions in the linux kernel etc, or the various throws that we moved elsewhere in many PRs.


> I’d probably just ignore them for rebuilds, as now. The rebuild label is mostly useful for Hydra decisions.

Yes, that's the goal. My question wasn't meant as "how *should* we count them?", but as "how can we *actually do it*?".

We only get back a big list of attribute + out paths. If the out path is different from before/after, it's a rebuild. But we don't have any logic to count *some* of these for labeling, but not others. And this logic would need to depend on whether any of the attribute's parents is a non-recursed-into package set. This information is just not available, after eval.
