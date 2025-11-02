From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci/github-script/merge: restructure head SHA check
Date: Sun, 02 Nov 2025 19:08:07 +0000
Message-ID: <457881.patch.f82041291140@nixpkgs.nixlore.dev>
In-Reply-To: <457881@nixpkgs.nixlore.dev>
References: <457881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457881/commits/f82041291140dc698b6ddcce5ceee76033f6eda5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it was already the case that only merge comments *after* the
latest push were acted on, the logic wasn't easy to understand. This
change should make it more obvious, specially in combination with the
next commit, that all steps (comments, approvals, merge) must happen on
the same SHA - the current head SHA of the PR.

(cherry picked from commit 9a637aa7a439739120b0a9c80435c3dc6b1ddb68)
---
 ci/github-script/merge.js | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index eb122a5a188d..51e76d5491b5 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -136,14 +136,13 @@ async function handleMerge({
   })
 
   // Only look through comments *after* the latest (force) push.
-  const latestChange = events.findLast(({ event }) =>
-    ['committed', 'head_ref_force_pushed'].includes(event),
-  ) ?? { sha: pull_request.head.sha }
-  const latestSha = latestChange.sha ?? latestChange.commit_id
-  log('latest sha', latestSha)
-  const latestIndex = events.indexOf(latestChange)
-
-  const comments = events.slice(latestIndex + 1).filter(
+  const lastPush = events.findLastIndex(
+    ({ event, sha, commit_id }) =>
+      ['committed', 'head_ref_force_pushed'].includes(event) &&
+      (sha ?? commit_id) === pull_request.head.sha,
+  )
+
+  const comments = events.slice(lastPush + 1).filter(
     ({ event, body, node_id }) =>
       ['commented', 'reviewed'].includes(event) &&
       hasMergeCommand(body) &&
@@ -178,7 +177,7 @@ async function handleMerge({
           })
           { clientMutationId }
         }`,
-        { node_id: pull_request.node_id, sha: latestSha },
+        { node_id: pull_request.node_id, sha: pull_request.head.sha },
       )
       return 'Enabled Auto Merge'
     } catch (e) {
@@ -202,7 +201,7 @@ async function handleMerge({
             mergeQueueEntry { mergeQueue { url } }
           }
         }`,
-        { node_id: pull_request.node_id, sha: latestSha },
+        { node_id: pull_request.node_id, sha: pull_request.head.sha },
       )
       return `[Queued](${resp.enqueuePullRequest.mergeQueueEntry.mergeQueue.url}) for merge`
     } catch (e) {
