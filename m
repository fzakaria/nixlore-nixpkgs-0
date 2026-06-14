From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/{review,reviewed}: hand off review metadata via artifact
Date: Sun, 14 Jun 2026 06:33:55 +0000
Message-ID: <520522.rc3409123289@nixpkgs.nixlore.dev>
In-Reply-To: <520522.rc3408513238@nixpkgs.nixlore.dev>
References: <520522@nixpkgs.nixlore.dev> <520522.rc3408513238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520522#discussion_r3409123289
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/review.yml b/.github/workflows/review.yml
> @@ -19,74 +21,84 @@ jobs:
> [...]
> -            )
> +              }
> +            }
> +
> +            // The `bot` workflow reacts to comments with @NixOS/nixpkgs-merge-bot references, but might only
> +            // pick up a comment after up to 10 minutes. To give the user instant feedback, this job adds
> +            // a reaction to these comments.
> +            if (review.state !== 'DISMISSED' && review.commit_id === context.payload.workflow_run.head_sha) {

> It'd still be a better UX to get 👀 and then later 👎 on such reviews, though.

I believe that our merge bot will not react on stale comments? so we will be left with just 👀 with no 👎 if there were subsequent push. (Its not in the checklist either, just silently skipped)

> e.g. if the comment is posted and then the PR is pushed to again before this workflow runs.

IIRC, `context.payload.workflow_run.head_sha` comes from the moment where `reviewed.yml` workflow was triggered, which in this case should always be the (near)exact moment where comment was posted (except when github is not acting well, of course). So, the risk of this race is pretty low, imo tolerable.

^^^-- about this tho, its more likely that the race will be happens on `pr.head.sha === context.payload.workflow_run.head_sha` above rather than here because these variable are frozen but `pr.head.sha` is dynamic.
