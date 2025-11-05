From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: request reviewers
Date: Wed, 05 Nov 2025 13:43:13 +0000
Message-ID: <458604.rc2494564403@nixpkgs.nixlore.dev>
In-Reply-To: <458604.patch.e68b0aef13a4@nixpkgs.nixlore.dev>
References: <458604@nixpkgs.nixlore.dev> <458604.patch.e68b0aef13a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458604#discussion_r2494564403
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
> @@ -0,0 +1,129 @@
> [...]
> +
> +  if (reviewers.length > 15) {
> +    log(
> +      `Too many reviewers (${reviewers.join(', ')}), skipping review requests.`,
> +    )
> +    // false indicates, that we do have reviewers and don't need the "needs: reviewers" label.
> +    return false
> +  }

I know this is the old behavior, but maybe we should still request reviews in cases like this, maybe limiting to the "first" 15 reviewers (by some stable sorting method).
