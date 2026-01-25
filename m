From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ci(bot): add fork compatibility for team lookups
Date: Sun, 25 Jan 2026 20:41:50 +0000
Message-ID: <483755.patch.6fea010dfe98@nixpkgs.nixlore.dev>
In-Reply-To: <483755@nixpkgs.nixlore.dev>
References: <483755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483755/commits/6fea010dfe9829efb9d2bc28096df726fde089b5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forks don't have NixOS teams, return empty list to avoid 404.

(cherry picked from commit 033eccc028fb63d3537d3383041d7009b3466ec3)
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
