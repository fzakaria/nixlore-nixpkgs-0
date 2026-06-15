From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/{review,reviewed}: hand off review metadata via artifact
Date: Mon, 15 Jun 2026 21:45:04 +0000
Message-ID: <520522.rc3416753947@nixpkgs.nixlore.dev>
In-Reply-To: <520522.rc3408513238@nixpkgs.nixlore.dev>
References: <520522@nixpkgs.nixlore.dev> <520522.rc3408513238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520522#discussion_r3416753947
X-GitHub-Login: mdaniels5757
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

> I believe that our merge bot will not react on stale comments

Oh yeah, right.
