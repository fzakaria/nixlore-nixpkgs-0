From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: request reviewers
Date: Wed, 05 Nov 2025 08:17:12 +0000
Message-ID: <458604.rc2493456583@nixpkgs.nixlore.dev>
In-Reply-To: <458604.patch.e68b0aef13a4@nixpkgs.nixlore.dev>
References: <458604@nixpkgs.nixlore.dev> <458604.patch.e68b0aef13a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458604#discussion_r2493456583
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

One thing that could happen on this endpoint is that the nixpkgs-ci app doesn't have the right privileges to check it. It used to be the codeowners app doing that.

We *should* have most of these privileges in nixpkgs-ci from https://github.com/NixOS/nixpkgs/pull/457566, but I'd still rather have an org owner available when merging this just in case.
