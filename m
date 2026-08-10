From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/github-script: prep for typescript, convert check-target-branch
Date: Mon, 10 Aug 2026 23:01:01 +0000
Message-ID: <550500.rc3754062962@nixpkgs.nixlore.dev>
In-Reply-To: <550500.r4901398720@nixpkgs.nixlore.dev>
References: <550500@nixpkgs.nixlore.dev> <550500.r4901398720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550500#discussion_r3754062962
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
> @@ -134,6 +134,30 @@ jobs:
> [...]
> +      - name: Checkout merge and target commits
> +        uses: ./.github/actions/checkout
> +        with:
> +          merged-as-untrusted-at: ${{ inputs.mergedSha }}
> +          target-as-trusted-at: ${{ inputs.targetSha }}
> +
> +      - name: Install dependencies
> +        run: npm ci --package-lock-only=false

We could put `.bin` on the PATH here, to simplify later steps:

```suggestion
        run: |
          npm ci --package-lock-only=false
          echo "$PWD/node_modules/.bin" >> "$GITHUB_PATH"
```
