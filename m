From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci/github-script/merge: fix with deleted users
Date: Mon, 03 Nov 2025 11:20:19 +0000
Message-ID: <458079.patch.f995d2fe93ce@nixpkgs.nixlore.dev>
In-Reply-To: <458079@nixpkgs.nixlore.dev>
References: <458079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458079/commits/f995d2fe93cefaf5aa295f37c496925b8c6366a2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a deleted user had approved a PR, this will cause the merge-bot to
fail.

(cherry picked from commit 43f3fcc5550741d433fa720c5d7673f1c8fe8b44)
---
 ci/github-script/merge.js | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index c738ecc950f5..d7ed249ce4c3 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -34,7 +34,9 @@ function runChecklist({
           // bad code between the approval and the merge.
           commit_id === pull_request.head.sha,
       )
-      .map(({ user }) => user.id),
+      .map(({ user }) => user?.id)
+      // Some users have been deleted, so filter these out.
+      .filter(Boolean),
   )
 
   const checklist = {
@@ -158,12 +160,14 @@ async function handleMerge({
   )
 
   const comments = events.slice(lastPush + 1).filter(
-    ({ event, body, node_id }) =>
+    ({ event, body, user, node_id }) =>
       ['commented', 'reviewed'].includes(event) &&
       hasMergeCommand(body) &&
+      // Ignore comments where the user has been deleted already.
+      user &&
       // Ignore comments which had already been responded to by the bot.
       !events.some(
-        ({ event, user, body }) =>
+        ({ event, body }) =>
           ['commented'].includes(event) &&
           // We're only testing this hidden reference, but not the author of the comment.
           // We'll just assume that nobody creates comments with this marker on purpose.
