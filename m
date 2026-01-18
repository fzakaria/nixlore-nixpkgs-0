From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Sun, 18 Jan 2026 22:05:16 +0000
Message-ID: <480395.rc2702761266@nixpkgs.nixlore.dev>
In-Reply-To: <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2702761266
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -53,6 +59,69 @@ jobs:
> [...]
> +              core.setFailed('Error: Both targetSha and headSha inputs are required when testVersions is true.')
> +              return
> +            }
> +
> +            // Compare the two commits to get the list of commits in between
> +            const comparison = await github.rest.repos.compareCommitsWithBasehead({
> +              ...context.repo,
> +              basehead: `${targetSha}...${headSha}`,

I'm a little rusty on my `..` vs `...` and also unsure whether this API supports `^` syntax (or if that even works for the _2nd_ parent of `mergedSha`)

I'm wondering if we can avoid needing to know `headSha` by using something like `target..merged` or `target...merged^`?
