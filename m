From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/periodic-merge: update haskell-updates PR's base branch
Date: Sun, 24 May 2026 21:48:55 +0000
Message-ID: <523160.rc3295355244@nixpkgs.nixlore.dev>
In-Reply-To: <523160.patch.543917695099@nixpkgs.nixlore.dev>
References: <523160@nixpkgs.nixlore.dev> <523160.patch.543917695099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523160#discussion_r3295355244
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/periodic-merge-24h.yml b/.github/workflows/periodic-merge-24h.yml
> @@ -49,3 +49,34 @@ jobs:
> [...]
> +          script: |
> +            // There will at most be a single haskell-updates PR anyway, so no need to paginate.
> +            await Promise.all(
> +              (
> +                await github.rest.pulls.list({
> +                  ...context.repo,
> +                  state: 'open',
> +                  head: `${context.owner}:haskell-updates`,

Should this be

```suggestion
                  head: `${context.repo.owner}:haskell-updates`,
```

or is there an `owner` alias I'm forgetting'?
