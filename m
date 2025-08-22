From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/{merge-group,pr}: improve "no PR failures" handling
Date: Fri, 22 Aug 2025 18:41:50 +0000
Message-ID: <435929.rc2294422434@nixpkgs.nixlore.dev>
In-Reply-To: <435929.patch.5ff32763b233@nixpkgs.nixlore.dev>
References: <435929@nixpkgs.nixlore.dev> <435929.patch.5ff32763b233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435929#discussion_r2294422434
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

> Posting the status manually allows us to avoid the strange "skipped == success" logic and properly skip the job for pull_request events in the next commit.
> 
> This should be much easier to understand than the previous logic.

Amazing!! I'll be stealing this approach 😁 

The lack of a weird skipped job also means we could've chosen a better job name in hindsight. IDK how difficult transitioning would be now, though. Certainly not something to rush into in this PR, even if it is something we want to do _at all_.

---

One question: how does this work when a successful status check was already posted, but we now have a (subsequent) cancelled or failing run? Can we "delete" the old status check or post a "failure" instead? Will it be automatically invalidated somehow?

IDK how this will work with cancelled workflows. Ideally we'd want a subsequent cancelled run to remove or fail a prior "successful" status check. But I don't think that's possible to implement _reliably_?

---

One nit with the commit message: "properly skip" is confusing, when "skip" "cancel" (etc) have their own connotations in GHA. Not sure the best phrasing, maybe we could say that we avoid running it at all?

Although I'm skeptical that "not running" it will work as we intend. See above.
