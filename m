From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Thu, 15 Jan 2026 16:02:29 +0000
Message-ID: <480395.rc2694998992@nixpkgs.nixlore.dev>
In-Reply-To: <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2694998992
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -44,15 +46,42 @@ jobs:
> [...]
> +        env:
> +          TARGET_SHA: ${{ inputs.targetSha }}
> +          MERGED_SHA: ${{ inputs.mergedSha }}
> +        run: |
> +          cd untrusted
> +          # Find all commits between target and merged that touched ci/pinned.json
> +          COMMITS=$(git log --format=%H "$TARGET_SHA".."$MERGED_SHA" -- ci/pinned.json)
> +          COMMIT_COUNT=$(echo "$COMMITS" | grep -c '^' || true)

Perhaps we should use bash arrays here?


```suggestion
          COMMITS=(
            $(git log --format=%H "$TARGET_SHA".."$MERGED_SHA" -- ci/pinned.json)
          )
          COMMIT_COUNT=${#COMMITS[@]}
```

This also allows simplifying `PINNED_COMMIT="${COMMITS[0]}"`
