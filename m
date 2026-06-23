From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: nudge and draft stale merge-conflicted PRs
Date: Tue, 23 Jun 2026 17:14:24 +0000
Message-ID: <534652.rc3461590805@nixpkgs.nixlore.dev>
In-Reply-To: <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
References: <534652@nixpkgs.nixlore.dev> <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534652#discussion_r3461590805
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/stale-conflict.js b/ci/github-script/stale-conflict.js
> @@ -0,0 +1,143 @@
> [...]
> +  if (!nudge) {
> +    const body = [
> +      NUDGE_MARKER,
> +      `@${item.user?.login} This pull request is marked as stale and has had a merge conflict with its target branch for over two months.`,
> +      '',
> +      'To get it moving again:',
> +      '',
> +      '- Rebase it against the target branch and resolve the merge conflict.',

This would benefit from some links.

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests covers rebasing for merge conflicts in [part 7](https://github.com/NixOS/nixpkgs/blob/ee5cc2a1363e2cdb52718421255b13e37246dea5/CONTRIBUTING.md?plain=1#L96-L97), but maybe we could add a more specific and less fragile anchor to link to?

```suggestion
      '- Rebase it against the target branch and resolve the merge conflict. See [How to create pull requests](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests) part 7.',
```
