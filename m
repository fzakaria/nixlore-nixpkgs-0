From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/check: check github-script types
Date: Tue, 18 Aug 2026 22:19:31 +0000
Message-ID: <554075.rc3808415874@nixpkgs.nixlore.dev>
In-Reply-To: <554075.rc3808183126@nixpkgs.nixlore.dev>
References: <554075@nixpkgs.nixlore.dev> <554075.rc3808183126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554075#discussion_r3808415874
X-GitHub-Login: mdaniels5757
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

No, it was that I didn't have the dependencies installed in the untrusted checkout. I've fixed by symlinking the trusted checkout's installed dependencies: I don't want to install arbitrary dependencies from the untrusted source.
