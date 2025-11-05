From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: request reviewers
Date: Wed, 05 Nov 2025 13:47:05 +0000
Message-ID: <458604.rc2494584079@nixpkgs.nixlore.dev>
In-Reply-To: <458604.patch.e68b0aef13a4@nixpkgs.nixlore.dev>
References: <458604@nixpkgs.nixlore.dev> <458604.patch.e68b0aef13a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458604#discussion_r2494584079
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
> @@ -0,0 +1,129 @@
> [...]
> +    )
> +  } else {
> +    await github.rest.pulls.requestReviewers({
> +      ...context.repo,
> +      pull_number,
> +      reviewers,
> +    })
> +  }

This is slightly different from the original script: if requesting a review from one user failed, the old script still requested reviews from all other users, whereas this will fail completely AFAIU.

See also your commit https://github.com/NixOS/nixpkgs/commit/034613f860fcd339bd2c20c8f6bc259a2f9dc034
