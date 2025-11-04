From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ci/github-script/merge: switch order of merge operations
Date: Tue, 04 Nov 2025 19:58:28 +0000
Message-ID: <458573.patch.f1b05962a0b4@nixpkgs.nixlore.dev>
In-Reply-To: <458573@nixpkgs.nixlore.dev>
References: <458573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458573/commits/f1b05962a0b459e2c6d3add8c9df8fda14fedc67
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We previously used auto-merge first and then enqueued explicitly on the
assumption that auto-merge would fail if the PR was actually in
mergeable state already. This turned out to be false.

Instead, we currently face the problem of auto-merge sometimes getting
stuck. This seems to happen when, at the time of enabling auto-merge,
the required status checks already passed and the PR would be ready to
go - but sometimes GitHub doesn't do it. This *can* be unblocked by
approving the PR again, which seems to run the internal "let's check
whether we can merge this" procedures on the GitHub side again.

However, we can probably also solve this by just explicitly trying to
enqueue the PR first - and only if that fails, fall back to auto-merge.
I previously argued against that, based on a potential race condition,
in which a PR could become ready to merge between these two requests -
at which point the auto-merge operation would fail, if the original
assumption was true. But since we don't observe this, we might as well
switch.

(cherry picked from commit 747d9e2d348b154162b76b4fc24f10f02ad9e55e)
---
 ci/github-script/merge.js | 42 ++++++++++++++++++---------------------
 1 file changed, 19 insertions(+), 23 deletions(-)

diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index 5f536579f22c..3ebc86d616c2 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -184,49 +184,45 @@ async function handleMerge({
       return 'Merge completed (dry)'
     }
 
-    // Using GraphQL's enablePullRequestAutoMerge mutation instead of the REST
-    // /merge endpoint, because the latter doesn't work with Merge Queues.
-    // This mutation works both with and without Merge Queues.
-    // It doesn't work when there are no required status checks for the target branch.
-    // All development branches have these enabled, so this is a non-issue.
+    // Using GraphQL mutations instead of the REST /merge endpoint, because the latter
+    // doesn't work with Merge Queues. We now have merge queues enabled on all development
+    // branches, so we don't need a fallback for regular merges.
     try {
-      await github.graphql(
+      const resp = await github.graphql(
         `mutation($node_id: ID!, $sha: GitObjectID) {
-          enablePullRequestAutoMerge(input: {
+          enqueuePullRequest(input: {
             expectedHeadOid: $sha,
             pullRequestId: $node_id
           })
-          { clientMutationId }
+          {
+            clientMutationId,
+            mergeQueueEntry { mergeQueue { url } }
+          }
         }`,
         { node_id: pull_request.node_id, sha: pull_request.head.sha },
       )
-      return 'Enabled Auto Merge'
+      return `[Queued](${resp.enqueuePullRequest.mergeQueueEntry.mergeQueue.url}) for merge`
     } catch (e) {
-      log('Auto Merge failed', e.response.errors[0].message)
+      log('Enqueing failed', e.response.errors[0].message)
     }
 
-    // TODO: Observe whether the below is true and whether manual enqueue is actually needed.
-    // Auto-merge doesn't work if the target branch has already run all CI, in which
-    // case the PR must be enqueued explicitly.
-    // We now have merge queues enabled on all development branches, thus don't need a
-    // fallback after this.
+    // If required status checks are not satisfied, yet, the above will fail. In this case
+    // we can enable auto-merge. We could also only use auto-merge, but this often gets
+    // stuck for no apparent reason.
     try {
-      const resp = await github.graphql(
+      await github.graphql(
         `mutation($node_id: ID!, $sha: GitObjectID) {
-          enqueuePullRequest(input: {
+          enablePullRequestAutoMerge(input: {
             expectedHeadOid: $sha,
             pullRequestId: $node_id
           })
-          {
-            clientMutationId,
-            mergeQueueEntry { mergeQueue { url } }
-          }
+          { clientMutationId }
         }`,
         { node_id: pull_request.node_id, sha: pull_request.head.sha },
       )
-      return `[Queued](${resp.enqueuePullRequest.mergeQueueEntry.mergeQueue.url}) for merge`
+      return 'Enabled Auto Merge'
     } catch (e) {
-      log('Enqueing failed', e.response.errors[0].message)
+      log('Auto Merge failed', e.response.errors[0].message)
       throw new Error(e.response.errors[0].message)
     }
   }
