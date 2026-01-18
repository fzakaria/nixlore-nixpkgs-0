From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Sun, 18 Jan 2026 22:10:01 +0000
Message-ID: <480395.rc2702764499@nixpkgs.nixlore.dev>
In-Reply-To: <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2702764499
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -53,6 +59,69 @@ jobs:
> [...]
> +                comparison.data.commits.map(async (commit) => {
> +                  const commitDetails = await github.rest.repos.getCommit({
> +                    ...context.repo,
> +                    ref: commit.sha,
> +                  })
> +                  const modifiesPinned = commitDetails.data.files?.some(
> +                    (file) => file.filename === "ci/pinned.json"
> +                  )

Much cleaner than the `grep` from the initial impl!
