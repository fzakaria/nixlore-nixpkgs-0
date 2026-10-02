From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script: convert more to TypeScript
Date: Fri, 02 Oct 2026 21:09:11 +0000
Message-ID: <569585.patch.3bc3bc350b84@nixpkgs.nixlore.dev>
In-Reply-To: <569585@nixpkgs.nixlore.dev>
References: <569585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569585/commits/3bc3bc350b846c7108881a1c6a8085c05dde37d5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 00954dbca63b8d69bf184d30b3b067812f0f6ef5)
---
 .github/workflows/pull-request-target.yml |   2 +-
 .github/workflows/teams.yml               |   2 +-
 .github/workflows/test.yml                |   6 +-
 ci/github-script/bot.js                   |   2 +-
 ci/github-script/check-target-branch.ts   |   4 +-
 ci/github-script/commits.ts               |   2 +-
 ci/github-script/get-teams.js             |  86 -------
 ci/github-script/get-teams.ts             | 118 ++++++++++
 ci/github-script/prepare.js               | 241 --------------------
 ci/github-script/prepare.ts               | 259 ++++++++++++++++++++++
 ci/github-script/reviews.ts               |   2 +-
 ci/github-script/run                      |   4 +-
 ci/github-script/supportedBranches.ts     |   6 +-
 ci/github-script/withRateLimit.js         |  64 ------
 ci/github-script/withRateLimit.ts         |  84 +++++++
 15 files changed, 476 insertions(+), 406 deletions(-)
 delete mode 100644 ci/github-script/get-teams.js
 create mode 100644 ci/github-script/get-teams.ts
 delete mode 100644 ci/github-script/prepare.js
 create mode 100644 ci/github-script/prepare.ts
 delete mode 100644 ci/github-script/withRateLimit.js
 create mode 100644 ci/github-script/withRateLimit.ts

diff --git a/.github/workflows/pull-request-target.yml b/.github/workflows/pull-request-target.yml
index 0c90a89dabb2..8bfb565d67b3 100644
--- a/.github/workflows/pull-request-target.yml
+++ b/.github/workflows/pull-request-target.yml
@@ -64,7 +64,7 @@ jobs:
           #   https://github.com/octokit/plugin-retry.js/blob/9a2443746c350b3beedec35cf26e197ea318a261/src/index.ts#L14
           retry-exempt-status-codes: 400,401,403,404
           script: |
-            const { default: prepare } = await import('${{ github.workspace }}/ci/github-script/prepare.js')
+            const { default: prepare } = await import('${{ github.workspace }}/ci/github-script/prepare.ts')
             await prepare({
               github,
               context,
diff --git a/.github/workflows/teams.yml b/.github/workflows/teams.yml
index 8bf0e0419c19..eda50cf4f98a 100644
--- a/.github/workflows/teams.yml
+++ b/.github/workflows/teams.yml
@@ -46,7 +46,7 @@ jobs:
         with:
           github-token: ${{ steps.app-token.outputs.token }}
           script: |
-            const { default: getTeams } = await import('${{ github.workspace }}/ci/github-script/get-teams.js')
+            const { default: getTeams } = await import('${{ github.workspace }}/ci/github-script/get-teams.ts')
             await getTeams({
               github,
               context,
diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
index cb00b3367b1e..7037fb795caf 100644
--- a/.github/workflows/test.yml
+++ b/.github/workflows/test.yml
@@ -35,7 +35,7 @@ jobs:
           #   https://github.com/octokit/plugin-retry.js/blob/9a2443746c350b3beedec35cf26e197ea318a261/src/index.ts#L14
           retry-exempt-status-codes: 400,401,403,404
           script: |
-            const { default: prepare } = await import('${{ github.workspace }}/ci/github-script/prepare.js')
+            const { default: prepare } = await import('${{ github.workspace }}/ci/github-script/prepare.ts')
             await prepare({
               github,
               context,
@@ -88,13 +88,13 @@ jobs:
               'ci/github-script/merge.js',
               'ci/github-script/package.json',
               'ci/github-script/package-lock.json',
-              'ci/github-script/prepare.js',
+              'ci/github-script/prepare.ts',
               'ci/github-script/reminders.ts',
               'ci/github-script/reviewers.js',
               'ci/github-script/reviews.ts',
               'ci/github-script/supportedBranches.ts',
               'ci/github-script/supportedSystems.ts',
-              'ci/github-script/withRateLimit.js',
+              'ci/github-script/withRateLimit.ts',
               'ci/pinned.json',
               'pkgs/top-level/release-supported-systems.json',
             ].includes(file) || file.startsWith('ci/github-script/reminders/'))) core.setOutput('pr', true)
diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index 7000e5b79f92..dbe5238a1d50 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -5,7 +5,7 @@ import { DefaultArtifactClient } from '@actions/artifact'
 import { handleMerge } from './merge.js'
 import { handleReviewers } from './reviewers.js'
 import { classify } from './supportedBranches.ts'
-import withRateLimit from './withRateLimit.js'
+import withRateLimit from './withRateLimit.ts'
 
 export default async ({ github, context, core, dry }) => {
   const artifactClient = new DefaultArtifactClient()
diff --git a/ci/github-script/check-target-branch.ts b/ci/github-script/check-target-branch.ts
index 709256ba6518..3beb7c58dd03 100644
--- a/ci/github-script/check-target-branch.ts
+++ b/ci/github-script/check-target-branch.ts
@@ -9,9 +9,9 @@ import {
 import { dismissReviews, postReview } from './reviews.ts'
 import { split } from './supportedBranches.ts'
 
-// TODO: should this be combined with the branch checks in prepare.js?
+// TODO: should this be combined with the branch checks in prepare.ts?
 // They do seem quite similar, but this needs to run after eval,
-// and prepare.js obviously doesn't.
+// and prepare.ts obviously doesn't.
 
 const reviewKey = 'check-target-branch'
 
diff --git a/ci/github-script/commits.ts b/ci/github-script/commits.ts
index ef8098f95d14..479b0c19d054 100644
--- a/ci/github-script/commits.ts
+++ b/ci/github-script/commits.ts
@@ -4,7 +4,7 @@ import type { context as actionsContext } from '@actions/github'
 import type { GitHub } from '@actions/github/lib/utils'
 import { dismissReviews, postReview } from './reviews.ts'
 import { classify } from './supportedBranches.ts'
-import withRateLimit from './withRateLimit.js'
+import withRateLimit from './withRateLimit.ts'
 
 const dirname = import.meta.dirname
 
diff --git a/ci/github-script/get-teams.js b/ci/github-script/get-teams.js
deleted file mode 100644
index 577dd0e81436..000000000000
--- a/ci/github-script/get-teams.js
+++ /dev/null
@@ -1,86 +0,0 @@
-// @ts-nocheck
-import { writeFileSync } from 'node:fs'
-import withRateLimit from './withRateLimit.js'
-
-const excludeTeams = [
-  /^voters.*$/,
-  /^nixpkgs-maintainers$/,
-  /^nixpkgs-committers$/,
-]
-
-export default async ({ github, context, core, outFile }) => {
-  const org = context.repo.owner
-
-  const result = {}
-
-  await withRateLimit({ github, core }, async () => {
-    // Turn an Array of users into an Object, mapping user.login -> user.id
-    function makeUserSet(users) {
-      // Sort in-place and build result by mutation
-      users.sort((a, b) => (a.login > b.login ? 1 : -1))
-
-      return users.reduce((acc, user) => {
-        acc[user.login] = user.id
-        return acc
-      }, {})
-    }
-
-    // Process a list of teams and append to the result variable
-    async function processTeams(teams) {
-      for (const team of teams) {
-        core.notice(`Processing team ${team.slug}`)
-        if (!excludeTeams.some((regex) => team.slug.match(regex))) {
-          const members = makeUserSet(
-            await github.paginate(github.rest.teams.listMembersInOrg, {
-              org,
-              team_slug: team.slug,
-              role: 'member',
-            }),
-          )
-          const maintainers = makeUserSet(
-            await github.paginate(github.rest.teams.listMembersInOrg, {
-              org,
-              team_slug: team.slug,
-              role: 'maintainer',
-            }),
-          )
-          result[team.slug] = {
-            description: team.description,
-            id: team.id,
-            maintainers,
-            members,
-            name: team.name,
-          }
-        }
-        await processTeams(
-          await github.paginate(github.rest.teams.listChildInOrg, {
-            org,
-            team_slug: team.slug,
-          }),
-        )
-      }
-    }
-
-    const teams = await github.paginate(github.rest.repos.listTeams, {
-      ...context.repo,
-    })
-
-    await processTeams(teams)
-  })
-
-  // Sort the teams by team name
-  const sorted = Object.keys(result)
-    .sort()
-    .reduce((acc, key) => {
-      acc[key] = result[key]
-      return acc
-    }, {})
-
-  const json = `${JSON.stringify(sorted, null, 2)}\n`
-
-  if (outFile) {
-    writeFileSync(outFile, json)
-  } else {
-    console.log(json)
-  }
-}
diff --git a/ci/github-script/get-teams.ts b/ci/github-script/get-teams.ts
new file mode 100644
index 000000000000..72daabbd765d
--- /dev/null
+++ b/ci/github-script/get-teams.ts
@@ -0,0 +1,118 @@
+import { writeFileSync } from 'node:fs'
+import withRateLimit from './withRateLimit.ts'
+
+const excludeTeams = [
+  /^voters.*$/,
+  /^nixpkgs-maintainers$/,
+  /^nixpkgs-committers$/,
+]
+
+type GitHub = InstanceType<typeof import('@actions/github/lib/utils').GitHub>
+type Context = typeof import('@actions/github').context
+type Core = typeof import('@actions/core')
+type Team = Awaited<
+  ReturnType<GitHub['rest']['repos']['listTeams']>
+>['data'][number]
+type User = Awaited<
+  ReturnType<GitHub['rest']['teams']['listMembersInOrg']>
+>['data'][number]
+
+interface Result {
+  [slug: string]: {
+    description: string | null
+    id: number
+    maintainers: unknown
+    members: unknown
+    name: string
+  }
+}
+
+export default async ({
+  github,
+  context,
+  core,
+  outFile,
+}: {
+  github: GitHub
+  context: Context
+  core: Core
+  outFile: string
+}) => {
+  const org = context.repo.owner
+
+  const result: Result = {}
+
+  await withRateLimit({ github, core }, async () => {
+    // Turn an Array of users into an Object, mapping user.login -> user.id
+    function makeUserSet(users: User[]) {
+      // Sort in-place and build result by mutation
+      users.sort((a, b) => (a.login > b.login ? 1 : -1))
+
+      return users.reduce(
+        (acc, user) => {
+          acc[user.login] = user.id
+          return acc
+        },
+        {} as { [login: string]: number },
+      )
+    }
+
+    // Process a list of teams and append to the result variable
+    async function processTeams(teams: Team[]) {
+      for (const team of teams) {
+        core.notice(`Processing team ${team.slug}`)
+        if (!excludeTeams.some((regex) => team.slug.match(regex))) {
+          const members = makeUserSet(
+            await github.paginate(github.rest.teams.listMembersInOrg, {
+              org,
+              team_slug: team.slug,
+              role: 'member',
+            }),
+          )
+          const maintainers = makeUserSet(
+            await github.paginate(github.rest.teams.listMembersInOrg, {
+              org,
+              team_slug: team.slug,
+              role: 'maintainer',
+            }),
+          )
+          result[team.slug] = {
+            description: team.description,
+            id: team.id,
+            maintainers,
+            members,
+            name: team.name,
+          }
+        }
+        await processTeams(
+          await github.paginate(github.rest.teams.listChildInOrg, {
+            org,
+            team_slug: team.slug,
+          }),
+        )
+      }
+    }
+
+    const teams = await github.paginate(github.rest.repos.listTeams, {
+      ...context.repo,
+    })
+
+    await processTeams(teams)
+  })
+
+  // Sort the teams by team name
+  const sorted = Object.keys(result)
+    .sort()
+    .reduce((acc, key) => {
+      acc[key] = result[key]
+      return acc
+    }, {} as Result)
+
+  const json = `${JSON.stringify(sorted, null, 2)}\n`
+
+  if (outFile) {
+    writeFileSync(outFile, json)
+  } else {
+    console.log(json)
+  }
+}
diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
deleted file mode 100644
index 7a4fcc1f1fb1..000000000000
--- a/ci/github-script/prepare.js
+++ /dev/null
@@ -1,241 +0,0 @@
-// @ts-nocheck
-import { dismissReviews, postReview } from './reviews.ts'
-import { classify } from './supportedBranches.ts'
-import supportedSystems from './supportedSystems.ts'
-
-const reviewKey = 'prepare'
-
-export default async ({ github, context, core, dry }) => {
-  const pull_number = context.payload.pull_request.number
-
-  for (const retryInterval of [5, 10, 20, 40, 80]) {
-    core.info('Checking whether the pull request can be merged...')
-    const prInfo = (
-      await github.rest.pulls.get({
-        ...context.repo,
-        pull_number,
-      })
-    ).data
-
-    if (prInfo.state !== 'open') throw new Error('PR is not open anymore.')
-
-    if (prInfo.mergeable == null) {
-      core.info(
-        `GitHub is still computing whether this PR can be merged, waiting ${retryInterval} seconds before trying again...`,
-      )
-      await new Promise((resolve) => setTimeout(resolve, retryInterval * 1000))
-      continue
-    }
-
-    const { base, head } = prInfo
-
-    const baseClassification = classify(base.ref)
-    core.setOutput('base', baseClassification)
-    console.log('base classification:', baseClassification)
-
-    const headClassification =
-      base.repo.full_name === head.repo.full_name
-        ? classify(head.ref)
-        : // PRs from forks are always considered WIP.
-          { type: ['wip'] }
-    core.setOutput('head', headClassification)
-    console.log('head classification:', headClassification)
-
-    if (baseClassification.type.includes('channel')) {
-      const { stable, version } = baseClassification
-      const correctBranch = stable ? `release-${version}` : 'master'
-      const body = [
-        'The `nixos-*` and `nixpkgs-*` branches are pushed to by the channel release script and should not be merged into directly.',
-        '',
-        `Please target \`${correctBranch}\` instead.`,
-      ].join('\n')
-
-      await postReview({ github, context, core, dry, body, reviewKey })
-
-      throw new Error('The PR targets a channel branch.')
-    }
-
-    if (headClassification.type.includes('wip')) {
-      // In the following, we look at the git history to determine the base branch that
-      // this Pull Request branched off of. This is *supposed* to be the branch that it
-      // merges into, but humans make mistakes. Once that happens we want to error out as
-      // early as possible.
-
-      // To determine the "real base", we are looking at the merge-base of primary development
-      // branches and the head of the PR. The merge-base which results in the least number of
-      // commits between that base and head is the real base. We can query for this via GitHub's
-      // REST API. There can be multiple candidates for the real base with the same number of
-      // commits. In this case we pick the "best" candidate by a fixed ordering of branches,
-      // as defined in ci/github-script/supportedBranches.ts.
-      //
-      // These requests take a while, when comparing against the wrong release - they need
-      // to look at way more than 10k commits in that case. Thus, we try to minimize the
-      // number of requests across releases:
-      // - First, we look at the primary development branches only: master and release-xx.yy.
-      //   The branch with the fewest commits gives us the release this PR belongs to.
-      // - We then compare this number against the relevant staging branches for this release
-      //   to find the exact branch that this belongs to.
-
-      // All potential development branches
-      const branches = (
-        await github.paginate(github.rest.repos.listBranches, {
-          ...context.repo,
-          per_page: 100,
-        })
-      ).map(({ name }) => classify(name))
-
-      // All stable primary development branches from latest to oldest.
-      const releases = branches
-        .filter(({ stable, type }) => type.includes('primary') && stable)
-        .sort((a, b) => b.version.localeCompare(a.version))
-
-      async function mergeBase({ branch, order, version }) {
-        const { data } = await github.rest.repos.compareCommitsWithBasehead({
-          ...context.repo,
-          basehead: `${branch}...${head.sha}`,
-          // Pagination for this endpoint is about the commits listed, which we don't care about.
-          per_page: 1,
-          // Taking the second page skips the list of files of this changeset.
-          page: 2,
-        })
-        return {
-          branch,
-          order,
-          version,
-          commits: data.total_commits,
-          sha: data.merge_base_commit.sha,
-        }
-      }
-
-      // Multiple branches can be OK at the same time, if the PR was created of a merge-base,
-      // thus storing as array.
-      let candidates = [await mergeBase(classify('master'))]
-      for (const release of releases) {
-        const nextCandidate = await mergeBase(release)
-        if (candidates[0].commits === nextCandidate.commits)
-          candidates.push(nextCandidate)
-        if (candidates[0].commits > nextCandidate.commits)
-          candidates = [nextCandidate]
-        // The number 10000 is principally arbitrary, but the GitHub API returns this value
-        // when the number of commits exceeds it in reality. The difference between two stable releases
-        // is certainly more than 10k commits, thus this works for us as well: If we're targeting
-        // a wrong release, the number *will* be 10000.
-        if (candidates[0].commits < 10000) break
-      }
-
-      core.info(`This PR is for NixOS ${candidates[0].version}.`)
-
-      // Secondary development branches for the selected version only.
-      const secondary = branches.filter(
-        ({ branch, type, version }) =>
-          type.includes('secondary') && version === candidates[0].version,
-      )
-
-      // Make sure that we always check the current target as well, even if its a WIP branch.
-      secondary.push(classify(base.ref))
-
-      for (const branch of secondary) {
-        const nextCandidate = await mergeBase(branch)
-        if (candidates[0].commits === nextCandidate.commits)
-          candidates.push(nextCandidate)
-        if (candidates[0].commits > nextCandidate.commits)
-          candidates = [nextCandidate]
-      }
-
-      // If the current branch is among the candidates, this is always better than any other,
-      // thus sorting at -1.
-      candidates = candidates
-        .map((candidate) =>
-          candidate.branch === base.ref
-            ? { ...candidate, order: -1 }
-            : candidate,
-        )
-        .sort((a, b) => a.order - b.order)
-
-      const best = candidates.at(0)
-
-      core.info('The base branches for this PR are:')
-      core.info(`github: ${base.ref}`)
-      core.info(
-        `candidates: ${candidates.map(({ branch }) => branch).join(',')}`,
-      )
-      core.info(`best candidate: ${best.branch}`)
-
-      if (best.branch !== base.ref) {
-        const current = await mergeBase(classify(base.ref))
-        const body = [
-          `The PR's base branch is set to \`${current.branch}\`, but ${current.commits === 10000 ? 'at least 10000' : current.commits - best.commits} commits from the \`${best.branch}\` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:`,
-          `- If the changes should go to the \`${best.branch}\` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).`,
-          `- If the changes should go to the \`${current.branch}\` branch, rebase your PR onto the correct merge-base:`,
-          '  ```bash',
-          `  # git rebase --onto $(git merge-base upstream/${current.branch} HEAD) $(git merge-base upstream/${best.branch} HEAD)`,
-          `  git rebase --onto ${current.sha} ${best.sha}`,
-          `  git push --force-with-lease`,
-          '  ```',
-        ].join('\n')
-
-        await postReview({
-          github,
-          context,
-          core,
-          dry,
-          body,
-          event: 'REQUEST_CHANGES',
-          reviewKey,
-        })
-      } else {
-        await dismissReviews({ github, context, core, dry, reviewKey })
-      }
-    }
-
-    let mergedSha, targetSha
-
-    if (prInfo.mergeable) {
-      core.info('The PR can be merged.')
-
-      mergedSha = prInfo.merge_commit_sha
-      targetSha = (
-        await github.rest.repos.getCommit({
-          ...context.repo,
-          ref: prInfo.merge_commit_sha,
-        })
-      ).data.parents[0].sha
-    } else {
-      core.warning('The PR has a merge conflict.')
-
-      mergedSha = head.sha
-      targetSha = (
-        await github.rest.repos.compareCommitsWithBasehead({
-          ...context.repo,
-          basehead: `${base.sha}...${head.sha}`,
-        })
-      ).data.merge_base_commit.sha
-    }
-
-    core.info(
-      `Checking the commits:\nmerged: ${mergedSha}\ntarget: ${targetSha}`,
-    )
-    core.setOutput('mergedSha', mergedSha)
-    core.setOutput('targetSha', targetSha)
-
-    const systems = await supportedSystems({ github, context, targetSha })
-    core.setOutput('systems', systems)
-
-    const files = (
-      await github.paginate(github.rest.pulls.listFiles, {
-        ...context.repo,
-        pull_number: context.payload.pull_request.number,
-        per_page: 100,
-      })
-    ).map((file) => file.filename)
-
-    const touched = []
-    if (files.includes('ci/pinned.json')) touched.push('pinned')
-    core.setOutput('touched', touched)
-
-    return
-  }
-  throw new Error(
-    "Not retrying anymore. It's likely that GitHub is having internal issues: check https://www.githubstatus.com.",
-  )
-}
diff --git a/ci/github-script/prepare.ts b/ci/github-script/prepare.ts
new file mode 100644
index 000000000000..be08c09ee525
--- /dev/null
+++ b/ci/github-script/prepare.ts
@@ -0,0 +1,259 @@
+import { dismissReviews, postReview } from './reviews.ts'
+import { type BranchClassification, classify } from './supportedBranches.ts'
+import supportedSystems from './supportedSystems.ts'
+
+const reviewKey = 'prepare'
+
+type GitHub = InstanceType<typeof import('@actions/github/lib/utils').GitHub>
+type Context = typeof import('@actions/github').context
+type Core = typeof import('@actions/core')
+
+export default async ({
+  github,
+  context,
+  core,
+  dry,
+}: {
+  github: GitHub
+  context: Context
+  core: Core
+  dry: boolean
+}) => {
+  const pull_number = context.payload.pull_request?.number
+  if (!pull_number) throw new Error('Not a pull request')
+
+  for (const retryInterval of [5, 10, 20, 40, 80]) {
+    core.info('Checking whether the pull request can be merged...')
+    const prInfo = (
+      await github.rest.pulls.get({
+        ...context.repo,
+        pull_number,
+      })
+    ).data
+
+    if (prInfo.state !== 'open') throw new Error('PR is not open anymore.')
+
+    if (prInfo.mergeable == null) {
+      core.info(
+        `GitHub is still computing whether this PR can be merged, waiting ${retryInterval} seconds before trying again...`,
+      )
+      await new Promise((resolve) => setTimeout(resolve, retryInterval * 1000))
+      continue
+    }
+
+    const { base, head } = prInfo
+
+    const baseClassification = classify(base.ref)
+    core.setOutput('base', baseClassification)
+    console.log('base classification:', baseClassification)
+
+    const headClassification =
+      base.repo.full_name === head.repo.full_name
+        ? classify(head.ref)
+        : // PRs from forks are always considered WIP.
+          { type: ['wip'] }
+    core.setOutput('head', headClassification)
+    console.log('head classification:', headClassification)
+
+    if (baseClassification.type.includes('channel')) {
+      const { stable, version } = baseClassification
+      const correctBranch = stable ? `release-${version}` : 'master'
+      const body = [
+        'The `nixos-*` and `nixpkgs-*` branches are pushed to by the channel release script and should not be merged into directly.',
+        '',
+        `Please target \`${correctBranch}\` instead.`,
+      ].join('\n')
+
+      await postReview({ github, context, core, dry, body, reviewKey })
+
+      throw new Error('The PR targets a channel branch.')
+    }
+
+    if (headClassification.type.includes('wip')) {
+      // In the following, we look at the git history to determine the base branch that
+      // this Pull Request branched off of. This is *supposed* to be the branch that it
+      // merges into, but humans make mistakes. Once that happens we want to error out as
+      // early as possible.
+
+      // To determine the "real base", we are looking at the merge-base of primary development
+      // branches and the head of the PR. The merge-base which results in the least number of
+      // commits between that base and head is the real base. We can query for this via GitHub's
+      // REST API. There can be multiple candidates for the real base with the same number of
+      // commits. In this case we pick the "best" candidate by a fixed ordering of branches,
+      // as defined in ci/github-script/supportedBranches.ts.
+      //
+      // These requests take a while, when comparing against the wrong release - they need
+      // to look at way more than 10k commits in that case. Thus, we try to minimize the
+      // number of requests across releases:
+      // - First, we look at the primary development branches only: master and release-xx.yy.
+      //   The branch with the fewest commits gives us the release this PR belongs to.
+      // - We then compare this number against the relevant staging branches for this release
+      //   to find the exact branch that this belongs to.
+
+      // All potential development branches
+      const branches = (
+        await github.paginate(github.rest.repos.listBranches, {
+          ...context.repo,
+          per_page: 100,
+        })
+      ).map(({ name }) => classify(name))
+
+      // All stable primary development branches from latest to oldest.
+      const releases = branches
+        .filter(({ stable, type }) => type.includes('primary') && stable)
+        .sort((a, b) => b.version.localeCompare(a.version))
+
+      async function mergeBase({
+        branch,
+        order,
+        version,
+      }: Pick<BranchClassification, 'branch' | 'order' | 'version'>) {
+        const { data } = await github.rest.repos.compareCommitsWithBasehead({
+          ...context.repo,
+          basehead: `${branch}...${head.sha}`,
+          // Pagination for this endpoint is about the commits listed, which we don't care about.
+          per_page: 1,
+          // Taking the second page skips the list of files of this changeset.
+          page: 2,
+        })
+        return {
+          branch,
+          order,
+          version,
+          commits: data.total_commits,
+          sha: data.merge_base_commit.sha,
+        }
+      }
+
+      // Multiple branches can be OK at the same time, if the PR was created of a merge-base,
+      // thus storing as array.
+      let candidates = [await mergeBase(classify('master'))]
+      for (const release of releases) {
+        const nextCandidate = await mergeBase(release)
+        if (candidates[0].commits === nextCandidate.commits)
+          candidates.push(nextCandidate)
+        if (candidates[0].commits > nextCandidate.commits)
+          candidates = [nextCandidate]
+        // The number 10000 is principally arbitrary, but the GitHub API returns this value
+        // when the number of commits exceeds it in reality. The difference between two stable releases
+        // is certainly more than 10k commits, thus this works for us as well: If we're targeting
+        // a wrong release, the number *will* be 10000.
+        if (candidates[0].commits < 10000) break
+      }
+
+      core.info(`This PR is for NixOS ${candidates[0].version}.`)
+
+      // Secondary development branches for the selected version only.
+      const secondary = branches.filter(
+        ({ branch, type, version }) =>
+          type.includes('secondary') && version === candidates[0].version,
+      )
+
+      // Make sure that we always check the current target as well, even if its a WIP branch.
+      secondary.push(classify(base.ref))
+
+      for (const branch of secondary) {
+        const nextCandidate = await mergeBase(branch)
+        if (candidates[0].commits === nextCandidate.commits)
+          candidates.push(nextCandidate)
+        if (candidates[0].commits > nextCandidate.commits)
+          candidates = [nextCandidate]
+      }
+
+      // If the current branch is among the candidates, this is always better than any other,
+      // thus sorting at -1.
+      candidates = candidates
+        .map((candidate) =>
+          candidate.branch === base.ref
+            ? { ...candidate, order: -1 }
+            : candidate,
+        )
+        .sort((a, b) => a.order - b.order)
+
+      const best = candidates[0]
+
+      core.info('The base branches for this PR are:')
+      core.info(`github: ${base.ref}`)
+      core.info(
+        `candidates: ${candidates.map(({ branch }) => branch).join(',')}`,
+      )
+      core.info(`best candidate: ${best.branch}`)
+
+      if (best.branch !== base.ref) {
+        const current = await mergeBase(classify(base.ref))
+        const body = [
+          `The PR's base branch is set to \`${current.branch}\`, but ${current.commits === 10000 ? 'at least 10000' : current.commits - best.commits} commits from the \`${best.branch}\` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:`,
+          `- If the changes should go to the \`${best.branch}\` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).`,
+          `- If the changes should go to the \`${current.branch}\` branch, rebase your PR onto the correct merge-base:`,
+          '  ```bash',
+          `  # git rebase --onto $(git merge-base upstream/${current.branch} HEAD) $(git merge-base upstream/${best.branch} HEAD)`,
+          `  git rebase --onto ${current.sha} ${best.sha}`,
+          `  git push --force-with-lease`,
+          '  ```',
+        ].join('\n')
+
+        await postReview({
+          github,
+          context,
+          core,
+          dry,
+          body,
+          event: 'REQUEST_CHANGES',
+          reviewKey,
+        })
+      } else {
+        await dismissReviews({ github, context, core, dry, reviewKey })
+      }
+    }
+
+    let mergedSha: string, targetSha: string
+
+    if (prInfo.mergeable && prInfo.merge_commit_sha != null) {
+      core.info('The PR can be merged.')
+
+      mergedSha = prInfo.merge_commit_sha
+      targetSha = (
+        await github.rest.repos.getCommit({
+          ...context.repo,
+          ref: prInfo.merge_commit_sha,
+        })
+      ).data.parents[0].sha
+    } else {
+      core.warning('The PR has a merge conflict.')
+
+      mergedSha = head.sha
+      targetSha = (
+        await github.rest.repos.compareCommitsWithBasehead({
+          ...context.repo,
+          basehead: `${base.sha}...${head.sha}`,
+        })
+      ).data.merge_base_commit.sha
+    }
+
+    core.info(
+      `Checking the commits:\nmerged: ${mergedSha}\ntarget: ${targetSha}`,
+    )
+    core.setOutput('mergedSha', mergedSha)
+    core.setOutput('targetSha', targetSha)
+
+    const systems = await supportedSystems({ github, context, targetSha })
+    core.setOutput('systems', systems)
+
+    const files = (
+      await github.paginate(github.rest.pulls.listFiles, {
+        ...context.repo,
+        pull_number,
+        per_page: 100,
+      })
+    ).map((file) => file.filename)
+
+    const touched = []
+    if (files.includes('ci/pinned.json')) touched.push('pinned')
+    core.setOutput('touched', touched)
+
+    return
+  }
+  throw new Error(
+    "Not retrying anymore. It's likely that GitHub is having internal issues: check https://www.githubstatus.com.",
+  )
+}
diff --git a/ci/github-script/reviews.ts b/ci/github-script/reviews.ts
index be4168e0c549..d66352d76a25 100644
--- a/ci/github-script/reviews.ts
+++ b/ci/github-script/reviews.ts
@@ -175,7 +175,7 @@ interface PostReviewProps {
   core: typeof import('@actions/core')
   dry: boolean
   body: string
-  event: keyof typeof eventToState
+  event?: keyof typeof eventToState
   reviewKey: string
 }
 
diff --git a/ci/github-script/run b/ci/github-script/run
index 2920ae8b6f44..67af7cb1c676 100755
--- a/ci/github-script/run
+++ b/ci/github-script/run
@@ -48,7 +48,7 @@ program
   .argument('<pr>', 'Number of the Pull Request to check')
   .option('--no-dry', 'Make actual modifications')
   .action(async (owner, repo, pr, options) => {
-    const prepare = (await import('./prepare.js')).default
+    const prepare = (await import('./prepare.ts')).default
     await run(prepare, owner, repo, pr, options)
   })
 
@@ -90,7 +90,7 @@ program
   .argument('<repo>', 'Name of the GitHub repository to label (Example: nixpkgs)')
   .argument('[outFile]', 'Path to the output file (Example: github-teams.json). If not set, prints to stdout')
   .action(async (owner, repo, outFile, options) => {
-    const getTeams = (await import('./get-teams.js')).default
+    const getTeams = (await import('./get-teams.ts')).default
     await run(getTeams, owner, repo, undefined, { ...options, outFile })
   })
 
diff --git a/ci/github-script/supportedBranches.ts b/ci/github-script/supportedBranches.ts
index cb947691ca61..a29819a9ee3a 100755
--- a/ci/github-script/supportedBranches.ts
+++ b/ci/github-script/supportedBranches.ts
@@ -5,7 +5,7 @@
 import { resolve } from 'node:path'
 import { fileURLToPath } from 'node:url'
 
-type BranchType = 'channel' | 'development' | 'primary' | 'secondary'
+type BranchType = 'channel' | 'development' | 'primary' | 'secondary' | 'wip'
 
 const typeConfig: Record<string, BranchType[]> = {
   master: ['development', 'primary'],
@@ -19,7 +19,7 @@ const typeConfig: Record<string, BranchType[]> = {
 }
 
 // "order" ranks the development branches by how likely they are the intended base branch
-// when they are an otherwise equally good fit according to ci/github-script/prepare.js.
+// when they are an otherwise equally good fit according to ci/github-script/prepare.ts.
 const orderConfig: Record<string, number> = {
   master: 0,
   release: 1,
@@ -44,7 +44,7 @@ function split(branch: string) {
   return groups as unknown as SplitResult
 }
 
-interface BranchClassification {
+export interface BranchClassification {
   branch: string
   order: number
   stable: boolean
diff --git a/ci/github-script/withRateLimit.js b/ci/github-script/withRateLimit.js
deleted file mode 100644
index 59fb088ca3d7..000000000000
--- a/ci/github-script/withRateLimit.js
+++ /dev/null
@@ -1,64 +0,0 @@
-// @ts-nocheck
-import Bottleneck from 'bottleneck'
-
-export default async ({ github, core, maxConcurrent = 1 }, callback) => {
-  const stats = {
-    issues: 0,
-    prs: 0,
-    requests: 0,
-    artifacts: 0,
-  }
-
-  // Rate-Limiting and Throttling, see for details:
-  //   https://github.com/octokit/octokit.js/issues/1069#throttling
-  //   https://docs.github.com/en/rest/using-the-rest-api/best-practices-for-using-the-rest-api
-  const allLimits = new Bottleneck({
-    // Avoid concurrent requests
-    maxConcurrent,
-    // Will be updated with first `updateReservoir()` call below.
-    reservoir: 0,
-  })
-  // Pause between mutative requests
-  const writeLimits = new Bottleneck({ minTime: 1000 }).chain(allLimits)
-  github.hook.wrap('request', async (request, options) => {
-    // Requests to a different host do not count against the rate limit.
-    if (options.url.startsWith('https://github.com')) return request(options)
-    // Requests to the /rate_limit endpoint do not count against the rate limit.
-    if (options.url === '/rate_limit') return request(options)
-    // Search requests are in a different resource group, which allows 30 requests / minute.
-    // We do less than a handful each run, so not implementing throttling for now.
-    if (options.url.startsWith('/search/')) return request(options)
-    stats.requests++
-    if (['POST', 'PUT', 'PATCH', 'DELETE'].includes(options.method))
-      return writeLimits.schedule(request.bind(null, options))
-    else return allLimits.schedule(request.bind(null, options))
-  })
-
-  async function updateReservoir() {
-    let response
-    try {
-      response = await github.rest.rateLimit.get()
-    } catch (err) {
-      core.error(`Failed updating reservoir:\n${err}`)
-      // Keep retrying on failed rate limit requests instead of exiting the script early.
-      return
-    }
-    // Always keep 1000 spare requests for other jobs to do their regular duty.
-    // They normally use below 100, so 1000 is *plenty* of room to work with.
-    const reservoir = Math.max(0, response.data.resources.core.remaining - 1000)
-    core.info(`Updating reservoir to: ${reservoir}`)
-    allLimits.updateSettings({ reservoir })
-  }
-  await updateReservoir()
-  // Update remaining requests every minute to account for other jobs running in parallel.
-  const reservoirUpdater = setInterval(updateReservoir, 60 * 1000)
-
-  try {
-    await callback(stats)
-  } finally {
-    clearInterval(reservoirUpdater)
-    core.notice(
-      `Processed ${stats.prs} PRs, ${stats.issues} Issues, made ${stats.requests + stats.artifacts} API requests and downloaded ${stats.artifacts} artifacts.`,
-    )
-  }
-}
diff --git a/ci/github-script/withRateLimit.ts b/ci/github-script/withRateLimit.ts
new file mode 100644
index 000000000000..df3b62f6356d
--- /dev/null
+++ b/ci/github-script/withRateLimit.ts
@@ -0,0 +1,84 @@
+import Bottleneck from 'bottleneck'
+
+type GitHub = InstanceType<typeof import('@actions/github/lib/utils').GitHub>
+type Core = typeof import('@actions/core')
+
+export interface Stats {
+  issues: number
+  prs: number
+  requests: number
+  artifacts: number
+}
+
+export default async (
+  {
+    github,
+    core,
+    maxConcurrent = 1,
+  }: {
+    github: GitHub
+    core: Core
+    maxConcurrent?: number
+  },
+  callback: (stats: Stats) => Promise<void>,
+) => {
+  const stats: Stats = {
+    issues: 0,
+    prs: 0,
+    requests: 0,
+    artifacts: 0,
+  }
+
+  // Rate-Limiting and Throttling, see for details:
+  //   https://github.com/octokit/octokit.js/issues/1069#throttling
+  //   https://docs.github.com/en/rest/using-the-rest-api/best-practices-for-using-the-rest-api
+  const allLimits = new Bottleneck({
+    // Avoid concurrent requests
+    maxConcurrent,
+    // Will be updated with first `updateReservoir()` call below.
+    reservoir: 0,
+  })
+  // Pause between mutative requests
+  const writeLimits = new Bottleneck({ minTime: 1000 }).chain(allLimits)
+  github.hook.wrap('request', async (request, options) => {
+    // Requests to a different host do not count against the rate limit.
+    if (options.url.startsWith('https://github.com')) return request(options)
+    // Requests to the /rate_limit endpoint do not count against the rate limit.
+    if (options.url === '/rate_limit') return request(options)
+    // Search requests are in a different resource group, which allows 30 requests / minute.
+    // We do less than a handful each run, so not implementing throttling for now.
+    if (options.url.startsWith('/search/')) return request(options)
+    stats.requests++
+    if (['POST', 'PUT', 'PATCH', 'DELETE'].includes(options.method))
+      return writeLimits.schedule(async () => request(options))
+    else return allLimits.schedule(async () => request(options))
+  })
+
+  async function updateReservoir() {
+    let response: Awaited<ReturnType<typeof github.rest.rateLimit.get>>
+    try {
+      response = await github.rest.rateLimit.get()
+    } catch (err) {
+      core.error(`Failed updating reservoir:\n${err}`)
+      // Keep retrying on failed rate limit requests instead of exiting the script early.
+      return
+    }
+    // Always keep 1000 spare requests for other jobs to do their regular duty.
+    // They normally use below 100, so 1000 is *plenty* of room to work with.
+    const reservoir = Math.max(0, response.data.resources.core.remaining - 1000)
+    core.info(`Updating reservoir to: ${reservoir}`)
+    allLimits.updateSettings({ reservoir })
+  }
+  await updateReservoir()
+  // Update remaining requests every minute to account for other jobs running in parallel.
+  const reservoirUpdater = setInterval(updateReservoir, 60 * 1000)
+
+  try {
+    await callback(stats)
+  } finally {
+    clearInterval(reservoirUpdater)
+    core.notice(
+      `Processed ${stats.prs} PRs, ${stats.issues} Issues, made ${stats.requests + stats.artifacts} API requests and downloaded ${stats.artifacts} artifacts.`,
+    )
+  }
+}
