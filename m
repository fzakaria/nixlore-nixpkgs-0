From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] ci/github-script/merge: move all conditions into runChecklist
Date: Sun, 02 Nov 2025 15:46:09 +0000
Message-ID: <457832.patch.8c5df843a0a3@nixpkgs.nixlore.dev>
In-Reply-To: <457832@nixpkgs.nixlore.dev>
References: <457832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457832/commits/8c5df843a0a32bf4903d1c1804cd2a396077ad8d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No special casing anymore, all conditions are in the same place. This
also has the benefit of hiding the "has maintainers eligible for merge"
condition from comments, because it is only really relevant for
labeling.

(cherry picked from commit 6a3c294f6f0f3c171746434e1753a1a7fc153ffb)
---
 ci/github-script/merge.js | 56 ++++++++++++++++++++++++++-------------
 1 file changed, 38 insertions(+), 18 deletions(-)

diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index 481ea105f37b..255446c457b2 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -1,4 +1,12 @@
-function runChecklist({ committers, files, pull_request, log, maintainers }) {
+function runChecklist({
+  committers,
+  files,
+  pull_request,
+  log,
+  maintainers,
+  user,
+  userIsMaintainer,
+}) {
   const packages = files
     .filter(({ filename }) => filename.startsWith('pkgs/by-name/'))
     .map(({ filename }) => filename.split('/')[3])
@@ -21,7 +29,16 @@ function runChecklist({ committers, files, pull_request, log, maintainers }) {
     'PR authored by r-ryantm or committer.':
       pull_request.user.login === 'r-ryantm' ||
       committers.has(pull_request.user.id),
-    'PR has maintainers eligible for merge.': eligible.size > 0,
+  }
+
+  if (user) {
+    checklist[`${user.login} can use the merge bot.`] = userIsMaintainer
+    checklist[
+      `${user.login} is eligible to merge changes to the touched packages.`
+    ] = eligible.has(user.id)
+  } else {
+    // This is only used when no user is passed, i.e. for labeling.
+    checklist['PR has maintainers eligible to merge.'] = eligible.size > 0
   }
 
   const result = Object.values(checklist).every(Boolean)
@@ -32,7 +49,6 @@ function runChecklist({ committers, files, pull_request, log, maintainers }) {
 
   return {
     checklist,
-    eligible,
     result,
   }
 }
@@ -107,14 +123,6 @@ async function handleMerge({
     per_page: 100,
   })
 
-  const { checklist, eligible, result } = runChecklist({
-    committers,
-    files,
-    pull_request,
-    log,
-    maintainers,
-  })
-
   // Only look through comments *after* the latest (force) push.
   const latestChange = events.findLast(({ event }) =>
     ['committed', 'head_ref_force_pushed'].includes(event),
@@ -224,9 +232,15 @@ async function handleMerge({
       }
     }
 
-    const canUseMergeBot = await isMaintainer(comment.user.login)
-    const isEligible = eligible.has(comment.user.id)
-    const canMerge = result && canUseMergeBot && isEligible
+    const { result, checklist } = runChecklist({
+      committers,
+      files,
+      pull_request,
+      log,
+      maintainers,
+      user: comment.user,
+      userIsMaintainer: await isMaintainer(comment.user.login),
+    })
 
     const body = [
       `<!-- comment: ${comment.node_id} -->`,
@@ -235,12 +249,10 @@ async function handleMerge({
       ...Object.entries(checklist).map(
         ([msg, res]) => `- :${res ? 'white_check_mark' : 'x'}: ${msg}`,
       ),
-      `- :${canUseMergeBot ? 'white_check_mark' : 'x'}: ${comment.user.login} can use the merge bot.`,
-      `- :${isEligible ? 'white_check_mark' : 'x'}: ${comment.user.login} is eligible to merge changes to the touched packages.`,
       '',
     ]
 
-    if (canMerge) {
+    if (result) {
       await react('ROCKET')
       try {
         body.push(`:heavy_check_mark: ${await merge()} (#306934)`)
@@ -264,9 +276,17 @@ async function handleMerge({
       })
     }
 
-    if (canMerge) break
+    if (result) break
   }
 
+  const { result } = runChecklist({
+    committers,
+    files,
+    pull_request,
+    log,
+    maintainers,
+  })
+
   // Returns a boolean, which indicates whether the PR is merge-bot eligible in principle.
   // This is used to set the respective label in bot.js.
   return result
