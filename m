From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Sun, 25 Jan 2026 11:40:00 +0000
Message-ID: <456481.rc2725422689@nixpkgs.nixlore.dev>
In-Reply-To: <456481.rc2694818551@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.rc2694818551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2725422689
X-GitHub-Login: infinisil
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

Assign is kind of ambiguous, I'll change it to

```suggestion
                    # Set the id field in the resulting JSON to GraphQL's databaseId
                    # databaseId in GraphQL-land is the same as id in REST-land
```
