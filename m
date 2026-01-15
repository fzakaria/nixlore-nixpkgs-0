From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Thu, 15 Jan 2026 19:52:09 +0000
Message-ID: <480395.rc2695743434@nixpkgs.nixlore.dev>
In-Reply-To: <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2695743434
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -53,6 +55,57 @@ jobs:
> [...]
> +        uses: actions/github-script@ed597411d8f924073f98dfc5c65a23a2325f34cd # v8.0.0
> +        env:
> +          TARGET_SHA: ${{ inputs.targetSha }}
> +          MERGED_SHA: ${{ inputs.mergedSha }}
> +        with:
> +          script: |
> +            const targetSha = process.env.TARGET_SHA
> +            const mergedSha = process.env.MERGED_SHA

Turns out we actually want the `headSha` not the `mergedSha` in this instance.

1. If we include the merge commit in our array, then we will always run into "multiple commits" issues, the author's commit and github's merge commit.
   See https://github.com/NixOS/nixpkgs/actions/runs/21044001823/job/60513284413?pr=480436#step:4:56 for example
2. If we fail to spot a difference that only shows up in the merge commit, I _think_ that's ok. I may be missing an edge-case here, but I believe the combination of this job only being run when the overall diff touches `ci/pinned` and this step asserting that exactly one commit touches `ci/pinned` means we don't need to consider the merge commit here.
