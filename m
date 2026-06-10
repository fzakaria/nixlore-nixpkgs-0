From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/prepare: qualify recommendation to retarget from nixos-*
Date: Wed, 10 Jun 2026 19:20:02 +0000
Message-ID: <528319.rc3390924578@nixpkgs.nixlore.dev>
In-Reply-To: <528319.rc3367785489@nixpkgs.nixlore.dev>
References: <528319@nixpkgs.nixlore.dev> <528319.rc3367785489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528319#discussion_r3390924578
X-GitHub-Login: GraysonTinker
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

It now says `release-*` or `master` when targeting `nixos-unstable`.
