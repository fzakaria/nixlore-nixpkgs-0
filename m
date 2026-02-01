From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] ci/github-script/withRateLimit: suppress Bottleneck type errors
Date: Sun, 01 Feb 2026 05:29:45 +0000
Message-ID: <485846.patch.a07cfc1f25d4@nixpkgs.nixlore.dev>
In-Reply-To: <485846@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846/commits/a07cfc1f25d472cd48991897793402e507e86f61
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bottleneck npm package doesn't have TypeScript type definitions.
Add @ts-expect-error comments to suppress the "not constructable"
errors while still enabling type checking for the rest of the file.
---
 ci/github-script/withRateLimit.js | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/ci/github-script/withRateLimit.js b/ci/github-script/withRateLimit.js
index d1b1c756ea09..dfbce7e2d002 100644
--- a/ci/github-script/withRateLimit.js
+++ b/ci/github-script/withRateLimit.js
@@ -11,6 +11,7 @@ module.exports = async ({ github, core, maxConcurrent = 1 }, callback) => {
   // Rate-Limiting and Throttling, see for details:
   //   https://github.com/octokit/octokit.js/issues/1069#throttling
   //   https://docs.github.com/en/rest/using-the-rest-api/best-practices-for-using-the-rest-api
+  // @ts-expect-error bottleneck lacks TypeScript types
   const allLimits = new Bottleneck({
     // Avoid concurrent requests
     maxConcurrent,
@@ -18,6 +19,7 @@ module.exports = async ({ github, core, maxConcurrent = 1 }, callback) => {
     reservoir: 0,
   })
   // Pause between mutative requests
+  // @ts-expect-error bottleneck lacks TypeScript types
   const writeLimits = new Bottleneck({ minTime: 1000 }).chain(allLimits)
   github.hook.wrap('request', async (request, options) => {
     // Requests to a different host do not count against the rate limit.
