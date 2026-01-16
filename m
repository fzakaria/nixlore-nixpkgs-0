From: "dyegoaurelio" <dyegoaurelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Fri, 16 Jan 2026 18:03:46 +0000
Message-ID: <480395.rc2699484121@nixpkgs.nixlore.dev>
In-Reply-To: <480395.rc2696652398@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.rc2696652398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2699484121
X-GitHub-Login: dyegoaurelio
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

Was the job skipped? https://github.com/NixOS/nixpkgs/actions/runs/21075456232/job/60616123049?pr=480436
