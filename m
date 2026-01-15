From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Thu, 15 Jan 2026 15:23:31 +0000
Message-ID: <456481.rc2694827463@nixpkgs.nixlore.dev>
In-Reply-To: <456481.patch.193deb853344@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.patch.193deb853344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2694827463
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -170,17 +187,52 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
>        (r) =>
> -        r.user &&
> -        !r.user.login.endsWith('[bot]') &&
> -        r.user.type !== 'Bot' &&
> +        // The `... on User` makes it such that .login only exists for users,
> +        // but we still need to filter the others out.
> +        // Accounts could be deleted as well, so don't count them.
> +        r.user.login &&

Do we need to check `r.user` is istelf truthy before attempting to access `.login` and `.id`?

E.g.
```suggestion
        r.user &&
        r.user.login &&
```

Or is the result guaranteed to have `user` as a non-null non-missing object?
