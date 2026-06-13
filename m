From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/{review,reviewed}: hand off review metadata via artifact
Date: Sat, 13 Jun 2026 09:52:49 +0000
Message-ID: <520522.rc3407791187@nixpkgs.nixlore.dev>
In-Reply-To: <520522.rc3407536201@nixpkgs.nixlore.dev>
References: <520522@nixpkgs.nixlore.dev> <520522.rc3407536201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520522#discussion_r3407791187
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/review.yml b/.github/workflows/review.yml
> @@ -27,66 +29,69 @@ jobs:
> [...]
> -                        { node_id: review.node_id }
> -                      )
> +            const { pr_number, review_id } = JSON.parse(
> +              fs.readFileSync('review-info.json', 'utf-8'),
> +            )
> +
> +            // This removes the risk of untrusted artifacts allowing a privileged workflow to act on arbitrary reviews.
> +            // `pull_number` and `review_id` pair is binding, invalid results in 404. (eg. review_id from diffrent PR)

Thanks for the review, the inverse lookup seems simple enough, I have also implemented checks for eye reaction path to use `review.commit_id === context.payload.workflow_run.head_sha`, which translate to roughly: "is the review the untrusted artifact claims actually the one that triggered this workflow"
