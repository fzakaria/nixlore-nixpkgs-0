From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: request reviewers
Date: Tue, 04 Nov 2025 22:50:10 +0000
Message-ID: <458604.rc2492248775@nixpkgs.nixlore.dev>
In-Reply-To: <458604.patch.e68b0aef13a4@nixpkgs.nixlore.dev>
References: <458604@nixpkgs.nixlore.dev> <458604.patch.e68b0aef13a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458604#discussion_r2492248775
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
> @@ -0,0 +1,103 @@
> [...]
> +    owners
> +      .map((handle) => handle.split('/'))
> +      .filter(([org, slug]) => org === context.repo.owner && slug)
> +      .map(([, slug]) => slug),
> +  )
> +
> +  const team_members = new Set(
> +    (await Promise.all(Array.from(teams).map(getTeamMembers)))

We can simplify `Array.from(it).map(fn)` to `Array.from(it, fn)` in a few places, to be consistent with the last few PRs
