From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Wed, 12 Nov 2025 00:30:21 +0000
Message-ID: <456481.rc2516262596@nixpkgs.nixlore.dev>
In-Reply-To: <456481.patch.193deb853344@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.patch.193deb853344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2516262596
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -213,16 +230,43 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> +    ).repository.pullRequest.reviews.nodes.filter(
>        (r) =>
> -        r.user &&
> -        !r.user.login.endsWith('[bot]') &&
> -        r.user.type !== 'Bot' &&
> -        r.user.id !== pull_request.user?.id,
> +        // Graphql query only sets this for "User" authors, so no bots, see https://docs.github.com/en/graphql/reference/interfaces#actor
> +        r.user.login && r.user.id !== pull_request.user?.id,

This comment, or perhaps its position, confused me at first. Because it is attached to this predicate, it reads like the `login` field is exclusive to User nodes.

We already have a comment before the request saying we'll collect human reviews, so we can probably drop this comment. Maybe we could integrate a mention of graphql's `... on User` construct into _that_ comment, though?
