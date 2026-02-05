From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Thu, 05 Feb 2026 13:53:28 +0000
Message-ID: <456481.rc2769304566@nixpkgs.nixlore.dev>
In-Reply-To: <456481.rc2760316897@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.rc2760316897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2769304566
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -160,6 +143,28 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> +  const teams = {}
> +  function getTeam(id) {
> +    if (!teams[id]) {
> +      teams[id] = github
> +        .request({
> +          method: 'GET',
> +          url: '/organizations/{orgId}/team/{id}',
> +          orgId: github.repository_owner_id,

Ohh nice catch, yeah I took this from https://docs.github.com/en/actions/reference/workflows-and-actions/contexts#github-context, but right, that `github` variable is different from this one.

While `context.payload.repository.owner.id` doesn't exist, `context.payload.pull_request.base.user.id` does, now using that! Tested locally
