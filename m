From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script: convert to ES modules
Date: Tue, 01 Sep 2026 01:52:59 +0000
Message-ID: <558135.rc3900063023@nixpkgs.nixlore.dev>
In-Reply-To: <558135.rc3899951818@nixpkgs.nixlore.dev>
References: <558135@nixpkgs.nixlore.dev> <558135.rc3899951818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558135#discussion_r3900063023
X-GitHub-Login: mdaniels5757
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

That's because the workflow file was from master but the script was from release-26.05 (and hadn't been backported)
