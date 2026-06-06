From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/prepare: qualify recommendation to retarget from nixos-*
Date: Sat, 06 Jun 2026 16:00:34 +0000
Message-ID: <528319.rc3367785489@nixpkgs.nixlore.dev>
In-Reply-To: <528319.r4443279912@nixpkgs.nixlore.dev>
References: <528319@nixpkgs.nixlore.dev> <528319.r4443279912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528319#discussion_r3367785489
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
> @@ -40,12 +40,12 @@ module.exports = async ({ github, context, core, dry }) => {
>      console.log('head classification:', headClassification)
>  
>      if (baseClassification.type.includes('channel')) {
> -      const { stable, version } = baseClassification
> -      const correctBranch = stable ? `release-${version}` : 'master'
> +      const { version } = baseClassification
> +      const stable = `release-${version}`

If a PR targets `nixos-unstable`, the value of this variable is `release-unstable`, which of course doesn't exist.
