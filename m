From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Fri, 14 Nov 2025 15:41:35 +0000
Message-ID: <456481.rc2527945615@nixpkgs.nixlore.dev>
In-Reply-To: <456481.rc2516300975@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.rc2516300975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2527945615
X-GitHub-Login: infinisil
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

This is assigning the `id` field in the JSON output to the result of querying for `databaseId`. I guess you thought it was the other way around :)
