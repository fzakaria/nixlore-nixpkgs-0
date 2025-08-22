From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/{merge-group,pr}: improve "no PR failures" handling
Date: Fri, 22 Aug 2025 21:37:31 +0000
Message-ID: <435929.rc2294794782@nixpkgs.nixlore.dev>
In-Reply-To: <435929.patch.5ff32763b233@nixpkgs.nixlore.dev>
References: <435929@nixpkgs.nixlore.dev> <435929.patch.5ff32763b233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435929#discussion_r2294794782
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
> @@ -15,19 +15,30 @@ jobs:
> [...]
>  
> -  # This job's only purpose is to serve as a target for the "Required Status Checks" branch ruleset.
> +  # This job's only purpose is to create the target for the "Required Status Checks" branch ruleset.
>    # It "needs" all the jobs that should block the Merge Queue.
> -  # If they pass, it is skipped — which counts as "success" for purposes of the branch ruleset.
> -  # However, if any of them fail, this job will also fail — thus blocking the branch ruleset.
>    no-pr-failures:
> +    if: github.event_name != 'pull_request'

Q: github state the default `if` is `success()`

Does this imply that we should do `github.event_name != 'pull_request' && success()`?

EDIT: I'm not sure why I assumed this. I thought I read it somewhere, but I can't see it mentioned at https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#jobsjob_idif
