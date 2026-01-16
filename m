From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Fri, 16 Jan 2026 21:00:05 +0000
Message-ID: <480395.rc2699953625@nixpkgs.nixlore.dev>
In-Reply-To: <480395.rc2696652398@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.rc2696652398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2699953625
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

> Was the job skipped? [NixOS/nixpkgs/actions/runs/21075456232/job/60616123049?pr=480436](https://github.com/NixOS/nixpkgs/actions/runs/21075456232/job/60616123049?pr=480436)

That's the "Test / Merge Group / versions" job, which does get skipped.

This test with some additional patches worked: https://github.com/NixOS/nixpkgs/actions/runs/21079975930?pr=480436#summary-60632156122

I see you've addressed this as:
```sh
# Read the new pinned revision and update untrusted-pinned
pinned_rev=$(jq -r '.pins.nixpkgs.revision' nixpkgs/untrusted/ci/pinned.json)
git fetch --depth=1 origin "$pinned_rev"
git -C nixpkgs/untrusted-pinned checkout "$pinned_rev"
```
I ended up with a similar idea, but thought it might be cleaner by integrating into the existing checkout action.

This keeps fetch/checkout ownership centralised and also means we can fetch everything in a single `git fetch` request, which is a bit faster than running `git fetch` multiple times.

---

This patch should be squashed into the workflow commit:
```patch
From b1937e5a145e82bf89c4b9cd61c87031ed7a0730 Mon Sep 17 00:00:00 2001
From: Matt Sturgeon <matt@sturgeon.me.uk>
Date: Fri, 16 Jan 2026 16:58:09 +0000
Subject: [PATCH 1/2] workflows/eval: use checkout action for pinned commit

---
 .github/workflows/eval.yml | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index affb422e4f1a..358515cfb506 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -165,26 +165,11 @@ jobs:
       - name: Check out the PR at merged and target commits
         uses: ./.github/actions/checkout
         with:
-          # For versioned evals, checkout target initially; we'll cherry-pick the bump commit next.
+          # For versioned evals, use the target as the untrusted base and apply the pin-bump commit
           merged-as-untrusted-at: ${{ matrix.version && inputs.targetSha || inputs.mergedSha }}
+          untrusted-pin-bump: ${{ matrix.version && needs.versions.outputs.ciPinBumpCommit }}
           target-as-trusted-at: ${{ inputs.targetSha }}
 
-      # For versioned evals, cherry-pick only the commit that touched ci/pinned.json
-      # onto the target branch and update untrusted-pinned accordingly.
-      - name: Apply ci/pinned.json bump commit
-        if: matrix.version
-        env:
-          ci_pin_bump_commit: ${{ needs.versions.outputs.ciPinBumpCommit }}
-        run: |
-          # Cherry-pick the bump commit onto untrusted (which is currently at target)
-          git fetch --depth=1 origin "$ci_pin_bump_commit"
-          git -C nixpkgs/untrusted cherry-pick --no-commit "$ci_pin_bump_commit"
-
-          # Read the new pinned revision and update untrusted-pinned
-          pinned_rev=$(jq -r '.pins.nixpkgs.revision' nixpkgs/untrusted/ci/pinned.json)
-          git fetch --depth=1 origin "$pinned_rev"
-          git -C nixpkgs/untrusted-pinned checkout "$pinned_rev"
-
       - name: Install Nix
         uses: cachix/install-nix-action@4e002c8ec80594ecd40e759629461e26c8abed15 # v31
 
-- 
2.52.0
```
This one could optionally be a standalone `actions` commit:
```patch
From 7c542e4b2a03dfc9d5bb4f46e7aaabf90cc635fb Mon Sep 17 00:00:00 2001
From: Matt Sturgeon <matt@sturgeon.me.uk>
Date: Fri, 16 Jan 2026 16:49:07 +0000
Subject: [PATCH 2/2] actions/checkout: handle ci/pinned.json bump commits

---
 .github/actions/checkout/action.yml | 34 +++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
index 6009cd121c1e..9bcc2ec538b8 100644
--- a/.github/actions/checkout/action.yml
+++ b/.github/actions/checkout/action.yml
@@ -7,6 +7,8 @@ inputs:
     description: "Whether and which SHA to checkout for the merge commit in the ./nixpkgs/untrusted folder."
   target-as-trusted-at:
     description: "Whether and which SHA to checkout for the target commit in the ./nixpkgs/trusted folder."
+  untrusted-pin-bump:
+    description: "Commit that bumps ci/pinned.json; when set, ./nixpkgs/untrusted and ./nixpkgs/untrusted-pinned are derived from this commit."
 
 runs:
   using: composite
@@ -15,6 +17,7 @@ runs:
       env:
         MERGED_SHA: ${{ inputs.merged-as-untrusted-at }}
         TARGET_SHA: ${{ inputs.target-as-trusted-at }}
+        PIN_BUMP_SHA: ${{ inputs.untrusted-pin-bump }}
       with:
         script: |
           const { spawn } = require('node:child_process')
@@ -52,13 +55,18 @@ runs:
             return pinned.pins.nixpkgs.revision
           }
 
+          const pin_bump_sha = process.env.PIN_BUMP_SHA
+
+          // When dealing with a pin bump commit, we need `--depth=2` to view & apply its diff
+          const depth = pin_bump_sha ? 2 : 1
+
           const commits = [
             {
               sha: process.env.MERGED_SHA,
               path: 'untrusted',
             },
             {
-              sha: await getPinnedSha(process.env.MERGED_SHA),
+              sha: await getPinnedSha(pin_bump_sha || process.env.MERGED_SHA),
               path: 'untrusted-pinned'
             },
             {
@@ -68,14 +76,17 @@ runs:
             {
               sha: await getPinnedSha(process.env.TARGET_SHA),
               path: 'trusted-pinned'
+            },
+            {
+              sha: pin_bump_sha
             }
           ].filter(({ sha }) => Boolean(sha))
 
-          console.log('Checking out the following commits:', commits)
+          console.log('Fetching out the following commits:', commits)
 
           // Fetching all commits at once is much faster than doing multiple checkouts.
           // This would fail without --refetch, because the we had a partial clone before, but changed it above.
-          await run('git', 'fetch', '--depth=1', '--refetch', 'origin', ...(commits.map(({ sha }) => sha)))
+          await run('git', 'fetch', `--depth=${depth}`, '--refetch', 'origin', ...(commits.map(({ sha }) => sha)))
 
           // Checking out onto tmpfs takes 1s and is faster by at least factor 10x.
           await run('mkdir', 'nixpkgs')
@@ -89,8 +100,23 @@ runs:
           }
 
           // Create all worktrees in parallel.
-          await Promise.all(commits.map(async ({ sha, path }) => {
+          await Promise.all(commits.filter(({ path } => Boolean(path).map(async ({ sha, path }) => {
             await run('git', 'worktree', 'add', join('nixpkgs', path), sha, '--no-checkout')
             await run('git', '-C', join('nixpkgs', path), 'sparse-checkout', 'disable')
             await run('git', '-C', join('nixpkgs', path), 'checkout', '--progress')
           }))
+
+          // Apply pin bump to untrusted worktree
+          if (pin_bump_sha) {
+            console.log('Applying untrusted ci/pinned.json bump:', pin_bump_sha)
+            try {
+              await run('git', '-C', join('nixpkgs', 'untrusted'), 'cherry-pick', '--no-commit', pin_bump_sha)
+            } catch {
+              core.setFailed([
+                `Failed to apply ci/pinned.json bump commit ${pin_bump_sha}.`,
+                `This commit does not apply cleanly onto the untrusted base ${process.env.MERGED_SHA}.`,
+                `Please rebase the PR or ensure the pin bump is standalone.`
+              ].join(' '))
+              return
+            }
+          }
-- 
2.52.0
```
