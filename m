From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ci/github-script/merge: list eligible users in comment
Date: Tue, 04 Nov 2025 19:58:31 +0000
Message-ID: <458573.patch.30ca08c4b8a4@nixpkgs.nixlore.dev>
In-Reply-To: <458573@nixpkgs.nixlore.dev>
References: <458573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458573/commits/30ca08c4b8a4ad76d30be835b9a4ebb1f204ce9f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a user tries to merge a PR, but is not allowed to, it is helpful to
explicitly list the users who *are* allowed. This helps explaining *why*
the merge-eligible label was set.

I objected to this proposal before, because it would incur too many API
requests. But after we have restructured the checklist, this is not
actually true anymore - we can now sensibly run this only when a comment
is posted and not whenever we check a PR for eligibility.

(cherry picked from commit 1e6124a504ea2d4ba01039968b00ae670fde3b07)
---
 ci/github-script/bot.js   | 19 +++++++++++++++++++
 ci/github-script/merge.js | 16 +++++++++++++++-
 2 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index 89a73fdf7d83..54d6776e80e3 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -119,6 +119,24 @@ module.exports = async ({ github, context, core, dry }) => {
     return members[team_slug]
   }
 
+  // Caching users saves API requests when running the bot on the schedule and processing
+  // many PRs at once. It also helps to encapsulate the special logic we need, because
+  // actions/github doesn't support that endpoint fully, yet.
+  const users = {}
+  function getUser(id) {
+    if (!users[id]) {
+      users[id] = github
+        .request({
+          method: 'GET',
+          url: '/user/{id}',
+          id,
+        })
+        .then((resp) => resp.data)
+    }
+
+    return users[id]
+  }
+
   async function handlePullRequest({ item, stats, events }) {
     const log = (k, v) => core.info(`PR #${item.number} - ${k}: ${v}`)
 
@@ -145,6 +163,7 @@ module.exports = async ({ github, context, core, dry }) => {
       events,
       maintainers,
       getTeamMembers,
+      getUser,
     })
 
     // When the same change has already been merged to the target branch, a PR will still be
diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index 8a6789a30544..688a7928fe97 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -80,6 +80,7 @@ function runChecklist({
 
   return {
     checklist,
+    eligible,
     result,
   }
 }
@@ -119,6 +120,7 @@ async function handleMerge({
   events,
   maintainers,
   getTeamMembers,
+  getUser,
 }) {
   const pull_number = pull_request.number
 
@@ -240,7 +242,7 @@ async function handleMerge({
       }
     }
 
-    const { result, checklist } = runChecklist({
+    const { result, eligible, checklist } = runChecklist({
       committers,
       events,
       files,
@@ -270,6 +272,18 @@ async function handleMerge({
       '',
     ]
 
+    if (eligible.size > 0 && !eligible.has(comment.user.id)) {
+      const users = await Promise.all(
+        Array.from(eligible, async (id) => (await getUser(id)).login),
+      )
+      body.push(
+        '> [!TIP]',
+        '> Maintainers eligible to merge are:',
+        ...users.map((login) => `> - ${login}`),
+        '',
+      )
+    }
+
     if (result) {
       await react('ROCKET')
       try {
