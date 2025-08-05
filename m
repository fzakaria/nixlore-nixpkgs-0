From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/merge-group: init
Date: Tue, 05 Aug 2025 17:31:59 +0000
Message-ID: <431146.rc2254934443@nixpkgs.nixlore.dev>
In-Reply-To: <431146.rc2254339258@nixpkgs.nixlore.dev>
References: <431146@nixpkgs.nixlore.dev> <431146.rc2254339258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431146#discussion_r2254934443
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -142,6 +142,7 @@ jobs:
>      # WARNING:
>      # Do NOT change the name of this job, otherwise the rule will not catch it anymore.
>      # This would prevent all PRs from merging.
> +    # Needs to be the same as in merge_group.yml.

I just think that this is plain a bug of GitHub merge queues. Like, I do not think that if you were designing a code review and merge queue system from scratch you would come up with the idea that even assessing a PR for merge should gate on the same checks outside the queue. The queue *is* the gate. Being able to optimistically enter into the queue and check changes efficiently while still enforcing monotonic properties of the merged branch is the advantage – otherwise you could achieve the same goal with required PR checks and enforcing al PRs to be up to date with HEAD. GitHub required checks are just designed wrong. If you look at the thread where they announced it there’s a bunch of people pointing out this bizarre misfeature, FWIW.
