From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] ci/github-script/check-target-branch: evaluate exemptions in policy
Date: Fri, 28 Aug 2026 08:10:56 +0000
Message-ID: <557297.patch.f916f3f0069f@nixpkgs.nixlore.dev>
In-Reply-To: <557297@nixpkgs.nixlore.dev>
References: <557297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557297/commits/f916f3f0069f4477eadbec087d97b97ce08a8bc1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex gpt-5.6-sol medium
(cherry picked from commit 30a8636adf7edde499a1d3aa1c2c395058f8919c)
---
 .../check-target-branch-policy.test.ts        | 39 +++++++++++----
 .../check-target-branch-policy.ts             | 50 +++++++++++++++----
 ci/github-script/check-target-branch.ts       | 23 ++++-----
 3 files changed, 76 insertions(+), 36 deletions(-)

diff --git a/ci/github-script/check-target-branch-policy.test.ts b/ci/github-script/check-target-branch-policy.test.ts
index f272379f37d6..a9feca6aea7a 100644
--- a/ci/github-script/check-target-branch-policy.test.ts
+++ b/ci/github-script/check-target-branch-policy.test.ts
@@ -1,14 +1,15 @@
 const assert = require('node:assert/strict')
 const test = require('node:test')
-const { decideTargetBranchReview } = require('./check-target-branch-policy.ts')
+const {
+  evaluateTargetBranchPolicy,
+} = require('./check-target-branch-policy.ts')
 
 type DecisionFacts = {
   base: string
   head: string
   maxRebuildCount: number
   rebuildsAllTests: boolean
-  isExemptKernelUpdate: boolean
-  isExemptHomeAssistantUpdate: boolean
+  onlyChangedFile: string | null
 }
 
 type Decision =
@@ -23,8 +24,7 @@ const defaults: DecisionFacts = {
   head: 'topic-branch',
   maxRebuildCount: 0,
   rebuildsAllTests: false,
-  isExemptKernelUpdate: false,
-  isExemptHomeAssistantUpdate: false,
+  onlyChangedFile: null,
 }
 
 const cases: Array<{
@@ -164,33 +164,47 @@ const cases: Array<{
   },
   {
     name: 'kernel exemption suppresses a possible mass rebuild',
-    facts: { maxRebuildCount: 999, isExemptKernelUpdate: true },
+    facts: {
+      maxRebuildCount: 999,
+      onlyChangedFile: 'pkgs/os-specific/linux/kernel/xanmod-kernels.nix',
+    },
     expected: 'dismiss',
   },
   {
     name: 'kernel exemption suppresses a definite mass rebuild',
-    facts: { maxRebuildCount: 1000, isExemptKernelUpdate: true },
+    facts: {
+      maxRebuildCount: 1000,
+      onlyChangedFile: 'pkgs/os-specific/linux/kernel/xanmod-kernels.nix',
+    },
     expected: 'dismiss',
   },
   {
     name: 'kernel exemption suppresses a NixOS test rebuild',
-    facts: { rebuildsAllTests: true, isExemptKernelUpdate: true },
+    facts: {
+      rebuildsAllTests: true,
+      onlyChangedFile: 'pkgs/os-specific/linux/kernel/xanmod-kernels.nix',
+    },
     expected: 'dismiss',
   },
   {
     name: 'Home Assistant exemption suppresses a mass rebuild',
     facts: {
+      head: 'wip-home-assistant',
       maxRebuildCount: 1500,
-      isExemptHomeAssistantUpdate: true,
     },
     expected: 'dismiss',
   },
+  {
+    name: 'does not exempt a Home Assistant update above 1500 rebuilds',
+    facts: { head: 'wip-home-assistant', maxRebuildCount: 1501 },
+    expected: 'mass-rebuild',
+  },
   {
     name: 'Home Assistant exemption does not suppress a NixOS test rebuild',
     facts: {
+      head: 'wip-home-assistant',
       maxRebuildCount: 1500,
       rebuildsAllTests: true,
-      isExemptHomeAssistantUpdate: true,
     },
     expected: 'nixos-rebuild',
   },
@@ -198,6 +212,9 @@ const cases: Array<{
 
 for (const { name, facts, expected } of cases) {
   test(name, () => {
-    assert.equal(decideTargetBranchReview({ ...defaults, ...facts }), expected)
+    assert.equal(
+      evaluateTargetBranchPolicy({ ...defaults, ...facts }).decision,
+      expected,
+    )
   })
 }
diff --git a/ci/github-script/check-target-branch-policy.ts b/ci/github-script/check-target-branch-policy.ts
index c3671929373d..30879a6f7ac8 100644
--- a/ci/github-script/check-target-branch-policy.ts
+++ b/ci/github-script/check-target-branch-policy.ts
@@ -5,8 +5,7 @@ type TargetBranchPolicyFacts = {
   head: string
   maxRebuildCount: number
   rebuildsAllTests: boolean
-  isExemptKernelUpdate: boolean
-  isExemptHomeAssistantUpdate: boolean
+  onlyChangedFile: string | null
 }
 
 type TargetBranchReviewDecision =
@@ -16,6 +15,14 @@ type TargetBranchReviewDecision =
   | 'skip-development-merge'
   | 'dismiss'
 
+type TargetBranchPolicyResult = {
+  decision: TargetBranchReviewDecision
+  details: {
+    isExemptKernelUpdate: boolean
+    isExemptHomeAssistantUpdate: boolean
+  }
+}
+
 function getTargetBranchPolicy({ base, head }: { base: string; head: string }) {
   const baseClassification = classify(base)
   const headClassification = classify(head)
@@ -35,31 +42,50 @@ function getTargetBranchPolicy({ base, head }: { base: string; head: string }) {
   }
 }
 
-function decideTargetBranchReview({
+function evaluateTargetBranchPolicy({
   base,
   head,
   maxRebuildCount,
   rebuildsAllTests,
-  isExemptKernelUpdate,
-  isExemptHomeAssistantUpdate,
-}: TargetBranchPolicyFacts): TargetBranchReviewDecision {
+  onlyChangedFile,
+}: TargetBranchPolicyFacts): TargetBranchPolicyResult {
   const {
     isStagingNixosBase,
     shouldSkipDevelopmentMerge,
     shouldCheckMassRebuild,
     shouldCheckNixosRebuild,
   } = getTargetBranchPolicy({ base, head })
+
+  // https://github.com/NixOS/nixpkgs/pull/521157
+  // These should go to master and release-xx.xx when backported
+  const isExemptKernelUpdate =
+    onlyChangedFile === 'pkgs/os-specific/linux/kernel/xanmod-kernels.nix'
+
+  // https://github.com/NixOS/nixpkgs/pull/483194#issuecomment-3793393218
+  const isExemptHomeAssistantUpdate =
+    maxRebuildCount <= 1500 && head === 'wip-home-assistant'
+
+  const details = {
+    isExemptKernelUpdate,
+    isExemptHomeAssistantUpdate,
+  }
+
+  const result = (decision: TargetBranchReviewDecision) => ({
+    decision,
+    details,
+  })
+
   const isMassRebuild =
     maxRebuildCount >= 1000 &&
     !isExemptKernelUpdate &&
     !isExemptHomeAssistantUpdate
 
   if (shouldCheckMassRebuild && isMassRebuild) {
-    return 'mass-rebuild'
+    return result('mass-rebuild')
   }
 
   if (shouldCheckNixosRebuild && rebuildsAllTests && !isExemptKernelUpdate) {
-    return 'nixos-rebuild'
+    return result('nixos-rebuild')
   }
 
   const isPossibleMassRebuild =
@@ -72,10 +98,12 @@ function decideTargetBranchReview({
     isPossibleMassRebuild &&
     !(rebuildsAllTests && isStagingNixosBase)
   ) {
-    return 'possible-mass-rebuild'
+    return result('possible-mass-rebuild')
   }
 
-  return shouldSkipDevelopmentMerge ? 'skip-development-merge' : 'dismiss'
+  return result(
+    shouldSkipDevelopmentMerge ? 'skip-development-merge' : 'dismiss',
+  )
 }
 
-module.exports = { decideTargetBranchReview, getTargetBranchPolicy }
+module.exports = { evaluateTargetBranchPolicy, getTargetBranchPolicy }
diff --git a/ci/github-script/check-target-branch.ts b/ci/github-script/check-target-branch.ts
index e8fc51e178b2..8d07482a9533 100644
--- a/ci/github-script/check-target-branch.ts
+++ b/ci/github-script/check-target-branch.ts
@@ -10,7 +10,7 @@ const { split } = require('../supportedBranches.js')
 const { readFile } = require('node:fs/promises')
 const { postReview, dismissReviews } = require('./reviews.js')
 const {
-  decideTargetBranchReview,
+  evaluateTargetBranchPolicy,
   getTargetBranchPolicy,
 } = require('./check-target-branch-policy.ts')
 
@@ -168,9 +168,7 @@ async function checkTargetBranch({
     changed.attrdiff.changed.includes('nixosTests.simple-container') ||
     changed.attrdiff.changed.includes('nixosTests.simple-vm')
 
-  // https://github.com/NixOS/nixpkgs/pull/521157
-  // These should go to master and release-xx.xx when backported
-  let isExemptKernelUpdate = false
+  let onlyChangedFile: string | null = null
   if (shouldCheckMassRebuild && prInfo.changed_files === 1) {
     const changedFiles = (
       await github.rest.pulls.listFiles({
@@ -178,22 +176,19 @@ async function checkTargetBranch({
         pull_number,
       })
     ).data
-    isExemptKernelUpdate =
-      changedFiles.length === 1 &&
-      changedFiles[0].filename ===
-        'pkgs/os-specific/linux/kernel/xanmod-kernels.nix'
+    onlyChangedFile =
+      changedFiles.length === 1 ? changedFiles[0].filename : null
   }
 
-  // https://github.com/NixOS/nixpkgs/pull/483194#issuecomment-3793393218
-  const isExemptHomeAssistantUpdate =
-    maxRebuildCount <= 1500 && head === 'wip-home-assistant'
-  const decision = decideTargetBranchReview({
+  const {
+    decision,
+    details: { isExemptKernelUpdate, isExemptHomeAssistantUpdate },
+  } = evaluateTargetBranchPolicy({
     base,
     head,
     maxRebuildCount,
     rebuildsAllTests,
-    isExemptKernelUpdate,
-    isExemptHomeAssistantUpdate,
+    onlyChangedFile,
   })
 
   core.info(
