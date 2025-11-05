From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: request reviewers
Date: Wed, 05 Nov 2025 17:32:45 +0000
Message-ID: <458604.rc2495507655@nixpkgs.nixlore.dev>
In-Reply-To: <458604.rc2494564403@nixpkgs.nixlore.dev>
References: <458604@nixpkgs.nixlore.dev> <458604.rc2494564403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458604#discussion_r2495507655
X-GitHub-Login: wolfgangwalther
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

There's some discussion about that in https://github.com/NixOS/nixpkgs/pull/422380. Once we are doing this in a scheduled workflow, my idea is to change this to a process that would allow to *expire* reviews, which are not reacted on. Once we have that, we can also limit the number of reviewers further and "cycle" through reviewers in that case. I think this should go hand-in-hand.
