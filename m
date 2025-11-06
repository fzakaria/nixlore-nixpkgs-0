From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/bot: fix concurrency limit
Date: Thu, 06 Nov 2025 18:03:48 +0000
Message-ID: <459220.patch.64e777a4d9eb@nixpkgs.nixlore.dev>
In-Reply-To: <459220@nixpkgs.nixlore.dev>
References: <459220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459220/commits/64e777a4d9eb1318c44aa673c7a2acbd0dc653b1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was introduced as part of the hotfix PR to avoid hitting API rate
limits - but the condition was wrong. It was supposed to trigger in all
PR contexts, not only for the Test workflow.

(cherry picked from commit a146035a2b1295b2d349fc1762c04cb4fb1e1f0b)
---
 ci/github-script/bot.js | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index 34abe96941fb..2b52955307ae 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -579,7 +579,7 @@ module.exports = async ({ github, context, core, dry }) => {
   // We'll only boost concurrency when we're running many PRs in parallel on a schedule,
   // but not for single PRs. This avoids things going wild, when we accidentally make
   // too many API requests on treewides.
-  const maxConcurrent = context.eventName === 'pull_request' ? 1 : 20
+  const maxConcurrent = context.payload.pull_request ? 1 : 20
 
   await withRateLimit({ github, core, maxConcurrent }, async (stats) => {
     if (context.payload.pull_request) {
