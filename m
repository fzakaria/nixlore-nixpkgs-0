From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Thu, 15 Jan 2026 15:17:41 +0000
Message-ID: <456481.rc2694805042@nixpkgs.nixlore.dev>
In-Reply-To: <456481.patch.193deb853344@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.patch.193deb853344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2694805042
X-GitHub-Login: MattSturgeon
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

I agree it's unlikely to ever have >100, but in that scenario do we care more about the `first` or `last` 100? My instinct is the _last_ 100 are more relevant, but it probably doesn't matter.

---

Also wording nit:
```suggestion
            # Unlikely that there's ever more than 100 reviews, so let's not bother,
            # but once https://github.com/actions/github-script/issues/309 is resolved,
            # it would be easy to enable pagination.
            reviews(first: 100) {
```
