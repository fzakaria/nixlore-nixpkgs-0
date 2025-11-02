From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] ci/github-script/merge: improve caching of team members
Date: Sun, 02 Nov 2025 15:46:07 +0000
Message-ID: <457832.patch.ecb87ba66a0d@nixpkgs.nixlore.dev>
In-Reply-To: <457832@nixpkgs.nixlore.dev>
References: <457832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457832/commits/ecb87ba66a0d57ad964934fbfdab270c1b6b5987
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes the need to `await` committers further down in the function
and allows re-using the cache for other teams later.

(cherry picked from commit c7766c637f4fe5a59761c293c78e7bc7375c6882)
---
 ci/github-script/merge.js | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index 10e957db0362..1877a296f7e9 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -1,27 +1,32 @@
-// Caching the list of committers saves API requests when running the bot on the schedule and
+// Caching the list of team members saves API requests when running the bot on the schedule and
 // processing many PRs at once.
-let committers
+const members = {}
 
 async function runChecklist({ github, context, pull_request, maintainers }) {
   const pull_number = pull_request.number
 
-  if (!committers) {
+  function getTeamMembers(team_slug) {
     if (context.eventName === 'pull_request') {
       // We have no chance of getting a token in the pull_request context with the right
       // permissions to access the members endpoint below. Thus, we're pretending to have
-      // no committers. This is OK; because this is only for the Test workflow, not for
+      // no members. This is OK; because this is only for the Test workflow, not for
       // real use.
-      committers = new Set()
-    } else {
-      committers = github
+      return new Set()
+    }
+
+    if (!members[team_slug]) {
+      members[team_slug] = github
         .paginate(github.rest.teams.listMembersInOrg, {
           org: context.repo.owner,
-          team_slug: 'nixpkgs-committers',
+          team_slug,
           per_page: 100,
         })
         .then((members) => new Set(members.map(({ id }) => id)))
     }
+
+    return members[team_slug]
   }
+  committers = await getTeamMembers('nixpkgs-committers')
 
   const files = await github.paginate(github.rest.pulls.listFiles, {
     ...context.repo,
@@ -50,7 +55,7 @@ async function runChecklist({ github, context, pull_request, maintainers }) {
     ),
     'PR authored by r-ryantm or committer.':
       pull_request.user.login === 'r-ryantm' ||
-      (await committers).has(pull_request.user.id),
+      committers.has(pull_request.user.id),
     'PR has maintainers eligible for merge.': eligible.size > 0,
   }
 
