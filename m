From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/merge-group: init
Date: Tue, 05 Aug 2025 13:44:33 +0000
Message-ID: <431146.rc2254401870@nixpkgs.nixlore.dev>
In-Reply-To: <431146.rc2254339258@nixpkgs.nixlore.dev>
References: <431146@nixpkgs.nixlore.dev> <431146.rc2254339258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431146#discussion_r2254401870
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -142,6 +142,7 @@ jobs:
>      # WARNING:
>      # Do NOT change the name of this job, otherwise the rule will not catch it anymore.
>      # This would prevent all PRs from merging.
> +    # Needs to be the same as in merge_group.yml.

> > So, in the long run, if we check everything in CI, we probably shouldn’t gate queue entry at all. For now, we should probably just remove things that are also checked in the queue.
> 
> I assume you mean to say that we'd still run these checks in the PR, but don't _require_ them for addition to the merge queue. The problem with that is: You can't use auto-merge anymore. Which you _can_ do right now already. I sure wouldn't want to potentially break other people's merge queue whenever I intend to use auto-merge.

I don't think GitHub's rulesets even properly support configuring required status checks separately for the PR and the queue. Even if we wanted to (which I don't think we do).

We can configure how each version runs, based on event (`pull_request` vs `merge_group`), but we cannot have it required only for the queue. The closest we could get to that would be to unconditionally skip the "no PR failures" job on the `pull_request` event, such that it is always considered successful.
