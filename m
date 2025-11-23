From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/merge: disallow committers from using merge bot
Date: Sun, 23 Nov 2025 03:54:54 +0000
Message-ID: <464170.patch.fda76dad92d9@nixpkgs.nixlore.dev>
In-Reply-To: <464170@nixpkgs.nixlore.dev>
References: <464170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464170/commits/fda76dad92d94d8a4c2e02326f5f14db5a949404
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Committers should simply press the merge button instead.

Context: https://redirect.github.com/NixOS/nixpkgs/pull/464170

Co-authored-by: Matt Sturgeon <matt@sturgeon.me.uk>
---
 ci/github-script/merge.js | 46 ++++++++++++++++++++++++++++++++++-----
 1 file changed, 40 insertions(+), 6 deletions(-)

diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index 14d6fd3762ab..353a61ac7bb1 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -20,12 +20,20 @@ function runChecklist({
     .map(({ filename }) => filename.split('/')[3])
     .filter(Boolean)
 
-  const eligible = !packages.length
+  // These maintainers may be committers too
+  // (and therefore not actually eligible to use the merge bot)
+  const relevantMaintainers = !packages.length
     ? new Set()
     : packages
         .map((pkg) => new Set(maintainers[pkg]))
         .reduce((acc, cur) => acc?.intersection(cur) ?? cur)
 
+  const relevantCommitters = relevantMaintainers.intersection(committers)
+
+  // We don't allow committers to use the merge bot
+  // (because they can merge it themselves anyways).
+  const eligible = relevantMaintainers.difference(relevantCommitters)
+
   const approvals = new Set(
     events
       .filter(
@@ -59,15 +67,18 @@ function runChecklist({
     checklist[
       `${user.login} is a member of [@NixOS/nixpkgs-maintainers](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers).`
     ] = userIsMaintainer
+    checklist[`${user.login} is not a committer.`] = !committers.has(user.id)
     if (allByName) {
       // We can only determine the below, if all packages are in by-name, since
       // we can't reliably relate changed files to packages outside by-name.
       checklist[`${user.login} is a maintainer of all touched packages.`] =
-        eligible.has(user.id)
+        relevantMaintainers.has(user.id)
     }
   } else {
     // This is only used when no user is passed, i.e. for labeling.
-    checklist['PR has maintainers eligible to merge.'] = eligible.size > 0
+    checklist[
+      'PR has non-committer maintainers eligible to merge using the merge bot.'
+    ] = eligible.size > 0
   }
 
   const result = Object.values(checklist).every((v) =>
@@ -75,11 +86,14 @@ function runChecklist({
   )
 
   log('checklist', JSON.stringify(checklist))
-  log('eligible', JSON.stringify(Array.from(eligible)))
+  log('relevantMaintainers', JSON.stringify(Array.from(relevantMaintainers)))
+  log('relevantCommitters', JSON.stringify(Array.from(relevantCommitters)))
+  log('eligible', JSON.stringify(eligible))
   log('result', result)
 
   return {
     checklist,
+    relevantCommitters,
     eligible,
     result,
   }
@@ -258,7 +272,7 @@ async function handleMerge({
       }
     }
 
-    const { result, eligible, checklist } = runChecklist({
+    const { result, eligible, relevantCommitters, checklist } = runChecklist({
       committers,
       events,
       files,
@@ -294,12 +308,32 @@ async function handleMerge({
       )
       body.push(
         '> [!TIP]',
-        '> Maintainers eligible to merge are:',
+        '> Maintainers eligible to merge using the merge bot are:',
+        ...users.map((login) => `> - ${login}`),
+        '',
+      )
+    }
+
+    if (relevantCommitters.size > 0) {
+      const users = await Promise.all(
+        Array.from(relevantCommitters, async (id) => (await getUser(id)).login),
+      )
+      body.push(
+        '> [!TIP]',
+        '> Maintainers who are also committers are:',
         ...users.map((login) => `> - ${login}`),
         '',
       )
     }
 
+    if (committers.has(comment.user.id)) {
+      body.push(
+        '> [!TIP]',
+        '> Committers should merge themselves, without using the merge bot.',
+        '',
+      )
+    }
+
     if (result) {
       await react('ROCKET')
       try {
