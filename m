From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/codeowners: move into PR workflow
Date: Wed, 20 Aug 2025 15:06:41 +0000
Message-ID: <434555.rc2288483774@nixpkgs.nixlore.dev>
In-Reply-To: <434555.patch.ddf81dead677@nixpkgs.nixlore.dev>
References: <434555@nixpkgs.nixlore.dev> <434555.patch.ddf81dead677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434555#discussion_r2288483774
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/reviewers.yml b/.github/workflows/reviewers.yml
> @@ -50,6 +58,28 @@ jobs:
> [...]
> +        if: steps.app-token.outputs.token
> +        env:
> +          GH_TOKEN: ${{ steps.app-token.outputs.token }}
> +          REPOSITORY: ${{ github.repository }}
> +          NUMBER: ${{ github.event.number }}
> +          # Don't do anything on draft PRs
> +          DRY_MODE: ${{ github.event.pull_request.draft && '1' || '' }}
> +        run: result/bin/request-code-owner-reviews.sh "$REPOSITORY" "$NUMBER" ci/OWNERS

Glad to see this updated to use `"$env"` arguments instead of `${{ }}` interpolation.
