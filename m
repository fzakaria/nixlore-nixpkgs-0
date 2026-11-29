From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci: use NUL separators for commit metadata
Date: Sun, 29 Nov 2026 03:24:37 +0000
Message-ID: <594860.patch.d5571986eaca@nixpkgs.nixlore.dev>
In-Reply-To: <594860@nixpkgs.nixlore.dev>
References: <594860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594860/commits/d5571986eaca1a4fc827150bf014e5214f77d107
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tabs in metadata may shift fields, causing incorrect validation.

Assisted-by: Codex, GPT-6-Astra medium
(cherry picked from commit 3132f216ad6a158bdc73e28562f0e0cc3e8c2f12)
---
 ci/github-script/get-pr-commit-details.ts |  6 +++---
 ci/github-script/lint-commits.test.ts     | 13 ++++++++++++-
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/ci/github-script/get-pr-commit-details.ts b/ci/github-script/get-pr-commit-details.ts
index 90b988e8a9a1..ef0bf5f75902 100644
--- a/ci/github-script/get-pr-commit-details.ts
+++ b/ci/github-script/get-pr-commit-details.ts
@@ -84,12 +84,12 @@ export async function getCommitDetailsForPR({
   return Promise.all(
     shas.map(async (sha) => {
       // Subject, author name, author email, committer name, committer email,
-      // parents (all tab-separated), then a blank line, then filenames.
+      // parents (all NUL-separated), then a blank line, then filenames.
       const result = (
         await runGit({
           args: [
             'log',
-            '--format=%s\t%aN\t%aE\t%cN\t%cE\t%P',
+            '--format=%s%x00%aN%x00%aE%x00%cN%x00%cE%x00%P',
             '--name-only',
             '-1',
             sha,
@@ -107,7 +107,7 @@ export async function getCommitDetailsForPR({
         committerName,
         committerEmail,
         parents,
-      ] = result[0].split('\t')
+      ] = result[0].split('\0')
 
       const changedPaths = result.slice(2, -1)
 
diff --git a/ci/github-script/lint-commits.test.ts b/ci/github-script/lint-commits.test.ts
index ffe057b79ffd..1df50daded8f 100644
--- a/ci/github-script/lint-commits.test.ts
+++ b/ci/github-script/lint-commits.test.ts
@@ -41,6 +41,9 @@ test('lints real PR history and exempts development merges only within the same
   git(origin, 'checkout', 'topic')
   git(origin, 'merge', '--no-ff', 'side', '-m', 'example: merge side')
   const merge = git(origin, 'rev-parse', 'HEAD')
+  git(origin, 'checkout', '-b', 'tabbed-subject')
+  git(origin, 'commit', '--amend', '-m', 'example: merge\tside')
+  const tabbedMerge = git(origin, 'rev-parse', 'HEAD')
   git(directory, 'clone', '--depth=1', `file://${origin}`, checkout)
 
   const cases = [
@@ -60,6 +63,14 @@ test('lints real PR history and exempts development merges only within the same
       repo: 1,
       fails: true,
     },
+    {
+      name: 'merge commit with a tab in its subject',
+      sha: tabbedMerge,
+      commits: 3,
+      ref: 'tabbed-subject',
+      repo: 2,
+      fails: true,
+    },
     {
       name: 'development merge',
       sha: merge,
@@ -107,7 +118,7 @@ test('lints real PR history and exempts development merges only within the same
       assert.equal(failures.length, fails ? 1 : 0)
       if (fails) {
         assert.equal(failures[0], 'Committers: merging is discouraged.')
-        assert.equal(errors[0], `Commit ${merge} is a merge commit.`)
+        assert.equal(errors[0], `Commit ${sha} is a merge commit.`)
       } else {
         assert.deepEqual(errors, [])
       }
