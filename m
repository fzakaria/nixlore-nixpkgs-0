From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/commits.js: don't use __dirname
Date: Tue, 01 Sep 2026 01:32:47 +0000
Message-ID: <558643.patch.85d342b8b9b2@nixpkgs.nixlore.dev>
In-Reply-To: <558643@nixpkgs.nixlore.dev>
References: <558643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558643/commits/85d342b8b9b22bc0a8a174454695419ec7c0d1a6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's for CommonJS modules, and this no longer is one.
---
 ci/github-script/commits.js | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
index 081496781a0f..fd320eb414af 100644
--- a/ci/github-script/commits.js
+++ b/ci/github-script/commits.js
@@ -94,7 +94,7 @@ export default async ({ github, context, core, dry, cherryPicks }) => {
     function diff({ sha, commit, original_sha }) {
       const diff = execFileSync('git', [
         '-C',
-        __dirname,
+        import.meta.dirname,
         'range-diff',
         '--no-color',
         '--ignore-all-space',
@@ -121,7 +121,7 @@ export default async ({ github, context, core, dry, cherryPicks }) => {
 
       const colored_diff = execFileSync('git', [
         '-C',
-        __dirname,
+        import.meta.dirname,
         'range-diff',
         '--color',
         '--no-notes',
@@ -160,7 +160,7 @@ export default async ({ github, context, core, dry, cherryPicks }) => {
       // Fetching all commits we need for diff at once is much faster than any other method.
       execFileSync('git', [
         '-C',
-        __dirname,
+        import.meta.dirname,
         'fetch',
         '--depth=2',
         'origin',
