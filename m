From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] ci/github-script/merge: log when queuing/enabling merge
Date: Sun, 15 Mar 2026 17:04:53 +0000
Message-ID: <500139.patch.ef2d0ea5dfe7@nixpkgs.nixlore.dev>
In-Reply-To: <500139@nixpkgs.nixlore.dev>
References: <500139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500139/commits/ef2d0ea5dfe7b6785fd46a66fb0476c5e49f9b1f
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a8fce8701cc31910e83edc57b4fe8b64ea7a2d65)
---
 ci/github-script/merge.js | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index f0867ab3eae2..964201bc3d9e 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -194,6 +194,7 @@ async function handleMerge({
         }`,
         { node_id: pull_request.node_id, sha: pull_request.head.sha },
       )
+      log('merge', 'Queued for merge')
       return [
         `:heavy_check_mark: [Queued](${resp.enqueuePullRequest.mergeQueueEntry.mergeQueue.url}) for merge (#306934)`,
       ]
@@ -215,6 +216,7 @@ async function handleMerge({
         }`,
         { node_id: pull_request.node_id, sha: pull_request.head.sha },
       )
+      log('merge', 'Auto-merge enabled')
       return [
         `:heavy_check_mark: Enabled Auto Merge (#306934)`,
         '',
