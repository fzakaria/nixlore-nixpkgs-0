From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/{merge-group,pr}: improve "no PR failures" handling
Date: Fri, 22 Aug 2025 21:23:45 +0000
Message-ID: <435929.rc2294772723@nixpkgs.nixlore.dev>
In-Reply-To: <435929.rc2294422434@nixpkgs.nixlore.dev>
References: <435929@nixpkgs.nixlore.dev> <435929.rc2294422434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435929#discussion_r2294772723
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
> @@ -15,19 +15,29 @@ jobs:
>        mergedSha: ${{ github.event.merge_group.head_sha }}
>        targetSha: ${{ github.event.merge_group.base_sha }}
>  
> -  # This job's only purpose is to serve as a target for the "Required Status Checks" branch ruleset.
> +  # This job's only purpose is to create the target for the "Required Status Checks" branch ruleset.

> Each status check is part of the same "check suite" as the workflow it originates from.
> when the workflow is run again, the old one goes away.

Ah, for some reason I was imagining that the old status check stuck around until it was _replaced_ by a new status check with a conflicting name. It being associated with a workflow run "check suite" makes more sense.

> No, "skip" is meant exactly in the GHA way of skipping. In the second commit here we add an `if` condition for that job, which skips it for pull_request triggers. We couldn't do it before, because that would count as success. Now we can. Properly skip. I think that makes sense. Am I missing anything?

Got it. I guess I mis-interpreted your commit message as _we are kinda "skipping" the `no PR failures` status check_, but what you're actually saying is that we're skipping the `no-pr-failures` job that posts that status check.
