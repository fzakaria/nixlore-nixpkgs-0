From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci: fix "needs: reviewer" label being removed after self review
Date: Sun, 09 Nov 2025 15:06:42 +0000
Message-ID: <460071.patch.16317c52f713@nixpkgs.nixlore.dev>
In-Reply-To: <460071@nixpkgs.nixlore.dev>
References: <460071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460071/commits/16317c52f713b0e3a8c83adab1efd003815be78a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb8cfea79d7cee6287e4752452824c00963a5f87)
---
 ci/github-script/bot.js | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index 2b52955307ae..65db03ffaee5 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -210,7 +210,7 @@ module.exports = async ({ github, context, core, dry }) => {
       }
     }
 
-    // Check for any human reviews other than GitHub actions and other GitHub apps.
+    // Check for any human reviews other than the PR author, GitHub actions and other GitHub apps.
     // Accounts could be deleted as well, so don't count them.
     const reviews = (
       await github.paginate(github.rest.pulls.listReviews, {
@@ -218,7 +218,11 @@ module.exports = async ({ github, context, core, dry }) => {
         pull_number,
       })
     ).filter(
-      (r) => r.user && !r.user.login.endsWith('[bot]') && r.user.type !== 'Bot',
+      (r) =>
+        r.user &&
+        !r.user.login.endsWith('[bot]') &&
+        r.user.type !== 'Bot' &&
+        r.user.id !== pull_request.user?.id,
     )
 
     const approvals = new Set(
