From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci: reject merge commits in pull requests
Date: Sun, 29 Nov 2026 03:24:36 +0000
Message-ID: <594860.patch.f87685563fe8@nixpkgs.nixlore.dev>
In-Reply-To: <594860@nixpkgs.nixlore.dev>
References: <594860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594860/commits/f87685563fe81403c526a82d342ebef9ba39abb0
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6-Astra medium
(cherry picked from commit 6a04aab4a9e59556ae62620edad823cb8c89b90b)
---
 ci/github-script/get-pr-commit-details.ts |  18 +++-
 ci/github-script/lint-commits.test.ts     | 116 ++++++++++++++++++++++
 ci/github-script/lint-commits.ts          |  17 ++++
 3 files changed, 146 insertions(+), 5 deletions(-)
 create mode 100644 ci/github-script/lint-commits.test.ts

diff --git a/ci/github-script/get-pr-commit-details.ts b/ci/github-script/get-pr-commit-details.ts
index 0ad80ebf4527..90b988e8a9a1 100644
--- a/ci/github-script/get-pr-commit-details.ts
+++ b/ci/github-script/get-pr-commit-details.ts
@@ -6,6 +6,7 @@ const execFile = promisify(nodeExecFile)
 export type Commit = {
   subject: string
   sha: string
+  parents: string[]
   author: { name: string; email: string }
   committer: { name: string; email: string }
   changedPaths: string[]
@@ -82,13 +83,13 @@ export async function getCommitDetailsForPR({
 
   return Promise.all(
     shas.map(async (sha) => {
-      // Subject, author name, author email, committer name, committer email (all tab-seperated)
-      // then a blank line, then filenames.
+      // Subject, author name, author email, committer name, committer email,
+      // parents (all tab-separated), then a blank line, then filenames.
       const result = (
         await runGit({
           args: [
             'log',
-            '--format=%s\t%aN\t%aE\t%cN\t%cE',
+            '--format=%s\t%aN\t%aE\t%cN\t%cE\t%P',
             '--name-only',
             '-1',
             sha,
@@ -99,8 +100,14 @@ export async function getCommitDetailsForPR({
         })
       ).stdout.split('\n')
 
-      const [subject, authorName, authorEmail, committerName, committerEmail] =
-        result[0].split('\t')
+      const [
+        subject,
+        authorName,
+        authorEmail,
+        committerName,
+        committerEmail,
+        parents,
+      ] = result[0].split('\t')
 
       const changedPaths = result.slice(2, -1)
 
@@ -110,6 +117,7 @@ export async function getCommitDetailsForPR({
 
       return {
         sha,
+        parents: parents.split(' ').filter(Boolean),
         subject,
         author: { name: authorName, email: authorEmail },
         committer: { name: committerName, email: committerEmail },
diff --git a/ci/github-script/lint-commits.test.ts b/ci/github-script/lint-commits.test.ts
new file mode 100644
index 000000000000..ffe057b79ffd
--- /dev/null
+++ b/ci/github-script/lint-commits.test.ts
@@ -0,0 +1,116 @@
+import assert from 'node:assert/strict'
+import { execFileSync } from 'node:child_process'
+import { mkdtemp, rm } from 'node:fs/promises'
+import { tmpdir } from 'node:os'
+import { join } from 'node:path'
+import { test } from 'node:test'
+import lintCommits from './lint-commits.ts'
+
+type LintProps = Parameters<typeof lintCommits>[0]
+
+test('lints real PR history and exempts development merges only within the same repository', async (t) => {
+  const directory = await mkdtemp(join(tmpdir(), 'lint-commits-'))
+  t.after(() => rm(directory, { recursive: true, force: true }))
+
+  const origin = join(directory, 'origin')
+  const checkout = join(directory, 'checkout')
+  function git(repo: string, ...args: string[]) {
+    return execFileSync('git', ['-C', repo, ...args], {
+      encoding: 'utf8',
+      env: {
+        ...process.env,
+        GIT_CONFIG_NOSYSTEM: '1',
+        GIT_CONFIG_GLOBAL: '/dev/null',
+        GIT_AUTHOR_NAME: 'Test Author',
+        GIT_AUTHOR_EMAIL: 'author@example.com',
+        GIT_COMMITTER_NAME: 'Test Committer',
+        GIT_COMMITTER_EMAIL: 'committer@example.com',
+      },
+      stdio: ['ignore', 'pipe', 'pipe'],
+    }).trim()
+  }
+
+  git(directory, 'init', '--initial-branch=master', origin)
+  git(origin, 'commit', '--allow-empty', '-m', 'example: initial commit')
+  const base = git(origin, 'rev-parse', 'HEAD')
+  git(origin, 'checkout', '-b', 'topic')
+  git(origin, 'commit', '--allow-empty', '-m', 'example: topic change')
+  const linear = git(origin, 'rev-parse', 'HEAD')
+  git(origin, 'checkout', '-b', 'side', base)
+  git(origin, 'commit', '--allow-empty', '-m', 'example: side change')
+  git(origin, 'checkout', 'topic')
+  git(origin, 'merge', '--no-ff', 'side', '-m', 'example: merge side')
+  const merge = git(origin, 'rev-parse', 'HEAD')
+  git(directory, 'clone', '--depth=1', `file://${origin}`, checkout)
+
+  const cases = [
+    {
+      name: 'linear history',
+      sha: linear,
+      commits: 1,
+      ref: 'topic',
+      repo: 2,
+      fails: false,
+    },
+    {
+      name: 'merge commit',
+      sha: merge,
+      commits: 3,
+      ref: 'topic',
+      repo: 1,
+      fails: true,
+    },
+    {
+      name: 'development merge',
+      sha: merge,
+      commits: 3,
+      ref: 'staging-next',
+      repo: 1,
+      fails: false,
+    },
+    {
+      name: 'fork development branch',
+      sha: merge,
+      commits: 3,
+      ref: 'master',
+      repo: 2,
+      fails: true,
+    },
+  ]
+
+  for (const { name, sha, commits, ref, repo, fails } of cases) {
+    await t.test(name, async () => {
+      const failures: string[] = []
+      const errors: string[] = []
+      const pr = {
+        commits,
+        base: { sha: base, ref: 'master', repo: { id: 1 } },
+        head: { sha, ref, repo: { id: repo } },
+      }
+
+      await lintCommits({
+        github: {
+          rest: { pulls: { get: async () => ({ data: pr }) } },
+        } as unknown as LintProps['github'],
+        context: {
+          repo: { owner: 'test', repo: 'test' },
+          payload: { pull_request: { number: 1 } },
+        } as LintProps['context'],
+        core: {
+          info: () => {},
+          error: (message: string) => errors.push(message),
+          setFailed: (message: string) => failures.push(message),
+        } as unknown as LintProps['core'],
+        repoPath: checkout,
+      })
+
+      assert.equal(failures.length, fails ? 1 : 0)
+      if (fails) {
+        assert.equal(failures[0], 'Committers: merging is discouraged.')
+        assert.equal(errors[0], `Commit ${merge} is a merge commit.`)
+      } else {
+        assert.deepEqual(errors, [])
+      }
+    })
+  }
+})
diff --git a/ci/github-script/lint-commits.ts b/ci/github-script/lint-commits.ts
index 0c83f6636a85..1b41043445d9 100644
--- a/ci/github-script/lint-commits.ts
+++ b/ci/github-script/lint-commits.ts
@@ -55,6 +55,7 @@ export default async function lintCommits({
 
   const commits = await getCommitDetailsForPR({ core, pr, repoPath })
 
+  await checkMergeCommits({ commits, core })
   await checkCommitMessages({ commits, core })
   await checkCommitMetadata({ commits, core })
 }
@@ -64,6 +65,22 @@ interface CheckCommitMessagesProps {
   core: Core
 }
 
+async function checkMergeCommits({ commits, core }: CheckCommitMessagesProps) {
+  const merges = commits.filter((commit) => commit.parents.length > 1)
+  if (merges.length === 0) {
+    return
+  }
+
+  for (const commit of merges) {
+    core.error(`Commit ${commit.sha} is a merge commit.`)
+  }
+
+  core.error(
+    'This PR contains merge commits. Please rebase your branch onto the target branch to keep the history linear.',
+  )
+  core.setFailed('Committers: merging is discouraged.')
+}
+
 async function checkCommitMessages({
   commits,
   core,
