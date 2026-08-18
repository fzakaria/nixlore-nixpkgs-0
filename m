From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/check: check github-script types
Date: Tue, 18 Aug 2026 22:01:48 +0000
Message-ID: <554075.rc3808265932@nixpkgs.nixlore.dev>
In-Reply-To: <554075.rc3808183126@nixpkgs.nixlore.dev>
References: <554075@nixpkgs.nixlore.dev> <554075.rc3808183126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554075#discussion_r3808265932
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
> @@ -134,6 +134,31 @@ jobs:
> [...]
> +          persist-credentials: false
> +          sparse-checkout: .github/actions
> +
> +      - name: Checkout merge and target commits
> +        uses: ./.github/actions/checkout
> +        with:
> +          merged-as-untrusted-at: ${{ inputs.mergedSha }}
> +          target-as-trusted-at: ${{ inputs.targetSha }}

Looks like that resolved it, I've opened #554084.

We now have actual build failures from `tsc`: https://github.com/NixOS/nixpkgs/actions/runs/32190321878/job/95883131154?pr=554075

I'm guessing `--build` effectively bypasses your disable typechecking directives? In another project I just ran `tsc` without `--build`, although I didn't need to disable linting checking any files.
