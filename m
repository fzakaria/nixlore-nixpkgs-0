From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: request reviewers
Date: Wed, 05 Nov 2025 13:57:39 +0000
Message-ID: <458604.rc2494630159@nixpkgs.nixlore.dev>
In-Reply-To: <458604.rc2494584079@nixpkgs.nixlore.dev>
References: <458604@nixpkgs.nixlore.dev> <458604.rc2494584079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458604#discussion_r2494630159
X-GitHub-Login: MattSturgeon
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

Good spot!

I'm fine with trialing requesting all reviews in a single API call. We can then observe and revert to individual requests if start noticing issues again. Maybe add a comment to that effect?
