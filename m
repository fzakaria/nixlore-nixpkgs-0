From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: request reviewers
Date: Wed, 05 Nov 2025 13:44:52 +0000
Message-ID: <458604.rc2494574113@nixpkgs.nixlore.dev>
In-Reply-To: <458604.patch.e68b0aef13a4@nixpkgs.nixlore.dev>
References: <458604@nixpkgs.nixlore.dev> <458604.patch.e68b0aef13a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458604#discussion_r2494574113
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
> @@ -0,0 +1,129 @@
> [...]
> +  const users = new Set([
> +    ...(await Promise.all(
> +      maintainers.map(async (id) => (await getUser(id)).login),
> +    )),
> +    ...owners.filter((handle) => handle && !handle.includes('/')),
> +  ])
> +  log('reviewers - users', Array.from(users).join(', '))
> +  console.log('users', Array.from(users))

This seems to duplicate the `log` on the line above

```suggestion
```
