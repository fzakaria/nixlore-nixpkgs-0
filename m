From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ci/github-script/reviews: allow leaving review comments
Date: Mon, 19 Jan 2026 19:21:51 +0000
Message-ID: <481734.patch.db28b7e1073f@nixpkgs.nixlore.dev>
In-Reply-To: <481734@nixpkgs.nixlore.dev>
References: <481734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481734/commits/db28b7e1073f55b6d1140b4111b658d898c339a0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0ba1ea61e32e1af98324311932d91d6caba4cc94)
---
 ci/github-script/reviews.js | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/ci/github-script/reviews.js b/ci/github-script/reviews.js
index ef8f4272c02c..e2880f3c5a01 100644
--- a/ci/github-script/reviews.js
+++ b/ci/github-script/reviews.js
@@ -1,3 +1,16 @@
+const eventToState = {
+  COMMENT: 'COMMENTED',
+  REQUEST_CHANGES: 'CHANGES_REQUESTED',
+}
+
+/**
+ * @param {{
+ *  github: InstanceType<import('@actions/github/lib/utils').GitHub>,
+ *  context: import('@actions/github/lib/context').Context
+ *  core: import('@actions/core')
+ *  dry: boolean
+ * }} CheckTargetBranchProps
+ */
 async function dismissReviews({ github, context, dry }) {
   const pull_number = context.payload.pull_request.number
 
@@ -36,7 +49,14 @@ async function dismissReviews({ github, context, dry }) {
   )
 }
 
-async function postReview({ github, context, core, dry, body }) {
+async function postReview({
+  github,
+  context,
+  core,
+  dry,
+  body,
+  event = 'REQUEST_CHANGES',
+}) {
   const pull_number = context.payload.pull_request.number
 
   const pendingReview = (
@@ -49,7 +69,7 @@ async function postReview({ github, context, core, dry, body }) {
       review.user?.login === 'github-actions[bot]' &&
       // If a review is still pending, we can just update this instead
       // of posting a new one.
-      review.state === 'CHANGES_REQUESTED',
+      review.state === eventToState[event],
   )
 
   if (dry) {
@@ -69,7 +89,7 @@ async function postReview({ github, context, core, dry, body }) {
       await github.rest.pulls.createReview({
         ...context.repo,
         pull_number,
-        event: 'REQUEST_CHANGES',
+        event,
         body,
       })
     }
