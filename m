From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/bot: handle deleted maintainer accounts gracefully
Date: Tue, 20 Jan 2026 22:18:53 +0000
Message-ID: <482093.patch.bca1abdd5c27@nixpkgs.nixlore.dev>
In-Reply-To: <482093@nixpkgs.nixlore.dev>
References: <482093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482093/commits/bca1abdd5c27d39ea630de4e5701bda08940d4df
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a maintainer deletes their GitHub account, the bot would crash with a 404 error when trying to fetch their user info via `/user/{id}`.

This caused the scheduled bot workflow to fail repeatedly until manual intervention (e.g., closing/reopening the affected PR to clear the requested reviewer).

Fix by returning null from getUser() for 404 responses and filtering out null users when building the reviewers list.

(cherry picked from commit e6e6c544aeedee56f09dbd4ede2780015727ab08)
---
 ci/github-script/bot.js       |  5 +++++
 ci/github-script/reviewers.js | 12 +++++++++---
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index f178b6028783..f0155e8edd1c 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -133,6 +133,11 @@ module.exports = async ({ github, context, core, dry }) => {
           id,
         })
         .then((resp) => resp.data)
+        .catch((e) => {
+          // User may have deleted their account
+          if (e.status === 404) return null
+          throw e
+        })
     }
 
     return users[id]
diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
index b581f3c20755..d10b9f6a98e2 100644
--- a/ci/github-script/reviewers.js
+++ b/ci/github-script/reviewers.js
@@ -42,9 +42,15 @@ async function handleReviewers({
   }
 
   const users = new Set([
-    ...(await Promise.all(
-      maintainers.map(async (id) => (await getUser(id)).login.toLowerCase()),
-    )),
+    ...(
+      await Promise.all(
+        maintainers.map(async (id) => {
+          const user = await getUser(id)
+          // User may have deleted their account
+          return user?.login?.toLowerCase()
+        }),
+      )
+    ).filter(Boolean),
     ...owners
       .filter((handle) => handle && !handle.includes('/'))
       .map((handle) => handle.toLowerCase()),
