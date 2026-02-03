From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Tue, 03 Feb 2026 18:00:44 +0000
Message-ID: <456481.rc2760316897@nixpkgs.nixlore.dev>
In-Reply-To: <456481.patch.193deb853344@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.patch.193deb853344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2760316897
X-GitHub-Login: philiptaron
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

I can't find this anywhere. Is this `context.payload.repository.owner.id`?
