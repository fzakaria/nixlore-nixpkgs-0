From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci: enforce Automation/AI policy for commit attribution
Date: Wed, 23 Sep 2026 23:41:03 +0000
Message-ID: <566358.patch.00f01700804e@nixpkgs.nixlore.dev>
In-Reply-To: <566358@nixpkgs.nixlore.dev>
References: <566358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566358/commits/00f01700804e21958ea2943772e9bd59552af771
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reject banned AI attribution emails unless commits include an Assisted-by trailer conforming to CONTRIBUTING.md.
Comment on and close violating pull requests from the trusted workflow.

Assisted-by: GPT-5.6-Luna in Pi
---
 .github/workflows/lint.yml                |  3 +
 .github/workflows/merge-group.yml         |  3 +
 .github/workflows/pull-request-target.yml |  3 +
 .github/workflows/test.yml                |  1 +
 ci/github-script/get-pr-commit-details.js | 13 ++++
 ci/github-script/lint-commits.js          | 78 +++++++++++++++++++++++
 6 files changed, 101 insertions(+)

diff --git a/.github/workflows/lint.yml b/.github/workflows/lint.yml
index b90840319c5b..dd255237762f 100644
--- a/.github/workflows/lint.yml
+++ b/.github/workflows/lint.yml
@@ -133,6 +133,9 @@ jobs:
     if: ${{ github.event.pull_request.number }}
     runs-on: ubuntu-24.04-arm
     timeout-minutes: 8
+    permissions:
+      issues: write
+      pull-requests: write
     steps:
       - uses: actions/checkout@df4cb1c069e1874edd31b4311f1884172cec0e10 # v6.0.3
         with:
diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
index 1156c2a616eb..086d3fdb11b7 100644
--- a/.github/workflows/merge-group.yml
+++ b/.github/workflows/merge-group.yml
@@ -76,6 +76,9 @@ jobs:
     name: Lint
     needs: [prepare]
     uses: ./.github/workflows/lint.yml
+    permissions:
+      issues: write
+      pull-requests: write
     secrets:
       CACHIX_AUTH_TOKEN_GHA: ${{ secrets.CACHIX_AUTH_TOKEN_GHA }}
     with:
diff --git a/.github/workflows/pull-request-target.yml b/.github/workflows/pull-request-target.yml
index aa42175a0cc1..a51da7d009ee 100644
--- a/.github/workflows/pull-request-target.yml
+++ b/.github/workflows/pull-request-target.yml
@@ -93,6 +93,9 @@ jobs:
     name: Lint
     needs: [prepare]
     uses: ./.github/workflows/lint.yml
+    permissions:
+      issues: write
+      pull-requests: write
     with:
       mergedSha: ${{ needs.prepare.outputs.mergedSha }}
       targetSha: ${{ needs.prepare.outputs.targetSha }}
diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
index 742e3d8ca6ed..1fb9d7ad1142 100644
--- a/.github/workflows/test.yml
+++ b/.github/workflows/test.yml
@@ -107,6 +107,7 @@ jobs:
     # Those are actually only used on the merge_group event, but will throw an error if not set.
     permissions:
       pull-requests: write # unused on pull_request, required by merge-group workflow
+      issues: write # unused on pull_request, required by merge-group workflow
       statuses: write # unused on pull_request, required by merge-group workflow
     with:
       artifact-prefix: mg-
diff --git a/ci/github-script/get-pr-commit-details.js b/ci/github-script/get-pr-commit-details.js
index a1355e96af24..663ff5d45e16 100644
--- a/ci/github-script/get-pr-commit-details.js
+++ b/ci/github-script/get-pr-commit-details.js
@@ -11,6 +11,7 @@ const execFile = promisify(nodeExecFile)
  *  committer: { name: string, email: string}
  *  changedPaths: string[],
  *  changedPathSegments: Set<string>,
+ *  trailers: string[],
  * }} Commit
  */
 
@@ -93,6 +94,17 @@ export async function getCommitDetailsForPR({ core, pr, repoPath }) {
           quiet: true,
         })
       ).stdout.split('\n')
+      const trailers = (
+        await runGit({
+          args: ['show', '-s', '--format=%(trailers:unfold)', sha],
+          repoPath,
+          core,
+          quiet: true,
+        })
+      ).stdout
+        .split('\n')
+        .map((trailer) => trailer.trim())
+        .filter(Boolean)
 
       const [subject, authorName, authorEmail, committerName, committerEmail] =
         result[0].split('\t')
@@ -110,6 +122,7 @@ export async function getCommitDetailsForPR({ core, pr, repoPath }) {
         committer: { name: committerName, email: committerEmail },
         changedPaths,
         changedPathSegments,
+        trailers,
       }
     }),
   )
diff --git a/ci/github-script/lint-commits.js b/ci/github-script/lint-commits.js
index bbeea0990213..f0e5feb464d7 100644
--- a/ci/github-script/lint-commits.js
+++ b/ci/github-script/lint-commits.js
@@ -51,6 +51,7 @@ export default async function lintCommits({ github, context, core, repoPath }) {
 
   await checkCommitMessages({ commits, core })
   await checkCommitMetadata({ commits, core })
+  await checkBannedAiEmails({ commits, github, context, core, pull_number })
 }
 
 /**
@@ -220,3 +221,80 @@ async function checkCommitMetadata({ commits, core }) {
     core.setFailed('Committers: merging is discouraged.')
   }
 }
+
+/**
+ * @param {{
+ *  commits: Commit[],
+ *  github: InstanceType<typeof import('@actions/github/lib/utils').GitHub>,
+ *  context: typeof import('@actions/github').context,
+ *  core: typeof import('@actions/core'),
+ *  pull_number: number,
+ * }} CheckBannedAiEmailsProps
+ */
+async function checkBannedAiEmails({
+  commits,
+  github,
+  context,
+  core,
+  pull_number,
+}) {
+  const bannedEmails = new Set([
+    '223556219+copilot@users.noreply.github.com',
+    'noreply@anthropic.com',
+    'cursoragent@cursor.com',
+    'agent@cursor.com',
+  ])
+  /** @param {string} trailer */
+  const emailFromTrailer = (trailer) =>
+    trailer.match(/<([^>]+)>/)?.[1]?.toLowerCase()
+  const failures = commits
+    .filter(
+      (commit) =>
+        !commit.trailers.some((trailer) => /^Assisted-by:/i.test(trailer)),
+    )
+    .flatMap((commit) => [
+      ...[
+        ['author', commit.author.email],
+        ['committer', commit.committer.email],
+      ]
+        .filter(([, email]) => bannedEmails.has(email?.toLowerCase()))
+        .map(([field, email]) => ({
+          commit,
+          detail: `${field} email ${email}`,
+        })),
+      ...commit.trailers
+        .filter((trailer) => {
+          const email = emailFromTrailer(trailer)
+          return email !== undefined && bannedEmails.has(email)
+        })
+        .map((trailer) => ({ commit, detail: `trailer ${trailer}` })),
+    ])
+
+  if (failures.length === 0) return
+
+  for (const { commit, detail } of failures) {
+    core.error(
+      `Commit ${commit.sha} violates the Automation/AI policy: ${detail}`,
+    )
+  }
+
+  if (context.eventName === 'pull_request_target') {
+    await github.rest.issues.createComment({
+      ...context.repo,
+      issue_number: pull_number,
+      body:
+        'This pull request was automatically closed because it violates the ' +
+        '[Nixpkgs Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#transparency). ' +
+        'Please review the policy and make the necessary changes before reopening it.',
+    })
+    await github.rest.pulls.update({
+      ...context.repo,
+      pull_number,
+      state: 'closed',
+    })
+    core.setFailed(
+      'Pull request closed: Nixpkgs Automation/AI policy violation detected.',
+    )
+    return
+  }
+}
