From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: request reviewers
Date: Thu, 06 Nov 2025 15:00:59 +0000
Message-ID: <458604.rc2499318662@nixpkgs.nixlore.dev>
In-Reply-To: <458604.rc2499168666@nixpkgs.nixlore.dev>
References: <458604@nixpkgs.nixlore.dev> <458604.rc2499168666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458604#discussion_r2499318662
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
> @@ -0,0 +1,128 @@
> [...]
> +  const reviewers = (
> +    await Promise.all(
> +      Array.from(new_reviewers, async (username) => {
> +        try {
> +          await github.rest.repos.checkCollaborator({
> +            ...context.repo,
> +            username,
> +          })

Looking at https://github.com/NixOS/nixpkgs/pull/459122#issuecomment-3497663915 it seems we've actually hit ratelimits. Should we do some temporary reverts?
