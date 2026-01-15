From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Thu, 15 Jan 2026 18:46:05 +0000
Message-ID: <480395.rc2695555449@nixpkgs.nixlore.dev>
In-Reply-To: <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2695555449
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -53,6 +55,56 @@ jobs:
> [...]
> +            const targetSha = process.env.TARGET_SHA
> +            const mergedSha = process.env.MERGED_SHA
> +
> +            // Compare the two commits to get the list of commits in between
> +            const comparison = await github.rest.repos.compareCommitsWithBasehead({
> +              ...context.repo,
> +              basehead: `${targetSha}...${mergedSha}`
> +            })

Ah this is a cleaner solution than what I drafted in https://github.com/NixOS/nixpkgs/pull/480395#issuecomment-3756333870
