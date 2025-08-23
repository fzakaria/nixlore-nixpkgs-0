From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/{merge-group,pr}: improve "no PR failures" handling
Date: Sat, 23 Aug 2025 22:20:34 +0000
Message-ID: <435929.rc2296350120@nixpkgs.nixlore.dev>
In-Reply-To: <435929.rc2294819419@nixpkgs.nixlore.dev>
References: <435929@nixpkgs.nixlore.dev> <435929.rc2294819419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435929#discussion_r2296350120
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -119,26 +120,33 @@ jobs:
> [...]
>        mergedSha: ${{ needs.prepare.outputs.mergedSha }}
>  
> -  # This job's only purpose is to serve as a target for the "Required Status Checks" branch ruleset.
> +  # This job's only purpose is to create the target for the "Required Status Checks" branch ruleset.
>    # It "needs" all the jobs that should block merging a PR.
> -  # If they pass, it is skipped — which counts as "success" for purposes of the branch ruleset.
> -  # However, if any of them fail, this job will also fail — thus blocking the branch ruleset.
>    no-pr-failures:

> I went with `unlock` now, WDYT?

We could bikeshed this all day, but I think that's fine.

It's clearly distinct from `no PR failures` and it's also uninteresting so it won't draw undue attention.
