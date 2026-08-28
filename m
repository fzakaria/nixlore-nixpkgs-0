From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] ci/github-script/check-target-branch: extract policy decision
Date: Fri, 28 Aug 2026 08:10:51 +0000
Message-ID: <557297.patch.b2c2639af587@nixpkgs.nixlore.dev>
In-Reply-To: <557297@nixpkgs.nixlore.dev>
References: <557297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557297/commits/b2c2639af587bf104bd6910bd84dc6d895b53ade
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is in preparation to test the extracted pure function in the next
commit.

Assisted-by: Codex gpt-5.6-sol medium
(cherry picked from commit 3d17eabf1a6a9177f78e305677d86ac4efa5c6b2)
---
 .../check-target-branch-policy.ts             | 67 +++++++++++++++++++
 ci/github-script/check-target-branch.ts       | 36 +++++-----
 2 files changed, 87 insertions(+), 16 deletions(-)
 create mode 100644 ci/github-script/check-target-branch-policy.ts

diff --git a/ci/github-script/check-target-branch-policy.ts b/ci/github-script/check-target-branch-policy.ts
new file mode 100644
index 000000000000..57334a74cfbd
--- /dev/null
+++ b/ci/github-script/check-target-branch-policy.ts
@@ -0,0 +1,67 @@
+const { classify } = require('../supportedBranches.js')
+
+type TargetBranchPolicyFacts = {
+  base: string
+  head: string
+  maxRebuildCount: number
+  rebuildsAllTests: boolean
+  isExemptKernelUpdate: boolean
+  isExemptHomeAssistantUpdate: boolean
+}
+
+type TargetBranchReviewDecision =
+  | 'mass-rebuild'
+  | 'nixos-rebuild'
+  | 'possible-mass-rebuild'
+  | 'skip-development-merge'
+  | 'dismiss'
+
+function getTargetBranchPolicy({ base, head }: { base: string; head: string }) {
+  const baseClassification = classify(base)
+  const headClassification = classify(head)
+
+  return {
+    shouldSkipDevelopmentMerge: headClassification.type.includes('development'),
+    shouldCheckMassRebuild: baseClassification.type.includes('primary'),
+  }
+}
+
+function decideTargetBranchReview({
+  base,
+  head,
+  maxRebuildCount,
+  rebuildsAllTests,
+  isExemptKernelUpdate,
+  isExemptHomeAssistantUpdate,
+}: TargetBranchPolicyFacts): TargetBranchReviewDecision {
+  const baseClassification = classify(base)
+  const headClassification = classify(head)
+
+  if (headClassification.type.includes('development')) {
+    return 'skip-development-merge'
+  }
+
+  if (!baseClassification.type.includes('primary')) {
+    return 'dismiss'
+  }
+
+  if (
+    maxRebuildCount >= 1000 &&
+    !isExemptHomeAssistantUpdate &&
+    !isExemptKernelUpdate
+  ) {
+    return 'mass-rebuild'
+  } else if (rebuildsAllTests && !isExemptKernelUpdate) {
+    return 'nixos-rebuild'
+  } else if (
+    maxRebuildCount >= 500 &&
+    !isExemptKernelUpdate &&
+    !isExemptHomeAssistantUpdate
+  ) {
+    return 'possible-mass-rebuild'
+  } else {
+    return 'dismiss'
+  }
+}
+
+module.exports = { decideTargetBranchReview, getTargetBranchPolicy }
diff --git a/ci/github-script/check-target-branch.ts b/ci/github-script/check-target-branch.ts
index 0562cd09c183..bede591c4613 100644
--- a/ci/github-script/check-target-branch.ts
+++ b/ci/github-script/check-target-branch.ts
@@ -6,9 +6,13 @@ import type { GitHub } from '@actions/github/lib/utils'
 // They do seem quite similar, but this needs to run after eval,
 // and prepare.js obviously doesn't.
 
-const { classify, split } = require('../supportedBranches.js')
+const { split } = require('../supportedBranches.js')
 const { readFile } = require('node:fs/promises')
 const { postReview, dismissReviews } = require('./reviews.js')
+const {
+  decideTargetBranchReview,
+  getTargetBranchPolicy,
+} = require('./check-target-branch-policy.ts')
 
 const reviewKey = 'check-target-branch'
 
@@ -152,11 +156,11 @@ async function checkTargetBranch({
   ).data
   const base = prInfo.base.ref
   const head = prInfo.head.ref
-  const baseClassification = classify(base)
-  const headClassification = classify(head)
+  const { shouldSkipDevelopmentMerge, shouldCheckMassRebuild } =
+    getTargetBranchPolicy({ base, head })
 
   // Don't run on, e.g., staging-nixos to master merges.
-  if (headClassification.type.includes('development')) {
+  if (shouldSkipDevelopmentMerge) {
     core.info(
       `Skipping checkTargetBranch: PR is from a development branch (${head})`,
     )
@@ -172,7 +176,7 @@ async function checkTargetBranch({
     return
   }
   // Don't run on PRs against staging branches, wip branches, haskell-updates, etc.
-  if (!baseClassification.type.includes('primary')) {
+  if (!shouldCheckMassRebuild) {
     core.info(
       `Skipping checkTargetBranch: PR is against a non-primary base branch (${base})`,
     )
@@ -214,6 +218,14 @@ async function checkTargetBranch({
   // https://github.com/NixOS/nixpkgs/pull/483194#issuecomment-3793393218
   const isExemptHomeAssistantUpdate =
     maxRebuildCount <= 1500 && head === 'wip-home-assistant'
+  const decision = decideTargetBranchReview({
+    base,
+    head,
+    maxRebuildCount,
+    rebuildsAllTests,
+    isExemptKernelUpdate,
+    isExemptHomeAssistantUpdate,
+  })
 
   core.info(
     [
@@ -234,19 +246,11 @@ async function checkTargetBranch({
     maxRebuildCount,
   }
 
-  if (
-    maxRebuildCount >= 1000 &&
-    !isExemptHomeAssistantUpdate &&
-    !isExemptKernelUpdate
-  ) {
+  if (decision === 'mass-rebuild') {
     await postMassRebuildReview(reviewFacts)
-  } else if (rebuildsAllTests && !isExemptKernelUpdate) {
+  } else if (decision === 'nixos-rebuild') {
     await postNixosRebuildReview(reviewFacts)
-  } else if (
-    maxRebuildCount >= 500 &&
-    !isExemptKernelUpdate &&
-    !isExemptHomeAssistantUpdate
-  ) {
+  } else if (decision === 'possible-mass-rebuild') {
     await postPossibleMassRebuildReview(reviewFacts)
   } else {
     core.info('checkTargetBranch: this PR is against an appropriate branch.')
