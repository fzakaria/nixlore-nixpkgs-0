From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/bot: don't attempt to fetch pagination cursor if it's expired
Date: Sat, 22 Nov 2025 20:46:44 +0000
Message-ID: <464098.patch.0eb7f2db8d86@nixpkgs.nixlore.dev>
In-Reply-To: <464098@nixpkgs.nixlore.dev>
References: <464098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464098/commits/0eb7f2db8d864865fdae18f37a7421e0dbfe5bfa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this for the maintainer maps, but the artifact that was causing the
particular issue that prompted me to try to fix it was actually the
pagination cursor. So fix that too.

Related: #464046.
(cherry picked from commit 74c008760e7b971fc6ca4f2cd1aafdceec431187)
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
