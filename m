From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/{merge_group,pr}: fail status check explicitly
Date: Thu, 11 Sep 2025 18:15:16 +0000
Message-ID: <442118.rc2341977807@nixpkgs.nixlore.dev>
In-Reply-To: <442118.rc2341950501@nixpkgs.nixlore.dev>
References: <442118@nixpkgs.nixlore.dev> <442118.rc2341950501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442118#discussion_r2341977807
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
> @@ -50,6 +52,6 @@ jobs:
>                // Do NOT change the name of this, otherwise the rule will not catch it anymore.
>                // This would prevent all PRs from merging.
>                context: 'no PR failures',
> -              state: 'success',
> +              state: JSON.parse(process.env.RESULTS).every(result => result == 'success') ? 'success' : 'error',

Sounds reasonable.

I _think_ my preference would still be to correctly handle skipped "needs", so that if we start skipping them in the future we get an intuitive behaviour without having to remember to update this like.

But I also see how minimal complexity and failing fast make sense too.
