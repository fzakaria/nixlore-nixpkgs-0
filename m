From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/test: init
Date: Sat, 23 Aug 2025 22:39:27 +0000
Message-ID: <435547.rc2296355425@nixpkgs.nixlore.dev>
In-Reply-To: <435547.patch.443f30f811f2@nixpkgs.nixlore.dev>
References: <435547@nixpkgs.nixlore.dev> <435547.patch.443f30f811f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435547#discussion_r2296355425
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
> @@ -16,7 +16,7 @@ module.exports = async ({ github, context, core, dry }) => {
>            run_id: context.runId,
>            per_page: 100,
>          })
> -      ).find(({ name }) => name === 'Check / cherry-pick').html_url +
> +      ).find(({ name }) => name.includes('cherry-pick')).html_url +

Personally I think `includes()` is not very robust.

In theory, we could at some point end up with multiple jobs that include the substring `'cherry-pick'`.

We could use `endsWith()` to be a little more precise? Still not perfect, because we could have multiple jobs that end with `'cherry-pick'`, but it seems slightly less likely.

Not that _either_ scenario is very likely.

```suggestion
      ).find(({ name }) => name.endsWith('cherry-pick')).html_url +
```

A more robust approach might use a regex along the lines of `^(.* / )?cherry-pick$`, but I appreciate that is probably overkill
