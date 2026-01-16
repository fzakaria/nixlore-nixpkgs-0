From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Fri, 16 Jan 2026 02:40:39 +0000
Message-ID: <480395.rc2696652398@nixpkgs.nixlore.dev>
In-Reply-To: <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.patch.8c4f3d3aa4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2696652398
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

In my testing, checking out `ciPinBumpCommit` directly caused the eval report to fail. Since the PR is typically based on an older commit than `targetSha`, any base branch divergence is picked up by the eval comparison.

The solution is to cherry-pick `ciPinBumpCommit` onto `targetSha`. This mirrors the merge-commit scenario used in normal eval comparisons while still isolating only the relevant commit's changes.
```patch
commit e7f6febb9cc13cb6b6db25ff87461acb0f551cab
Author: Matt Sturgeon <matt@sturgeon.me.uk>
Date:   Thu Jan 15 22:41:10 2026 +0000

    workflows/eval: manually cherry-pick the ci/pinned bumping commit
    
    It is important that we compare a clean diff.
    
    If we naïvely checkout $ci_pin_bump_commit itself, it is likely that the
    target commit has diverged from the PR's base commit. If so, the nix
    version eval report will also be comparing changes unrelated to the PR.

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 3b6b968aca67..cef4529e564d 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -158,11 +158,24 @@ jobs:
       - name: Check out the PR at merged and target commits
         uses: ./.github/actions/checkout
         with:
-          # For versioned evals, use the specific commit that touched ci/pinned.json
-          # For non-versioned eval, use the merged commit as usual
-          merged-as-untrusted-at: ${{ matrix.version && needs.versions.outputs.ciPinBumpCommit || inputs.mergedSha }}
+          # For versioned evals, we'll cherry-pick the relevant commit in the next step,
+          # so initially checkout the target commit.
+          merged-as-untrusted-at: ${{ matrix.version && inputs.targetSha || inputs.mergedSha }}
           target-as-trusted-at: ${{ inputs.targetSha }}
 
+      # For versioned evals, use the specific commit that touched ci/pinned.json
+      - name: Apply commit that touched ci/pinned.json
+        if: needs.versions.outputs.ciPinBumpCommit
+        env:
+          ci_pin_bump_commit: ${{ needs.versions.outputs.ciPinBumpCommit }}
+          target_sha: ${{ inputs.targetSha }}
+        run: |
+          git fetch --depth=2 --refetch origin "$ci_pin_bump_commit"
+          git -C nixpkgs/untrusted cherry-pick --no-commit "$ci_pin_bump_commit" || {
+            echo "::error::Failed to apply $ci_pin_bump_commit onto target $target_sha."
+            exit 1
+          }
+
       - name: Install Nix
         uses: cachix/install-nix-action@4e002c8ec80594ecd40e759629461e26c8abed15 # v31
 
```
**Note 1:** for `cherry-pick` to apply correctly, we need to fetch `ciPinBumpCommit` _and_ its parent (`--depth=2`). For this reason, I chose not to integrate with `.github/actions/checkout`.

**Note 2:** we either need to cherry-pick with `--no-commit` _or_ define `user.name` and `user.email` in `git config`.
