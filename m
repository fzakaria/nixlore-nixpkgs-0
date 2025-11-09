From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: fix "needs: reviewer" label being removed after self review
Date: Sun, 09 Nov 2025 13:27:49 +0000
Message-ID: <460048.rc2508031575@nixpkgs.nixlore.dev>
In-Reply-To: <460048.patch.eb8cfea79d7c@nixpkgs.nixlore.dev>
References: <460048@nixpkgs.nixlore.dev> <460048.patch.eb8cfea79d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460048#discussion_r2508031575
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -212,13 +212,14 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
>      const reviews = (
>        await github.paginate(github.rest.pulls.listReviews, {
>          ...context.repo,
>          pull_number,
>        })
>      ).filter(
> -      (r) => r.user && !r.user.login.endsWith('[bot]') && r.user.type !== 'Bot',
> +      (r) => r.user && !r.user.login.endsWith('[bot]') && r.user.type !== 'Bot' && r.user.login !== pull_request.user?.login,

Would it be more robust to compare `id` instead of `login`?

It shouldn't usually matter, but there's the unlikely edge case where an account is renamed inbetween getting the `pull_request` payload and the `listReviews` request.
