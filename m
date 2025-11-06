From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: request reviewers
Date: Thu, 06 Nov 2025 14:27:39 +0000
Message-ID: <458604.rc2499168666@nixpkgs.nixlore.dev>
In-Reply-To: <458604.patch.e68b0aef13a4@nixpkgs.nixlore.dev>
References: <458604@nixpkgs.nixlore.dev> <458604.patch.e68b0aef13a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458604#discussion_r2499168666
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

hmmm... this collaborator check burned through *a lot* of API requests in my treewide in https://github.com/NixOS/nixpkgs/actions/runs/19138420544/job/54697328168?pr=443046 - because it touched enough packages to have to ping 1000's of maintainers, in theory.

Unfortunately, the check for > 15 only comes later.

We also have individual requests for each user id to get a name from further up, which is equally adding up for such a PR.

Need to be much smarter here about exiting early...
