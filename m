From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Thu, 15 Jan 2026 20:27:33 +0000
Message-ID: <480395.rc2695847872@nixpkgs.nixlore.dev>
In-Reply-To: <480395.rc2695812537@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.rc2695812537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2695847872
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

Just circling back on this; if we have a hard limit on how many commits a `ci/pinned` PR can have, then we also don't need graphql pagination. So if desired, we could go down that route to craft a more bespoke request.

I'm totally not asking you to do that; graphql _can_ be a pain sometimes. But we have the option now we don't need pagination.
