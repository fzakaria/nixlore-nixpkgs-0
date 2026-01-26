From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] ci/github-script/reviews: enable typescript
Date: Mon, 26 Jan 2026 23:21:53 +0000
Message-ID: <484208.patch.b9712d47a310@nixpkgs.nixlore.dev>
In-Reply-To: <484208@nixpkgs.nixlore.dev>
References: <484208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484208/commits/b9712d47a310f9f964d2cc50bf3a87e8089c6054
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3fb23e683762fe516331c1b42fb5270697d6c315)
---
 ci/github-script/reviews.js | 36 +++++++++++++++++++++++++++---------
 1 file changed, 27 insertions(+), 9 deletions(-)

diff --git a/ci/github-script/reviews.js b/ci/github-script/reviews.js
index e2880f3c5a01..786073da2995 100644
--- a/ci/github-script/reviews.js
+++ b/ci/github-script/reviews.js
@@ -1,3 +1,5 @@
+// @ts-check
+
 const eventToState = {
   COMMENT: 'COMMENTED',
   REQUEST_CHANGES: 'CHANGES_REQUESTED',
@@ -6,13 +8,17 @@ const eventToState = {
 /**
  * @param {{
  *  github: InstanceType<import('@actions/github/lib/utils').GitHub>,
- *  context: import('@actions/github/lib/context').Context
- *  core: import('@actions/core')
- *  dry: boolean
- * }} CheckTargetBranchProps
+ *  context: import('@actions/github/lib/context').Context,
+ *  core: import('@actions/core'),
+ *  dry: boolean,
+ * }} DismissReviewsProps
  */
-async function dismissReviews({ github, context, dry }) {
-  const pull_number = context.payload.pull_request.number
+async function dismissReviews({ github, context, core, dry }) {
+  const pull_number = context.payload.pull_request?.number
+  if (!pull_number) {
+    core.warning('dismissReviews called outside of pull_request context')
+    return
+  }
 
   if (dry) {
     return
@@ -49,6 +55,16 @@ async function dismissReviews({ github, context, dry }) {
   )
 }
 
+/**
+ * @param {{
+ *  github: InstanceType<import('@actions/github/lib/utils').GitHub>,
+ *  context: import('@actions/github/lib/context').Context
+ *  core: import('@actions/core'),
+ *  dry: boolean,
+ *  body: string,
+ *  event: keyof eventToState,
+ * }} PostReviewProps
+ */
 async function postReview({
   github,
   context,
@@ -57,7 +73,11 @@ async function postReview({
   body,
   event = 'REQUEST_CHANGES',
 }) {
-  const pull_number = context.payload.pull_request.number
+  const pull_number = context.payload.pull_request?.number
+  if (!pull_number) {
+    core.warning('postReview called outside of pull_request context')
+    return
+  }
 
   const pendingReview = (
     await github.paginate(github.rest.pulls.listReviews, {
@@ -67,8 +87,6 @@ async function postReview({
   ).find(
     (review) =>
       review.user?.login === 'github-actions[bot]' &&
-      // If a review is still pending, we can just update this instead
-      // of posting a new one.
       review.state === eventToState[event],
   )
 
