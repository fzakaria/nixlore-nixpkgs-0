From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/check: check github-script types
Date: Tue, 18 Aug 2026 21:49:50 +0000
Message-ID: <554075.rc3808183126@nixpkgs.nixlore.dev>
In-Reply-To: <554075.patch.e27ea4e33d8d@nixpkgs.nixlore.dev>
References: <554075@nixpkgs.nixlore.dev> <554075.patch.e27ea4e33d8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554075#discussion_r3808183126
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

Doesn't make sense to me why this: https://github.com/NixOS/nixpkgs/blob/ac501f4aeb84db5510d8a5fbe1fa9d41ac55eb29/.github/actions/checkout/action.yml#L99-L105

is failing to mount the tempfs: https://github.com/NixOS/nixpkgs/actions/runs/32188774698/job/95880051089?pr=554075#step:3:159
