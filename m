From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Wed, 12 Nov 2025 00:57:46 +0000
Message-ID: <456481.rc2516300975@nixpkgs.nixlore.dev>
In-Reply-To: <456481.patch.193deb853344@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.patch.193deb853344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2516300975
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -213,16 +230,43 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> +          pullRequest(number: $pr) {
> +            reviews(first: 100) {
> +              nodes {
> +                state
> +                user: author {
> +                  ... on User {
> +                    login
> +                    id: databaseId

I don't quite understand this bit. My understanding was `id` in graphql-land is the node id while REST-land id is the database id. This looks like it is mapping databaseId to nodeId, which smells off. But I'm probably misunderstanding something.
