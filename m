From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/{review,reviewed}: hand off review metadata via artifact
Date: Sat, 13 Jun 2026 19:45:21 +0000
Message-ID: <520522.rc3408513238@nixpkgs.nixlore.dev>
In-Reply-To: <520522.patch.0589ad0939bf@nixpkgs.nixlore.dev>
References: <520522@nixpkgs.nixlore.dev> <520522.patch.0589ad0939bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520522#discussion_r3408513238
X-GitHub-Login: MattSturgeon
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

I initially wondered whether the extra check here could prevent valid reactions; e.g. if the comment is posted and then the PR is pushed to again before this workflow runs.

But I believe in that scenario, our bot would reject the comment _anyway_, as "no subsequent pushes" is one of the merge-bot's requirements.

So I think in practice it is ok to not react to reviews posted against an older commit? It'd still be a better UX to get :eyes: and then later :-1: on such reviews, though.
