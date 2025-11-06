From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: request reviewers
Date: Thu, 06 Nov 2025 15:26:41 +0000
Message-ID: <458604.rc2499441009@nixpkgs.nixlore.dev>
In-Reply-To: <458604.rc2499168666@nixpkgs.nixlore.dev>
References: <458604@nixpkgs.nixlore.dev> <458604.rc2499168666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458604#discussion_r2499441009
X-GitHub-Login: wolfgangwalther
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

I have a PR open to fix it in https://github.com/NixOS/nixpkgs/pull/459170, but obviously... the bot didn't ping anyone :D
