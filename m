From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Fri, 16 Jan 2026 16:11:44 +0000
Message-ID: <480395.rc2699119665@nixpkgs.nixlore.dev>
In-Reply-To: <480395.rc2696652398@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.rc2696652398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2699119665
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -96,7 +163,9 @@ jobs:
>        - name: Check out the PR at merged and target commits
>          uses: ./.github/actions/checkout
>          with:
> -          merged-as-untrusted-at: ${{ inputs.mergedSha }}
> +          # For versioned evals, use the specific commit that touched ci/pinned.json
> +          # For non-versioned eval, use the merged commit as usual
> +          merged-as-untrusted-at: ${{ matrix.version && needs.versions.outputs.ciPinBumpCommit || inputs.mergedSha }}

Hm. Looking closer, I overlooked an aspect of how this works.

Our checkout action is also responsible for checking out the untrusted commit's pinned nixpkgs, and the eval jobs will use _that_ checkout.

In my patch we do correctly apply the pin-bumping commit at `nixpkgs/untrusted`, but `nixpkgs/untrusted-pinned` is still the _old_ pinned revision.

We _do_ need to integrate somewhat with the checkout action to resolve this, after all.
