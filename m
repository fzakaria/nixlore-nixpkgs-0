From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actions/checkout: manually fetch ci/pinned.json patch
Date: Thu, 22 Jan 2026 00:33:52 +0000
Message-ID: <482470.rc2714874276@nixpkgs.nixlore.dev>
In-Reply-To: <482470.patch.79f6bf1d2d3a@nixpkgs.nixlore.dev>
References: <482470@nixpkgs.nixlore.dev> <482470.patch.79f6bf1d2d3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482470#discussion_r2714874276
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
> @@ -101,26 +108,29 @@ runs:
> [...]
> -            console.log('Applying untrusted ci/pinned.json bump:', pin_bump_sha)
> +            console.log('Fetching ci/pinned.json bump commit:', pin_bump_sha)
> +            await writeFile('pin-bump.patch', await getPinBumpDiff(pin_bump_sha))
> +
> +            console.log('Applying untrusted ci/pinned.json bump to ./nixpkgs/untrusted')
>              try {
> -              await run('git', '-C', join('nixpkgs', 'untrusted'), 'cherry-pick', '--no-commit', pin_bump_sha)
> +              await run('git', '-C', join('nixpkgs', 'untrusted'), 'apply', '--3way', '../../pin-bump.patch')

Updating to use `join`:


```suggestion
              await run('git', '-C', join('nixpkgs', 'untrusted'), 'apply', '--3way', join('..', '..', 'pin-bump.patch'))
```

Double checked in https://github.com/NixOS/nixpkgs/actions/runs/21231124509?pr=480436
