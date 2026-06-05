From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/prepare: qualify recommendation to retarget from nixos-*
Date: Fri, 05 Jun 2026 17:59:50 +0000
Message-ID: <528319.rc3364469247@nixpkgs.nixlore.dev>
In-Reply-To: <528319.r4438485063@nixpkgs.nixlore.dev>
References: <528319@nixpkgs.nixlore.dev> <528319.r4438485063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528319#discussion_r3364469247
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
> @@ -40,12 +40,12 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> -      const correctBranch = stable ? `release-${version}` : 'master'
> +      const { version } = baseClassification
> +      const stable = `release-${version}`
>        const body = [
>          'The `nixos-*` and `nixpkgs-*` branches are pushed to by the channel release script and should not be merged into directly.',
>          '',
> -        `Please target \`${correctBranch}\` instead.`,
> +        `Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then target \`${stable}\` or \`master\` instead.`,

Non-blocking, I'd personally phrase it something like:
```suggestion
        `Please ensure you know the [correct base branch](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions) for your changes, then target \`${stable}\` or \`master\` instead.`,
```
