From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Thu, 15 Jan 2026 20:14:26 +0000
Message-ID: <480395.rc2695812537@nixpkgs.nixlore.dev>
In-Reply-To: <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2695812537
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -53,6 +55,57 @@ jobs:
> [...]
> +              basehead: `${targetSha}...${mergedSha}`,
> +            })
> +
> +            // Filter commits that modified ci/pinned.json
> +            const commitsModifyingPinned = (
> +              await Promise.all(
> +                comparison.data.commits.map(async (commit) => {
> +                  const commitDetails = await github.rest.repos.getCommit({

Doing an API call per-commit concurrently has the potential to impact ratelimits, especially if a large PR accidentally touched `ci/pinned.json`.

We have a general ratelimit/reservoir solution in `ci/github-script`, we can reference examples of how we typically checkout and import that elsewhere.

[I can see](https://docs.github.com/en/rest/commits/commits) the REST API doesn't have a way to get the commit & files in a single request. A single (or at least fewer) requests is possible with graphql, but currently we can't have pagination if we use it: https://github.com/actions/github-script/issues/309

---


Another cheaty way we can avoid dealing with ratelimits here is to do a sanity check on the commit count before working. If a PR touching `ci/pinned.json` has an unreasonable number of commits, that's reason enough to block it.

On reflection, this is my preferred approach for such an occasional part of our CI.

---

EDIT: even with a sanity check, repeated (force) pushes to a `ci/pinned` PR could still start to impact ratelimits if we don't use our reservoir. Not sure how important this is in practice. At a minimum we could add the "print ratelimit before and after" step we use elsewhere where accessing the reservoir is impractical.
