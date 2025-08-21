From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Thu, 21 Aug 2025 16:31:05 +0000
Message-ID: <435596.rc2291574412@nixpkgs.nixlore.dev>
In-Reply-To: <435596.patch.87d9b08ffbb7@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev> <435596.patch.87d9b08ffbb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#discussion_r2291574412
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
> @@ -24,6 +25,32 @@ module.exports = async ({ github, context, core }) => {
> [...]
> +      const correctBranch = stable ? `release-${version}` : 'master'
> +      const body = [
> +        'The `nixos-*` and `nixpkgs-*` branches are pushed to by the channel release script and should not be merged into directly.',
> +        '',
> +        `Please target \`${correctBranch}\` instead.`,
> +      ].join('\n')
> +
> +      postReview({ github, context, core, dry, body })

> We also provide better output by posting a "Changes Requested" review, using the existing infrastructure from the old cherry-picks check.

Fancy!
