From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/{review,reviewed}: hand off review metadata via artifact
Date: Sun, 14 Jun 2026 00:00:30 +0000
Message-ID: <520522.rc3408781140@nixpkgs.nixlore.dev>
In-Reply-To: <520522.rc3408506590@nixpkgs.nixlore.dev>
References: <520522@nixpkgs.nixlore.dev> <520522.rc3408506590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520522#discussion_r3408781140
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/review.yml b/.github/workflows/review.yml
> @@ -19,74 +21,84 @@ jobs:
> [...]
> +              review.state === 'DISMISSED' &&
> +              review.user?.login === 'github-actions[bot]'
> +            ) {
> +              const { data: pr } = await github.rest.pulls.get({
> +                ...context.repo,
> +                pull_number: pr_number,
> +              })
> +              if (pr.head.sha === context.payload.workflow_run.head_sha) {

Makes sense to me.
