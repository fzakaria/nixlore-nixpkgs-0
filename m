From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Sun, 25 Jan 2026 11:44:04 +0000
Message-ID: <456481.rc2725425468@nixpkgs.nixlore.dev>
In-Reply-To: <456481.rc2694805042@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.rc2694805042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2725425468
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -170,17 +187,52 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> -    ).filter(
> +      await github.graphql(
> +        `query($owner: String!, $repo: String!, $pr: Int!) {
> +        repository(owner: $owner, name: $repo) {
> +          pullRequest(number: $pr) {
> +            # Unlikely that there's ever more than 100 reviews, so let's not bother,
> +            # but if https://github.com/actions/github-script/issues/309 is resolved it would be easy
> +            reviews(first: 100) {

Given that this endpoint [doesn't document the order](https://docs.github.com/en/graphql/reference/objects#pullrequest) and the unlikelyhood of running into this, I don't think we should bother thinking about this :)

I'll make the wording change, though I think this is a bit too nitty!
