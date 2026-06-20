From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/prepare: qualify recommendation to retarget from nixos-*
Date: Sat, 20 Jun 2026 01:23:16 +0000
Message-ID: <528319.rc3445166012@nixpkgs.nixlore.dev>
In-Reply-To: <528319@nixpkgs.nixlore.dev>
References: <528319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528319#discussion_r3445166012
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
> @@ -41,11 +41,16 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> +        releaseStable = `release-${version}`
> +      }
> +
>        const body = [
>          'The `nixos-*` and `nixpkgs-*` branches are pushed to by the channel release script and should not be merged into directly.',
>          '',
> -        `Please target \`${correctBranch}\` instead.`,
> +        `Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then target \`${releaseStable}\` or \`master\` instead.`,

I guess these PRs could be supposed to go to a staging branch, probably would be best to allow for that?

```suggestion
        `Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then target the correct branch (probably \`${releaseStable}\` or \`master\`) instead.`,
```
