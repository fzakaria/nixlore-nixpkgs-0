From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/merge-group: init
Date: Tue, 05 Aug 2025 13:36:23 +0000
Message-ID: <431146.rc2254370656@nixpkgs.nixlore.dev>
In-Reply-To: <431146.rc2254339258@nixpkgs.nixlore.dev>
References: <431146@nixpkgs.nixlore.dev> <431146.rc2254339258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431146#discussion_r2254370656
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -142,6 +142,7 @@ jobs:
>      # WARNING:
>      # Do NOT change the name of this job, otherwise the rule will not catch it anymore.
>      # This would prevent all PRs from merging.
> +    # Needs to be the same as in merge_group.yml.

> We probably _don’t_ want the actual list of required jobs to be the same, though.

This comment was only about the *name*. This needs to be the same, even if the checks contained in the PR / Merge Group workflows are not the same, or even entirely different. The comment has meanwhile been removed anyway.

> GItHub gates merge queue entry on required checks succeeding, even if they’re redundant to the ones checked in the merge queue. This is annoying and slows down merge velocity for no good reason – e.g. if you force‐push to fix a trivial typo, hit merge, and have the same required jobs on both PRs and in the merge queue, you have to wait 2 × cycle time for merge for no reason.

Once we add Eval, this is unavoidable. We *need* to run Eval *in the PR*, to be able to label based on the results. And to run nixpkgs-review, etc.

And we surely want to run Eval in the merge queue as well.

Since Eval takes the most time, we can also run all the other checks as well. This is just a matter of resources, but *not* of cycle time.

> So, in the long run, if we check everything in CI, we probably shouldn’t gate queue entry at all. For now, we should probably just remove things that are also checked in the queue.

I assume you mean to say that we'd still run these checks in the PR, but don't *require* them for addition to the merge queue. The problem with that is: You can't use auto-merge anymore. Which you *can* do right now already. I sure wouldn't want to potentially break other people's merge queue whenever I intend to use auto-merge.
