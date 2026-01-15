From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Thu, 15 Jan 2026 15:21:10 +0000
Message-ID: <456481.rc2694818551@nixpkgs.nixlore.dev>
In-Reply-To: <456481.patch.193deb853344@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.patch.193deb853344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2694818551
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -170,17 +187,52 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> +              nodes {
> +                state
> +                user: author {
> +                  # Only get users, no bots
> +                  ... on User {
> +                    login
> +                    # Assign the id field in the resulting JSON to the result of querying for databaseId
> +                    # databaseId in GraphQL-land is the same as id in REST-land

I think "assign x value to the y field" reads more naturally than "assign the y field to the x value":

```suggestion
                    # Assign GraphQL's databaseId to the id field in the resulting JSON
                    # databaseId in GraphQL-land is the same as id in REST-land
```
