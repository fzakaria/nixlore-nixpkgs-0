From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/reviewers: keep team members when revoking stale requests
Date: Mon, 18 May 2026 17:57:26 +0000
Message-ID: <521656.patch.4456d8d3bdcc@nixpkgs.nixlore.dev>
In-Reply-To: <521656@nixpkgs.nixlore.dev>
References: <521656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521656/commits/4456d8d3bdcc82643c5e03811dd50c37cc312302
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
https://redirect.github.com/NixOS/nixpkgs/pull/519758#issuecomment-4478985966
(cherry picked from commit b721b82180ec6f975c65e6efaab574df24416a33)
---
 ci/github-script/bot.js       |  1 +
 ci/github-script/reviewers.js | 22 +++++++++++++++++++++-
 2 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index 0fa2851ff38b..d7602c627977 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -494,6 +494,7 @@ module.exports = async ({ github, context, core, dry }) => {
           owners,
           getUser,
           getTeam,
+          getTeamMembers,
         })
       }
     }
diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
index 6fc6ede00f96..41b9f9228536 100644
--- a/ci/github-script/reviewers.js
+++ b/ci/github-script/reviewers.js
@@ -12,6 +12,7 @@ async function handleReviewers({
   owners,
   getUser,
   getTeam,
+  getTeamMembers,
 }) {
   const pull_number = pull_request.number
 
@@ -158,6 +159,25 @@ async function handleReviewers({
   )
   log('reviewers - teams_not_yet_reached', teams_not_yet_reached.join(', '))
 
+  // Also keep members of teams_to_reach: GitHub's per-team code-review-assignment
+  // can turn a team request into individual bot-attributed adds.
+  const team_member_logins = new Set(
+    (
+      await Promise.all(
+        Array.from(teams_to_reach, async (slug) => {
+          const ms = await getTeamMembers(slug)
+          return ms.map(({ login }) => login.toLowerCase())
+        }),
+      )
+    ).flat(),
+  )
+  log(
+    'reviewers - team_member_logins',
+    Array.from(team_member_logins).join(', '),
+  )
+
+  const users_to_keep = users_to_reach.union(team_member_logins)
+
   // The usernames of bots that make review requests we may auto-revoke.
   const revokable_requesters = ['github-actions[bot]', 'nixpkgs-ci[bot]']
 
@@ -183,7 +203,7 @@ async function handleReviewers({
   // Pending requests no longer in the to_reach set, excluding the engaged
   // and anything not requested by our own bot.
   const users_to_remove = Array.from(
-    pending_users.difference(users_to_reach).difference(users_engaged),
+    pending_users.difference(users_to_keep).difference(users_engaged),
   ).filter((login) =>
     revokable_requesters.includes(last_request_actor_for_user.get(login)),
   )
