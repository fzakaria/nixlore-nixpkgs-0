From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ci/github-script/commits: various fixes and improvements
Date: Wed, 16 Jul 2025 15:20:07 +0000
Message-ID: <425789.rc2210747621@nixpkgs.nixlore.dev>
In-Reply-To: <425789.patch.c4496912fdea@nixpkgs.nixlore.dev>
References: <425789@nixpkgs.nixlore.dev> <425789.patch.c4496912fdea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425789#discussion_r2210747621
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
> @@ -129,8 +134,46 @@ module.exports = async function ({ github, context, core }) {
> [...]
> +              await github.graphql(
> +                `mutation($node_id:ID!) {
> +                  minimizeComment(input: {
> +                    classifier: RESOLVED,
> +                    subjectId: $node_id
> +                  })
> +                  { clientMutationId }
> +                }`,

Here's the docs on that [`minimizeComment`](https://docs.github.com/en/graphql/reference/mutations#minimizecomment). There are several other classifiers (spam, outdated, etc) but resolved is exactly right here.
