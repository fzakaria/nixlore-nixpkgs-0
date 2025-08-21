From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Thu, 21 Aug 2025 19:59:45 +0000
Message-ID: <435596.rc2292016217@nixpkgs.nixlore.dev>
In-Reply-To: <435596.rc2291577734@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev> <435596.rc2291577734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#discussion_r2292016217
X-GitHub-Login: wolfgangwalther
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

Correct - at this stage we assume it's a "clean" PR targeting a channel, i.e. one that was branched off of a channel branch as well. This means it should merge into master/release just fine. It's unlikely that somebody explicitly branched off of a staging branch, but then targets the channel branches, I think. Once they know about staging, they probably know about channel branches, too.

In any case, it won't hurt. There might be another step, but that's all. They'd change to master - and then the next review will tell them: Hey, looks like you got staging commits, here's what you can do now.
