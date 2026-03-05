From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/test: run when more files are changed
Date: Thu, 05 Mar 2026 15:41:13 +0000
Message-ID: <495619.rc2890792718@nixpkgs.nixlore.dev>
In-Reply-To: <495619.patch.26ebf88a7d17@nixpkgs.nixlore.dev>
References: <495619@nixpkgs.nixlore.dev> <495619.patch.26ebf88a7d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495619#discussion_r2890792718
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -55,10 +55,15 @@ jobs:
> [...]
> +              '.github/workflows/check.yml',
>                '.github/workflows/eval.yml',
>                '.github/workflows/lint.yml',
>                '.github/workflows/merge-group.yml',
>                '.github/workflows/test.yml',
> +              'ci/github-script/supportedSystems.js',
> +              'ci/supportedBranches.js',
> +              'pkgs/top-level/release-supported-systems.json',

IIUC, this file is fetched from the target branch, so changing it on the PR branch doesn't affect the test workflow.

https://github.com/NixOS/nixpkgs/blob/954e9a9127b88c528b232c48142345c8d845951a/ci/github-script/supportedSystems.js#L5-L6

Unless the test workflow handles that differently and treats the PR branch as the "trusted" target?

AFAICT, `test.yml` is using the normal `prepare.js` process to define `targetSha`:

https://github.com/NixOS/nixpkgs/blob/954e9a9127b88c528b232c48142345c8d845951a/.github/workflows/test.yml#L20

I do agree it'd be intuitive for the test workflow to use the PR branch's supported systems.
