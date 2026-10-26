From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/prepare: qualify recommendation to retarget from nixos-*
Date: Mon, 26 Oct 2026 07:46:13 +0000
Message-ID: <528319.rc4374957413@nixpkgs.nixlore.dev>
In-Reply-To: <528319.patch.4708e43402ea@nixpkgs.nixlore.dev>
References: <528319@nixpkgs.nixlore.dev> <528319.patch.4708e43402ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528319#discussion_r4374957413
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/prepare.ts b/ci/github-script/prepare.ts
> @@ -57,11 +57,16 @@ export default async ({
> [...]
>      if (baseClassification.type.includes('channel')) {
>        const { stable, version } = baseClassification
> -      const correctBranch = stable ? `release-${version}` : 'master'
> +
> +      let releaseStable = `release-*`
> +      if (stable) {
> +        releaseStable = `release-${version}`
> +      }

Nit1: I'd rather this be const:
Nit2: unnecessary `` ` `` on `` `release-*` ``:

Either:
```suggestion
      const releaseStable = stable ? `release-${version}` : 'release-*'
```

Or:
```suggestion
      const releaseStable = `release-${stable ? version : '*'}`
```
