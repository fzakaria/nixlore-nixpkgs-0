From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/bot: fix pagination
Date: Sat, 05 Sep 2026 00:07:41 +0000
Message-ID: <560047.patch.ace4b0e9137e@nixpkgs.nixlore.dev>
In-Reply-To: <560047@nixpkgs.nixlore.dev>
References: <560047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560047/commits/ace4b0e9137e968bc661b0ab7aa477c9de47e339
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2e4bd2166b42278e89fe89ea16cccbe17163f662)
---
 ci/github-script/bot.js | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index 8748bc980c80..c1fba12c00c4 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -689,16 +689,21 @@ export default async ({ github, context, core, dry }) => {
     if (context.payload.pull_request) {
       await handle({ item: context.payload.pull_request, stats })
     } else {
+      // We don't use filters here because that causes GitHub to use an often-outdated index,
+      // resulting in the cursor not being updated, and therefore causing the same PRs
+      // to use up our rate limit over and over again.
       const lastRun = (
         await github.rest.actions.listWorkflowRuns({
           ...context.repo,
           workflow_id: 'bot.yml',
-          event: 'schedule',
-          status: 'success',
-          exclude_pull_requests: true,
-          per_page: 1,
         })
-      ).data.workflow_runs[0]
+      ).data.workflow_runs.find(
+        (run) => run.event === 'schedule' && run.conclusion === 'success',
+      )
+
+      core.info(
+        `Last successful run created at: ${lastRun?.created_at ?? '<n/a>'}`,
+      )
 
       const cutoff = new Date(
         Math.max(
