From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] workflows: use cachix consistently
Date: Wed, 20 Aug 2025 15:38:31 +0000
Message-ID: <435294.rc2288566340@nixpkgs.nixlore.dev>
In-Reply-To: <435294.rc2288503175@nixpkgs.nixlore.dev>
References: <435294@nixpkgs.nixlore.dev> <435294.rc2288503175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435294#discussion_r2288566340
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/lint.yml b/.github/workflows/lint.yml
> @@ -9,6 +9,9 @@ on:
>        targetSha:
>          required: true
>          type: string
> +    secrets:

> I'd not add a comment

Can I ask why? If we're explicitly _not_ doing something for a reason, then to my mind this is worth highlighting to avoid forgetting this in a future PR.

> I was wondering whether there would be a way [to] cache treefmt's local DB between runs

I agree, this sounds sensible. Although maybe we'd need to index such caches to the `base` commit, to avoid trying to use out of sync DBs across various PRs?
