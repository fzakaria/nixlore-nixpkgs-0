From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/merge-group: init
Date: Tue, 05 Aug 2025 13:24:37 +0000
Message-ID: <431146.rc2254339258@nixpkgs.nixlore.dev>
In-Reply-To: <431146.r3088269079@nixpkgs.nixlore.dev>
References: <431146@nixpkgs.nixlore.dev> <431146.r3088269079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431146#discussion_r2254339258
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

We probably *don’t* want the actual list of required jobs to be the same, though. GItHub gates merge queue entry on required checks succeeding, even if they’re redundant to the ones checked in the merge queue. This is annoying and slows down merge velocity for no good reason – e.g. if you force‐push to fix a trivial typo, hit merge, and have the same required jobs on both PRs and in the merge queue, you have to wait 2 × cycle time for merge for no reason.

So, in the long run, if we check everything in CI, we probably shouldn’t gate queue entry at all. For now, we should probably just remove things that are also checked in the queue.
