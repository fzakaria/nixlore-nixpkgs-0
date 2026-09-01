From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_ci/commits:_CJS_`=5F=5Fdirname`_=E2=86=92_ESM?=
Date: Tue, 01 Sep 2026 00:24:49 +0000
Message-ID: <558628.patch.a55ad95d3666@nixpkgs.nixlore.dev>
In-Reply-To: <558628@nixpkgs.nixlore.dev>
References: <558628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558628/commits/a55ad95d36664d0b3d89d003ce51cb49ef571986
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ESM modules no longer support CJS-style `__dirname` or `__filename`,
instead we should use `import.meta.dirname` and `import.meta.filename`
respectively.

https://nodejs.org/api/esm.html#no-__filename-or-__dirname
(cherry picked from commit 05e7795a4a1850605274eb1f382523e3c4850c12)
---
 ci/github-script/commits.js | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
index 081496781a0f..f0d5da6c20ed 100644
--- a/ci/github-script/commits.js
+++ b/ci/github-script/commits.js
@@ -4,6 +4,8 @@ import { dismissReviews, postReview } from './reviews.js'
 import { classify } from './supportedBranches.js'
 import withRateLimit from './withRateLimit.js'
 
+const dirname = import.meta.dirname
+
 export default async ({ github, context, core, dry, cherryPicks }) => {
   const reviewKey = 'check-commits'
 
@@ -94,7 +96,7 @@ export default async ({ github, context, core, dry, cherryPicks }) => {
     function diff({ sha, commit, original_sha }) {
       const diff = execFileSync('git', [
         '-C',
-        __dirname,
+        dirname,
         'range-diff',
         '--no-color',
         '--ignore-all-space',
@@ -121,7 +123,7 @@ export default async ({ github, context, core, dry, cherryPicks }) => {
 
       const colored_diff = execFileSync('git', [
         '-C',
-        __dirname,
+        dirname,
         'range-diff',
         '--color',
         '--no-notes',
@@ -160,7 +162,7 @@ export default async ({ github, context, core, dry, cherryPicks }) => {
       // Fetching all commits we need for diff at once is much faster than any other method.
       execFileSync('git', [
         '-C',
-        __dirname,
+        dirname,
         'fetch',
         '--depth=2',
         'origin',
