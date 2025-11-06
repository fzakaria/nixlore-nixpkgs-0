From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: request reviewers
Date: Thu, 06 Nov 2025 08:26:43 +0000
Message-ID: <458604.rc2497981772@nixpkgs.nixlore.dev>
In-Reply-To: <458604.rc2493456583@nixpkgs.nixlore.dev>
References: <458604@nixpkgs.nixlore.dev> <458604.rc2493456583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458604#discussion_r2497981772
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
> @@ -0,0 +1,125 @@
> [...]
> +  const reviewers = (
> +    await Promise.all(
> +      Array.from(new_reviewers, async (username) => {
> +        try {
> +          await github.rest.repos.checkCollaborator({
> +            ...context.repo,
> +            username,
> +          })

I double checked. Even with my limited admin privileges I can see the permissions of the two apps - everything that the nix owners app has in permissions, the nixpkgs-ci app now has, too. So this should be a non-issue.
