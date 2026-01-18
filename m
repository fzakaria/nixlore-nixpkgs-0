From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Sun, 18 Jan 2026 22:08:56 +0000
Message-ID: <480395.rc2702763734@nixpkgs.nixlore.dev>
In-Reply-To: <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2702763734
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -53,6 +59,69 @@ jobs:
> [...]
> +              return
> +            }
> +
> +            // Filter commits that modified ci/pinned.json
> +            const commitsModifyingPinned = (
> +              await Promise.all(
> +                comparison.data.commits.map(async (commit) => {
> +                  const commitDetails = await github.rest.repos.getCommit({

Elsewhere, when we make a significant number of requests without using our reservoir system, we typically log ratelimits before and after:
https://github.com/NixOS/nixpkgs/blob/a8c5ec8ce3df38d843cc721812ee696a45d0cf89/.github/workflows/bot.yml#L71-L74

I think we should do that in this job, too
