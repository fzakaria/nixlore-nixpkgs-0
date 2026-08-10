From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/github-script: prep for typescript, convert check-target-branch
Date: Mon, 10 Aug 2026 23:04:22 +0000
Message-ID: <550500.rc3754078207@nixpkgs.nixlore.dev>
In-Reply-To: <550500.r4901398720@nixpkgs.nixlore.dev>
References: <550500@nixpkgs.nixlore.dev> <550500.r4901398720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550500#discussion_r3754078207
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
> @@ -134,6 +134,30 @@ jobs:
> [...]
> +
> +      - name: Install dependencies
> +        run: npm ci --package-lock-only=false
> +        working-directory: nixpkgs/trusted/ci/github-script
> +
> +      - name: Type-check ci/github-script
> +        run: |
> +          "${{ github.workspace }}/nixpkgs/trusted/ci/github-script/node_modules/.bin/tsc" --build

I was going to comment that we can avoid `${{ }}` interpolation by using the `$GITHUB_WORKSPACE` environment variable: https://docs.github.com/en/actions/reference/workflows-and-actions/variables#default-environment-variables

However, if we go with the `GITHUB_PATH` suggestion in the earlier step, then we only need:

```suggestion
          tsc --build
```
