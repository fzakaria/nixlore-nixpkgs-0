From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ci/github-script/bot: limit concurrency in PR runs
Date: Thu, 06 Nov 2025 15:59:38 +0000
Message-ID: <459184.patch.59923caae0c7@nixpkgs.nixlore.dev>
In-Reply-To: <459184@nixpkgs.nixlore.dev>
References: <459184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459184/commits/59923caae0c773e16df10ca24ea7c6851f4b93f8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This lead to reaching secondary API limits in a treewide recently, so we
better limit it to where we actually need it.

(cherry picked from commit cd7f83638e0e96f667ce904a3f0363967f654cef)
---
 ci/github-script/bot.js | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index c66a91583140..34abe96941fb 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -576,7 +576,10 @@ module.exports = async ({ github, context, core, dry }) => {
 
   // Controls level of parallelism. Applies to both the number of concurrent requests
   // as well as the number of concurrent workers going through the list of PRs.
-  const maxConcurrent = 20
+  // We'll only boost concurrency when we're running many PRs in parallel on a schedule,
+  // but not for single PRs. This avoids things going wild, when we accidentally make
+  // too many API requests on treewides.
+  const maxConcurrent = context.eventName === 'pull_request' ? 1 : 20
 
   await withRateLimit({ github, core, maxConcurrent }, async (stats) => {
     if (context.payload.pull_request) {
