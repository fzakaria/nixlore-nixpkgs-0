From: "dyegoaurelio" <dyegoaurelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Thu, 15 Jan 2026 20:26:18 +0000
Message-ID: <480395.rc2695844191@nixpkgs.nixlore.dev>
In-Reply-To: <480395.rc2695812537@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.rc2695812537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2695844191
X-GitHub-Login: dyegoaurelio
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

I considered it as well, but since I saw a few other places using `Promise.all` I thought it was fine.

Just added 50 as limit.
