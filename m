From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/bot: avoid downloading expired pagination-cursor artifact
Date: Sat, 22 Nov 2025 20:39:13 +0000
Message-ID: <464097.patch.ed3ce5c93a74@nixpkgs.nixlore.dev>
In-Reply-To: <464097@nixpkgs.nixlore.dev>
References: <464097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464097/commits/ed3ce5c93a74a2879e259bd2a634202592d9a3ed
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the bot job fails for a full day, the pagination-cursor artifact will
have expired - this means the pagination needs to start over and not try
to download the expired artifact.
---
 ci/github-script/bot.js | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index 7d279c42c46e..f178b6028783 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -609,7 +609,7 @@ module.exports = async ({ github, context, core, dry }) => {
         ).data.artifacts[0]
 
         // If the artifact is not available, the next iteration starts at the beginning.
-        if (artifact) {
+        if (artifact && !artifact.expired) {
           stats.artifacts++
 
           const { downloadPath } = await artifactClient.downloadArtifact(
