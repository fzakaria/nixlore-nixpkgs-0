From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Wed, 12 Nov 2025 00:35:01 +0000
Message-ID: <456481.rc2516269127@nixpkgs.nixlore.dev>
In-Reply-To: <456481.rc2516262596@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.rc2516262596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2516269127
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

If we want to keep the two separate comments, we could rephrase this one:

> The graphql query selected `User` nodes (discarding`Bot` nodes),
> but we still need to filter author-reviews.
