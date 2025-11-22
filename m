From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] ci/github-script/reviewers: convert all usernames to lowercase
Date: Sat, 22 Nov 2025 20:23:16 +0000
Message-ID: <464088.patch.ebf0eac11541@nixpkgs.nixlore.dev>
In-Reply-To: <464088@nixpkgs.nixlore.dev>
References: <464088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464088/commits/ebf0eac11541e54fdb17225c633c471d86dd8918
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should fix https://github.com/nixos/nixpkgs/pull/463686#issuecomment-3563126753

(cherry picked from commit a88711a02d21b2ee88911034cefe0c6165d46f4d)
---
 ci/github-script/reviewers.js | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
index 07a77a5fec0d..7210a1b60224 100644
--- a/ci/github-script/reviewers.js
+++ b/ci/github-script/reviewers.js
@@ -14,7 +14,7 @@ async function handleReviewers({
   const pull_number = pull_request.number
 
   const requested_reviewers = new Set(
-    pull_request.requested_reviewers.map(({ login }) => login),
+    pull_request.requested_reviewers.map(({ login }) => login.toLowerCase()),
   )
   log(
     'reviewers - requested_reviewers',
@@ -22,7 +22,7 @@ async function handleReviewers({
   )
 
   const existing_reviewers = new Set(
-    reviews.map(({ user }) => user?.login).filter(Boolean),
+    reviews.map(({ user }) => user?.login.toLowerCase()).filter(Boolean),
   )
   log(
     'reviewers - existing_reviewers',
@@ -43,7 +43,7 @@ async function handleReviewers({
 
   const users = new Set([
     ...(await Promise.all(
-      maintainers.map(async (id) => (await getUser(id)).login),
+      maintainers.map(async (id) => (await getUser(id)).login.toLowerCase()),
     )),
     ...owners.filter((handle) => handle && !handle.includes('/')),
   ])
@@ -60,14 +60,14 @@ async function handleReviewers({
   const team_members = new Set(
     (await Promise.all(Array.from(teams, getTeamMembers)))
       .flat(1)
-      .map(({ login }) => login),
+      .map(({ login }) => login.toLowerCase()),
   )
   log('reviewers - team_members', Array.from(team_members).join(', '))
 
   const new_reviewers = users
     .union(team_members)
     // We can't request a review from the author.
-    .difference(new Set([pull_request.user?.login]))
+    .difference(new Set([pull_request.user?.login.toLowerCase()]))
   log('reviewers - new_reviewers', Array.from(new_reviewers).join(', '))
 
   // Filter users to repository collaborators. If they're not, they can't be requested
