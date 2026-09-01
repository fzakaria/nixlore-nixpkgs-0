From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script: convert to ES modules
Date: Tue, 01 Sep 2026 01:59:32 +0000
Message-ID: <558135.rc3900098020@nixpkgs.nixlore.dev>
In-Reply-To: <558135.rc3899951818@nixpkgs.nixlore.dev>
References: <558135@nixpkgs.nixlore.dev> <558135.rc3899951818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558135#discussion_r3900098020
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -375,7 +375,8 @@ jobs:
>          with:
>            github-token: ${{ steps.app-token.outputs.token || github.token }}
>            script: |
> -            require('./nixpkgs/trusted/ci/github-script/check-target-branch.ts')({
> +            const { checkTargetBranch } = await import('${{ github.workspace }}/nixpkgs/trusted/ci/github-script/check-target-branch.ts')
> +            await checkTargetBranch({

> workflow file was from master
> script from release-26.05

Well spotted. That makes sense; `pull_request_target` workflows always come from the default branch.

This makes me suspect that we should be using `master` for `trusted` CI files in all cases, rather than using the actual target base branch.

EDIT: perhaps `GITHUB_WORKFLOW_SHA` would work well.
