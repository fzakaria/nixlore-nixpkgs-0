From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {workflows/lint,ci/github-script}: lint commit messages
Date: Sat, 13 Dec 2025 21:10:02 +0000
Message-ID: <470523.rc2616531628@nixpkgs.nixlore.dev>
In-Reply-To: <470523.patch.7cf59724104e@nixpkgs.nixlore.dev>
References: <470523@nixpkgs.nixlore.dev> <470523.patch.7cf59724104e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470523#discussion_r2616531628
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/lint-commits.js b/ci/github-script/lint-commits.js
> @@ -0,0 +1,92 @@
> [...]
> +  if (failures.size !== 0) {
> +    core.error(
> +      'Please review the guidelines at ' +
> +        'https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions, ' +
> +        'as well as the applicable area-specific guidelines linked there.',
> +    )
> +    core.setFailed(
> +      'Committers: merging is discouraged, but would not break the base branch.',

Maybe we should omit this part?

I worry that it could wrongly imply that all other unrelated checks have passed; e.g. some might interpret "this won't break the base branch" as implying "everything is ok except for this".


```suggestion
      'Committers: merging is discouraged.',
```
