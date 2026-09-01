From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script: convert to ES modules
Date: Tue, 01 Sep 2026 01:53:40 +0000
Message-ID: <558135.rc3900066671@nixpkgs.nixlore.dev>
In-Reply-To: <558135.rc3899951818@nixpkgs.nixlore.dev>
References: <558135@nixpkgs.nixlore.dev> <558135.rc3899951818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558135#discussion_r3900066671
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

In the run I looked at, the yaml workflows were from a55ad95d36664d0b3d89d003ce51cb49ef571986, while `trusted` was checked out from 4fe8d47aa820699cac250de9e9f5b34a6dff7393. Therefore I suspect this was a classic de-sync issue.
