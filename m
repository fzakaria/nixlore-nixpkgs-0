From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ci/github-script/backport: remove 'has: failed backport' once it succeeds
Date: Tue, 03 Nov 2026 20:39:51 +0000
Message-ID: <582819.patch.13d64d21733e@nixpkgs.nixlore.dev>
In-Reply-To: <582819@nixpkgs.nixlore.dev>
References: <582819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582819/commits/13d64d21733e8e7c99c2fb16f7b677834269c114
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The label was only ever added, so it stayed after the cause was fixed and
the Backport workflow was re-run successfully.

Assisted-by: Claude Code (claude-opus-5-5)
---
 ci/github-script/backport.ts | 45 ++++++++++++++++++++++++++++++++----
 1 file changed, 40 insertions(+), 5 deletions(-)

diff --git a/ci/github-script/backport.ts b/ci/github-script/backport.ts
index 8c4e34013f7c..476645393ca6 100644
--- a/ci/github-script/backport.ts
+++ b/ci/github-script/backport.ts
@@ -1,8 +1,15 @@
 // Records the outcome of korthout/backport-action as labels on the source pull request.
+//
+// This runs after every backport attempt: on merge, on a re-run of the workflow, and when another
+// `backport <branch>` label is added. Each attempt covers all `backport <branch>` labels.
+
+const failedLabel = '8.has: failed backport'
+const portedLabel = '8.has: port to stable'
 
 export default async function labelBackport({
   github,
   context,
+  core,
   wasSuccessful,
   createdPullNumbers,
 }: {
@@ -17,15 +24,43 @@ export default async function labelBackport({
   const issue_number = context.payload.pull_request?.number
   if (!issue_number) throw new Error('This is not a pull request.')
 
-  const labels: string[] = []
-  if (createdPullNumbers.trim() !== '') labels.push('8.has: port to stable')
-  if (wasSuccessful === 'false') labels.push('8.has: failed backport')
+  // Not context.payload.pull_request.labels: a re-run reuses the original event payload,
+  // which predates any label added by an earlier attempt.
+  const before = new Set(
+    (
+      await github.paginate(github.rest.issues.listLabelsOnIssue, {
+        ...context.repo,
+        issue_number,
+      })
+    ).map(({ name }) => name),
+  )
+
+  const after = new Set(before)
+
+  if (createdPullNumbers.trim() !== '') after.add(portedLabel)
 
-  if (labels.length > 0) {
+  // A target that already has a backport pull request, or already contains the changes, is
+  // skipped rather than failed. So 'true' means nothing is outstanding, and a successful
+  // re-run clears the failure from an earlier attempt.
+  if (wasSuccessful === 'false') after.add(failedLabel)
+  if (wasSuccessful === 'true') after.delete(failedLabel)
+
+  const added = [...after.difference(before)]
+  if (added.length > 0) {
+    core.info(`Adding labels: ${added.join(', ')}`)
     await github.rest.issues.addLabels({
       ...context.repo,
       issue_number,
-      labels,
+      labels: added,
+    })
+  }
+
+  for (const name of before.difference(after)) {
+    core.info(`Removing label: ${name}`)
+    await github.rest.issues.removeLabel({
+      ...context.repo,
+      issue_number,
+      name,
     })
   }
 }
