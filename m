From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/github-script/reminders: don't remind on cherry-picks
Date: Wed, 14 Oct 2026 06:39:07 +0000
Message-ID: <573914.patch.d278561f4235@nixpkgs.nixlore.dev>
In-Reply-To: <573914@nixpkgs.nixlore.dev>
References: <573914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573914/commits/d278561f423577047d59f1ff79159d434c2f2b36
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses https://github.com/NixOS/nixpkgs/pull/562912#issuecomment-6101844681

(cherry picked from commit 9e37f67efc896c6101fe196f7be4e4e1996b236d)
---
 .github/workflows/check.yml   |  4 ++++
 ci/github-script/reminders.ts | 40 ++++++++++++++++++++++++++++++-----
 2 files changed, 39 insertions(+), 5 deletions(-)

diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
index 06f9fa8d8e90..e426cfeda106 100644
--- a/.github/workflows/check.yml
+++ b/.github/workflows/check.yml
@@ -154,6 +154,10 @@ jobs:
           sparse-checkout: |
             ci/github-script
 
+      - name: Install dependencies
+        run: npm ci --package-lock-only=false --no-audit bottleneck
+        working-directory: trusted/ci/github-script
+
       - uses: actions/create-github-app-token@bcd2ba49218906704ab6c1aa796996da409d3eb1 # v3.2.0
         if: github.event_name != 'pull_request' && vars.NIXPKGS_CI_CLIENT_ID
         id: app-token
diff --git a/ci/github-script/reminders.ts b/ci/github-script/reminders.ts
index 98d58af95da4..01fbfd69f3c7 100644
--- a/ci/github-script/reminders.ts
+++ b/ci/github-script/reminders.ts
@@ -3,6 +3,7 @@ import path from 'node:path'
 import type * as actionsCore from '@actions/core'
 import type { context as actionsContext } from '@actions/github'
 import type { GitHub } from '@actions/github/lib/utils'
+import { cherryPickedFromSha, shaIsInDevelopmentBranch } from './commits.ts'
 import { getCommitDetailsForPR } from './get-pr-commit-details.ts'
 import { dismissReviews, postReview } from './reviews.ts'
 import { classify } from './supportedBranches.ts'
@@ -63,12 +64,12 @@ export default async function postReminders({
     return
   }
 
-  const baseBranchType = classify(
+  const { type: baseBranchType, stable } = classify(
     pr.base.ref.replace(/^refs\/heads\//, ''),
-  ).type
-  const headBranchType = classify(
+  )
+  const { type: headBranchType } = classify(
     pr.head.ref.replace(/^refs\/heads\//, ''),
-  ).type
+  )
 
   if (
     baseBranchType.includes('development') &&
@@ -85,7 +86,36 @@ export default async function postReminders({
   }
 
   const details = await getCommitDetailsForPR({ core, pr, repoPath })
-  const changedPaths = details.flatMap(({ changedPaths }) => changedPaths)
+  let changedPaths: string[]
+  if (stable && details.length < 250) {
+    const prCommits = await github.paginate(github.rest.pulls.listCommits, {
+      ...context.repo,
+      pull_number,
+    })
+    changedPaths = (
+      await Promise.all(
+        prCommits.map(async ({ files, commit }) => {
+          // Ignore cherry-picks from development branches to stable branches
+          const original_sha = cherryPickedFromSha(commit.message)
+          if (
+            !files ||
+            (original_sha &&
+              (await shaIsInDevelopmentBranch({
+                github,
+                context,
+                sha: original_sha,
+              })))
+          ) {
+            return []
+          } else {
+            return files?.map(({ filename }) => filename)
+          }
+        }),
+      )
+    ).flat(1)
+  } else {
+    changedPaths = details.flatMap(({ changedPaths }) => changedPaths)
+  }
 
   for (const { key, paths } of reminders) {
     if (matchesAny(changedPaths, paths)) {
