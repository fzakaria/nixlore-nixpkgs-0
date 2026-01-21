From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ci(bot): add fork compatibility for team lookups
Date: Wed, 21 Jan 2026 23:52:44 +0000
Message-ID: <482478.patch.033eccc028fb@nixpkgs.nixlore.dev>
In-Reply-To: <482478@nixpkgs.nixlore.dev>
References: <482478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482478/commits/033eccc028fb63d3537d3383041d7009b3466ec3
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forks don't have NixOS teams, return empty list to avoid 404.
---
 ci/github-script/bot.js | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index 415593c7aec4..f812df3c565f 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -121,6 +121,11 @@ module.exports = async ({ github, context, core, dry }) => {
       return []
     }
 
+    // Forks don't have NixOS teams, return empty list
+    if (isFork) {
+      return []
+    }
+
     if (!members[team_slug]) {
       members[team_slug] = github.paginate(github.rest.teams.listMembersInOrg, {
         org: context.repo.owner,
