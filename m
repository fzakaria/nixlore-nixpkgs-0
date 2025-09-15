From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/labels: don't add stale if issue was mentioned
Date: Mon, 15 Sep 2025 07:22:45 +0000
Message-ID: <443016.rc2348089515@nixpkgs.nixlore.dev>
In-Reply-To: <443016.patch.4c6b9993e642@nixpkgs.nixlore.dev>
References: <443016@nixpkgs.nixlore.dev> <443016.patch.4c6b9993e642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443016#discussion_r2348089515
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/labels.js b/ci/github-script/labels.js
> @@ -263,6 +263,8 @@ module.exports = async ({ github, context, core, dry }) => {
>                'assigned',
>                'commented', // uses updated_at, because that could be > created_at
>                'committed', // uses committer.date
> +              'connected',
> +              'cross-referenced',

While `cross-referenced` seems to make a lot of sense for tracking issues, I wonder whether that's always going to be the case for non-tracking issues and especially PRs, too?

I think we quite often have the case of a new PR replacing an old, stale PR, adding a `Closes #xxx`. I really don't think it makes sense to remove the stale label from the PR in that case.

Maybe we can conditionally add `cross-referenced` only when the issue has the `scope: tracking` label?

Something like this, maybe:

```suggestion
              ...(item.labels.some(({ name }) => name === '5.scope: tracking') ? [ 'cross-referenced' ] : [ ]),
```
