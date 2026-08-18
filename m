From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/check: check github-script types
Date: Tue, 18 Aug 2026 21:54:52 +0000
Message-ID: <554075.rc3808210833@nixpkgs.nixlore.dev>
In-Reply-To: <554075.rc3808183126@nixpkgs.nixlore.dev>
References: <554075@nixpkgs.nixlore.dev> <554075.rc3808183126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554075#discussion_r3808210833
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

Ah, it's probably an `ubuntu-slim` limitation, because it's not a full-fat VM it probably can't use `mount`.

We use `ubuntu-slim` on a few jobs, but I can't see any `ubuntu-slim` jobs that run our checkout action.

This can use a full-fat VM (`ubuntu-latest` or `ubuntu-24.04-arm`) for now and we'll need to update our checkout action to be compatible with lightweight containers.
