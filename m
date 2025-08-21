From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Thu, 21 Aug 2025 16:32:36 +0000
Message-ID: <435596.rc2291577734@nixpkgs.nixlore.dev>
In-Reply-To: <435596.patch.87d9b08ffbb7@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev> <435596.patch.87d9b08ffbb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#discussion_r2291577734
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
> @@ -24,6 +25,32 @@ module.exports = async ({ github, context, core }) => {
> [...]
> +        : // PRs from forks are always considered WIP.
> +          { type: ['wip'] }
> +    core.setOutput('head', headClassification)
> +    console.log('head classification:', headClassification)
> +
> +    if (baseClassification.type.includes('channel')) {
> +      const { stable, version } = baseClassification
> +      const correctBranch = stable ? `release-${version}` : 'master'

I guess at this early stage we _can't_ know whether it should be release/master or staging.
