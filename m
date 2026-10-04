From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/{bot,merge,reviewers}: convert to TypeScript
Date: Sun, 04 Oct 2026 02:40:01 +0000
Message-ID: <570029.patch.9a16a2689c7e@nixpkgs.nixlore.dev>
In-Reply-To: <570029@nixpkgs.nixlore.dev>
References: <570029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570029/commits/9a16a2689c7e7a4d074c887b5f7519d57b79d126
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: gpt-6.1-sol (Codex, light)
(cherry picked from commit 148a05c8b7603d526ca0d334e7049ba756a5205b)
---
 .github/workflows/bot.yml     |   2 +-
 .github/workflows/comment.yml |   2 +-
 .github/workflows/review.yml  |   2 +-
 .github/workflows/test.yml    |   6 +-
 ci/README.md                  |   8 +-
 ci/github-script/README.md    |   4 +-
 ci/github-script/bot.js       | 852 -------------------------------
 ci/github-script/bot.ts       | 914 ++++++++++++++++++++++++++++++++++
 ci/github-script/merge.js     | 411 ---------------
 ci/github-script/merge.ts     | 472 ++++++++++++++++++
 ci/github-script/reviewers.js | 185 -------
 ci/github-script/reviewers.ts | 210 ++++++++
 ci/github-script/run          |   2 +-
 13 files changed, 1609 insertions(+), 1461 deletions(-)
 delete mode 100644 ci/github-script/bot.js
 create mode 100644 ci/github-script/bot.ts
 delete mode 100644 ci/github-script/merge.js
 create mode 100644 ci/github-script/merge.ts
 delete mode 100644 ci/github-script/reviewers.js
 create mode 100644 ci/github-script/reviewers.ts

diff --git a/.github/workflows/bot.yml b/.github/workflows/bot.yml
index d47bcc942131..b2e91ad485bf 100644
--- a/.github/workflows/bot.yml
+++ b/.github/workflows/bot.yml
@@ -76,7 +76,7 @@ jobs:
           github-token: ${{ steps.app-token.outputs.token || github.token }}
           retries: 3
           script: |
-            const { default: bot } = await import('${{ github.workspace }}/ci/github-script/bot.js')
+            const { default: bot } = await import('${{ github.workspace }}/ci/github-script/bot.ts')
             await bot({
               github,
               context,
diff --git a/.github/workflows/comment.yml b/.github/workflows/comment.yml
index 73b6e03bfa40..53d20b6927f8 100644
--- a/.github/workflows/comment.yml
+++ b/.github/workflows/comment.yml
@@ -43,7 +43,7 @@ jobs:
           github-token: ${{ steps.app-token.outputs.token || github.token }}
           retries: 3
           script: |
-            const { handleMergeComment } = await import('${{ github.workspace }}/ci/github-script/merge.js')
+            const { handleMergeComment } = await import('${{ github.workspace }}/ci/github-script/merge.ts')
             const { body, node_id } = context.payload.comment
 
             await handleMergeComment({
diff --git a/.github/workflows/review.yml b/.github/workflows/review.yml
index caf9421ff45b..bc7bfc55434a 100644
--- a/.github/workflows/review.yml
+++ b/.github/workflows/review.yml
@@ -40,7 +40,7 @@ jobs:
           github-token: ${{ steps.app-token.outputs.token || github.token }}
           retries: 3
           script: |
-            const { handleMergeComment } = await import('${{ github.workspace }}/ci/github-script/merge.js')
+            const { handleMergeComment } = await import('${{ github.workspace }}/ci/github-script/merge.ts')
 
             // PRs from forks don't have any PRs associated by default.
             // Thus, we request the PR number with an API call *to* the fork's repo.
diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
index 7037fb795caf..7d1f1681caa4 100644
--- a/.github/workflows/test.yml
+++ b/.github/workflows/test.yml
@@ -79,18 +79,18 @@ jobs:
               '.github/workflows/lint.yml',
               '.github/workflows/pull-request-target.yml',
               '.github/workflows/test.yml',
-              'ci/github-script/bot.js',
+              'ci/github-script/bot.ts',
               'ci/github-script/check-target-branch.ts',
               'ci/github-script/commits.ts',
               'ci/github-script/get-pr-commit-details.ts',
               'ci/github-script/lint-commits.ts',
               'ci/github-script/manual-file-edits.ts',
-              'ci/github-script/merge.js',
+              'ci/github-script/merge.ts',
               'ci/github-script/package.json',
               'ci/github-script/package-lock.json',
               'ci/github-script/prepare.ts',
               'ci/github-script/reminders.ts',
-              'ci/github-script/reviewers.js',
+              'ci/github-script/reviewers.ts',
               'ci/github-script/reviews.ts',
               'ci/github-script/supportedBranches.ts',
               'ci/github-script/supportedSystems.ts',
diff --git a/ci/README.md b/ci/README.md
index 00a2d8653515..aa0a99f79168 100644
--- a/ci/README.md
+++ b/ci/README.md
@@ -13,10 +13,10 @@ Run [`update-pinned.sh`](./update-pinned.sh) to update it.
 ## GitHub specific code
 
 Some of the code is specific to GitHub.
-This code is currently spread out over multiple places and written in both Bash and JavaScript.
-The goal is to eventually have all GitHub specific code in `ci/github-script` and written in JavaScript via `actions/github-script`.
+This code is currently spread out over multiple places and written in both Bash and TypeScript.
+The goal is to eventually have all GitHub specific code in `ci/github-script` and written in TypeScript via `actions/github-script`.
 A lot of code has already been migrated, but some Bash code still remains.
-New CI features need to be introduced in JavaScript, not Bash.
+New CI features need to be introduced in TypeScript, not Bash.
 
 ## Nixpkgs merge bot
 
@@ -24,7 +24,7 @@ The Nixpkgs merge bot empowers package maintainers by enabling them to merge PRs
 It serves as a bridge for maintainers to quickly respond to user feedback, facilitating a more self-reliant approach.
 Especially when considering there are roughly 20 maintainers for every committer, this bot is a game-changer.
 
-Following [RFC 172], the merge bot was originally implemented as a [python webapp](https://github.com/NixOS/nixpkgs-merge-bot), which has now been integrated into [`ci/github-script/bot.js`](./github-script/bot.js) and [`ci/github-script/merge.js`](./github-script/merge.js).
+Following [RFC 172], the merge bot was originally implemented as a [python webapp](https://github.com/NixOS/nixpkgs-merge-bot), which has now been integrated into [`ci/github-script/bot.ts`](./github-script/bot.ts) and [`ci/github-script/merge.ts`](./github-script/merge.ts).
 
 ### Using the merge bot
 
diff --git a/ci/github-script/README.md b/ci/github-script/README.md
index d47559081746..a53b465e8927 100644
--- a/ci/github-script/README.md
+++ b/ci/github-script/README.md
@@ -1,6 +1,6 @@
 # GitHub specific CI scripts
 
-This folder contains [`actions/github-script`](https://github.com/actions/github-script)-based JavaScript code.
+This folder contains [`actions/github-script`](https://github.com/actions/github-script)-based TypeScript code.
 It provides a `nix-shell` environment to run and test these actions locally.
 
 To run any of the scripts locally:
@@ -20,4 +20,4 @@ Run `./run labels OWNER REPO`, where OWNER is your username or "NixOS" and REPO
 
 Run `./run reminders OWNER REPO PR` to post the reminders that apply to the paths a pull request touches.
 
-To add a reminder, write the review body to `reminders/KEY.md` and list KEY with its path regexes in `reminders.js`.
+To add a reminder, write the review body to `reminders/KEY.md` and list KEY with its path regexes in `reminders.ts`.
diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
deleted file mode 100644
index dbe5238a1d50..000000000000
--- a/ci/github-script/bot.js
+++ /dev/null
@@ -1,852 +0,0 @@
-// @ts-nocheck
-import { readFile, writeFile } from 'node:fs/promises'
-import path from 'node:path'
-import { DefaultArtifactClient } from '@actions/artifact'
-import { handleMerge } from './merge.js'
-import { handleReviewers } from './reviewers.js'
-import { classify } from './supportedBranches.ts'
-import withRateLimit from './withRateLimit.ts'
-
-export default async ({ github, context, core, dry }) => {
-  const artifactClient = new DefaultArtifactClient()
-
-  // Detect if running in a fork (not NixOS/nixpkgs)
-  const isFork = context.repo.owner !== 'NixOS'
-
-  const orgId = (
-    await github.rest.orgs.get({
-      org: context.repo.owner,
-    })
-  ).data.id
-
-  async function downloadMaintainerMap(branch) {
-    let run
-
-    const commits = (
-      await github.rest.repos.listCommits({
-        ...context.repo,
-        sha: branch,
-        // We look at 10 commits to find a maintainer map, but this is an arbitrary number. The
-        // head commit might not have a map, if the queue was bypassed to merge it. This happens
-        // frequently on staging-esque branches. The branch with the highest chance of getting
-        // 10 consecutive bypassing commits is the stable staging-next branch. Luckily, this
-        // also means that the number of PRs open towards that branch is very low, so falling
-        // back to slightly imprecise maintainer data from master only has a marginal effect.
-        per_page: 10,
-      })
-    ).data
-
-    for (const commit of commits) {
-      const run = (
-        await github.rest.actions.listWorkflowRuns({
-          ...context.repo,
-          workflow_id: 'merge-group.yml',
-          status: 'success',
-          exclude_pull_requests: true,
-          per_page: 1,
-          head_sha: commit.sha,
-        })
-      ).data.workflow_runs[0]
-      if (!run) continue
-
-      const artifact = (
-        await github.rest.actions.listWorkflowRunArtifacts({
-          ...context.repo,
-          run_id: run.id,
-          name: 'maintainers',
-        })
-      ).data.artifacts[0]
-      if (!artifact || artifact.expired) continue
-
-      await artifactClient.downloadArtifact(artifact.id, {
-        findBy: {
-          repositoryName: context.repo.repo,
-          repositoryOwner: context.repo.owner,
-          token: core.getInput('github-token'),
-        },
-        path: path.resolve(path.join('branches', branch)),
-        expectedHash: artifact.digest,
-      })
-
-      return JSON.parse(
-        await readFile(
-          path.resolve(path.join('branches', branch, 'maintainers.json')),
-          'utf-8',
-        ),
-      )
-    }
-
-    // We get here when none of the 10 commits we looked at contained a maintainer map.
-    // For the master branch, we don't have any fallback options, so we error out.
-    // In forks without merge-group history, return empty map to allow testing.
-    if (branch === 'master') {
-      if (isFork) {
-        core.warning(
-          'No maintainer map found. Using empty map (expected in forks without merge-group history).',
-        )
-        return {}
-      }
-      throw new Error('No maintainer map found.')
-    }
-
-    // For other branches, we select a suitable fallback below.
-    const { stable, version } = classify(branch)
-
-    const release = `release-${version}`
-    if (stable && branch !== release) {
-      // Only fallback to the release branch from *other* stable branches.
-      // Explicitly avoids infinite recursion.
-      return await getMaintainerMap(release)
-    } else {
-      // Falling back to master as last resort.
-      // This can either be the case for unstable staging-esque or wip branches,
-      // or for the primary stable branch (release-XX.YY).
-      return await getMaintainerMap('master')
-    }
-  }
-
-  // Simple cache for maintainer maps to avoid downloading the same artifacts
-  // over and over again. Ultimately returns a promise, so the result must be
-  // awaited for.
-  const maintainerMaps = {}
-  function getMaintainerMap(branch) {
-    if (!maintainerMaps[branch]) {
-      maintainerMaps[branch] = downloadMaintainerMap(branch)
-    }
-    return maintainerMaps[branch]
-  }
-
-  // Caching the list of team members saves API requests when running the bot on the schedule and
-  // processing many PRs at once.
-  const members = {}
-  function getTeamMembers(team_slug) {
-    if (context.eventName === 'pull_request') {
-      // We have no chance of getting a token in the pull_request context with the right
-      // permissions to access the members endpoint below. Thus, we're pretending to have
-      // no members. This is OK; because this is only for the Test workflow, not for
-      // real use.
-      return []
-    }
-
-    // Forks don't have NixOS teams, return empty list
-    if (isFork) {
-      return []
-    }
-
-    if (!members[team_slug]) {
-      members[team_slug] = github.paginate(github.rest.teams.listMembersInOrg, {
-        org: context.repo.owner,
-        team_slug,
-        per_page: 100,
-      })
-    }
-
-    return members[team_slug]
-  }
-
-  // Caching users saves API requests when running the bot on the schedule and processing
-  // many PRs at once. It also helps to encapsulate the special logic we need, because
-  // actions/github doesn't support that endpoint fully, yet.
-  const users = {}
-  function getUser(id) {
-    if (!users[id]) {
-      users[id] = github
-        .request({
-          method: 'GET',
-          url: '/user/{id}',
-          id,
-        })
-        .then((resp) => resp.data)
-        .catch((e) => {
-          // User may have deleted their account
-          if (e.status === 404) return null
-          throw e
-        })
-    }
-
-    return users[id]
-  }
-
-  // Same for teams
-  const teams = {}
-  function getTeam(id) {
-    if (!teams[id]) {
-      teams[id] = github
-        .request({
-          method: 'GET',
-          url: '/organizations/{orgId}/team/{id}',
-          orgId,
-          id,
-        })
-        .then((resp) => resp.data)
-        .catch((e) => {
-          // Team may have been deleted
-          if (e.status === 404) return null
-          throw e
-        })
-    }
-
-    return teams[id]
-  }
-
-  async function handlePullRequest({ item, stats, events }) {
-    const log = (k, v) => core.info(`PR #${item.number} - ${k}: ${v}`)
-
-    const pull_number = item.number
-
-    // This API request is important for the merge-conflict label, because it triggers the
-    // creation of a new test merge commit. This is needed to actually determine the state of a PR.
-    const pull_request = (
-      await github.rest.pulls.get({
-        ...context.repo,
-        pull_number,
-      })
-    ).data
-
-    log('author', pull_request.user?.login)
-
-    const maintainers = await getMaintainerMap(pull_request.base.ref)
-
-    // Check for any human reviews other than the PR author, GitHub actions and other GitHub apps.
-    // `commit { oid }` is needed by handleMerge to verify approvals are against the current head.
-    const reviews = (
-      await github.graphql(
-        `query($owner: String!, $repo: String!, $pr: Int!) {
-        repository(owner: $owner, name: $repo) {
-          pullRequest(number: $pr) {
-            # Unlikely that there's ever more than 100 reviews, so let's not bother,
-            # but once https://github.com/actions/github-script/issues/309 is resolved,
-            # it would be easy to enable pagination.
-            reviews(first: 100) {
-              nodes {
-                state
-                commit { oid }
-                user: author {
-                  # Only get users, no bots
-                  ... on User {
-                    login
-                    # Set the id field in the resulting JSON to GraphQL's databaseId
-                    # databaseId in GraphQL-land is the same as id in REST-land
-                    id: databaseId
-                  }
-                }
-                onBehalfOf(first: 100) {
-                  nodes {
-                    slug
-                  }
-                }
-              }
-            }
-          }
-        }
-      }`,
-        {
-          owner: context.repo.owner,
-          repo: context.repo.repo,
-          pr: pull_number,
-        },
-      )
-    ).repository.pullRequest.reviews.nodes.filter(
-      (r) =>
-        // The `... on User` makes it such that .login only exists for users,
-        // but we still need to filter the others out.
-        // Accounts could be deleted as well, so don't count them.
-        r.user?.login &&
-        // Also exclude author reviews, can't request their review in any case
-        r.user.id !== pull_request.user?.id,
-    )
-
-    const merge_bot_eligible = await handleMerge({
-      github,
-      context,
-      core,
-      log,
-      dry,
-      pull_request,
-      events,
-      reviews,
-      maintainers,
-      getTeamMembers,
-      getUser,
-    })
-
-    const approvals = new Set(
-      reviews
-        .filter((review) => review.state === 'APPROVED')
-        .map((review) => review.user?.id),
-    )
-
-    // After creation of a Pull Request, `merge_commit_sha` will be null initially:
-    // The very first merge commit will only be calculated after a little while.
-    // To avoid labeling the PR as conflicted before that, we wait a few minutes.
-    // This is intentionally less than the time that Eval takes, so that the label job
-    // running after Eval can indeed label the PR as conflicted if that is the case.
-    const merge_commit_sha_valid =
-      Date.now() - new Date(pull_request.created_at) > 3 * 60 * 1000
-
-    const prLabels = {
-      // We intentionally don't use the mergeable or mergeable_state attributes.
-      // Those have an intermediate state while the test merge commit is created.
-      // This doesn't work well for us, because we might have just triggered another
-      // test merge commit creation by request the pull request via API at the start
-      // of this function.
-      // The attribute merge_commit_sha keeps the old value of null or the hash *until*
-      // the new test merge commit has either successfully been created or failed so.
-      // This essentially means we are updating the merge conflict label in two steps:
-      // On the first pass of the day, we just fetch the pull request, which triggers
-      // the creation. At this stage, the label is likely not updated, yet.
-      // The second pass will then read the result from the first pass and set the label.
-      '2.status: merge conflict':
-        merge_commit_sha_valid && !pull_request.merge_commit_sha,
-      '2.status: merge-bot eligible': merge_bot_eligible,
-      '12.approvals: 1': approvals.size === 1,
-      '12.approvals: 2': approvals.size === 2,
-      '12.approvals: 3+': approvals.size >= 3,
-      '12.first-time contribution': [
-        'NONE',
-        'FIRST_TIMER',
-        'FIRST_TIME_CONTRIBUTOR',
-      ].includes(pull_request.author_association),
-    }
-
-    const { id: run_id, conclusion } =
-      (
-        await github.rest.actions.listWorkflowRuns({
-          ...context.repo,
-          workflow_id: 'pull-request-target.yml',
-          event: 'pull_request_target',
-          exclude_pull_requests: true,
-          head_sha: pull_request.head.sha,
-        })
-      ).data.workflow_runs[0] ??
-      // TODO: Remove this after 2026-02-01, at which point all pr.yml artifacts will have expired.
-      (
-        await github.rest.actions.listWorkflowRuns({
-          ...context.repo,
-          // In older PRs, we need pr.yml instead of pull-request-target.yml.
-          workflow_id: 'pr.yml',
-          event: 'pull_request_target',
-          exclude_pull_requests: true,
-          head_sha: pull_request.head.sha,
-        })
-      ).data.workflow_runs[0] ??
-      {}
-
-    // Newer PRs might not have run Eval to completion, yet.
-    // Older PRs might not have an eval.yml workflow, yet.
-    // In either case we continue without fetching an artifact on a best-effort basis.
-    log('Last eval run', run_id ?? '<n/a>')
-
-    if (conclusion === 'success') {
-      Object.assign(prLabels, {
-        // We only set this label if the latest eval run was successful, because if it was not, it
-        // *could* have requested reviewers. We will let the PR author fix CI first, before "escalating"
-        // this PR to "needs: reviewer".
-        // Since the first Eval run on a PR always sets rebuild labels, the same PR will be "recently
-        // updated" for the next scheduled run. Thus, this label will still be set within a few minutes
-        // after a PR is created, if required.
-        // Note that a "requested reviewer" disappears once they have given a review, so we check
-        // existing reviews, too.
-        '9.needs: reviewer':
-          !pull_request.draft &&
-          pull_request.requested_reviewers.length === 0 &&
-          reviews.length === 0,
-      })
-    }
-
-    const artifact =
-      run_id &&
-      (
-        await github.rest.actions.listWorkflowRunArtifacts({
-          ...context.repo,
-          run_id,
-          name: 'comparison',
-        })
-      ).data.artifacts[0]
-
-    // Instead of checking the boolean artifact.expired, we will give us a minute to
-    // actually download the artifact in the next step and avoid that race condition.
-    // Older PRs, where the workflow run was already eval.yml, but the artifact was not
-    // called "comparison", yet, will skip the download.
-    const expired =
-      !artifact ||
-      new Date(artifact?.expires_at ?? 0) < new Date(Date.now() + 60 * 1000)
-    log('Artifact expires at', artifact?.expires_at ?? '<n/a>')
-    if (!expired) {
-      stats.artifacts++
-
-      await artifactClient.downloadArtifact(artifact.id, {
-        findBy: {
-          repositoryName: context.repo.repo,
-          repositoryOwner: context.repo.owner,
-          token: core.getInput('github-token'),
-        },
-        path: path.resolve(pull_number.toString()),
-        expectedHash: artifact.digest,
-      })
-
-      const changedPaths = JSON.parse(
-        await readFile(`${pull_number}/changed-paths.json`, 'utf-8'),
-      )
-      const evalLabels = changedPaths.labels
-
-      // Fetch all PR commits to check their messages for package patterns
-      const prCommits = await github.paginate(github.rest.pulls.listCommits, {
-        ...context.repo,
-        pull_number,
-        per_page: 100,
-      })
-
-      // label llm-assisted PRs accordingly, retaining it if manually set
-      const assistedByPattern = /Assisted-by: (?!nix-init)/i
-      if (prCommits.some((c) => assistedByPattern.test(c.commit.message))) {
-        evalLabels['llm-assisted'] = true
-      }
-
-      const commitSubjects = prCommits.map(
-        (c) => c.commit.message.split('\n')[0],
-      )
-
-      // Label new package PRs: "packagename: init at X.Y.Z"
-      // Exclude NixOS module commits like "nixos/timekpr: init at 0.5.8"
-      const newPackagePattern = /^(?<!nixos\/)\S+: init at\b/
-      const hasNewPackages = changedPaths.attrdiff?.added?.length > 0
-      const commitsIndicateNewPackage = commitSubjects.some((msg) =>
-        newPackagePattern.test(msg),
-      )
-      evalLabels['8.has: package (new)'] =
-        hasNewPackages && commitsIndicateNewPackage
-
-      // Label package update PRs: "packagename: X.Y.Z -> A.B.C"
-      // Matches versions like: 1.2.3, 0-unstable-2024-01-15, 1.3rc1, alpha, unstable
-      // Exclude NixOS module commits like "nixos/ncps: types.str -> types.path"
-      const updatePackagePattern =
-        /^(?<!nixos\/)\S+: [\w.-]*\d[\w.-]* (->|→) [\w.-]*\d[\w.-]*$/
-      const commitsIndicateUpdate = commitSubjects.some((msg) =>
-        updatePackagePattern.test(msg),
-      )
-      evalLabels['8.has: package (update)'] = commitsIndicateUpdate
-
-      // TODO: Get "changed packages" information from list of changed by-name files
-      // in addition to just the Eval results, to make this work for these packages
-      // when Eval results have expired as well.
-      let packages
-      try {
-        packages = JSON.parse(
-          await readFile(`${pull_number}/packages.json`, 'utf-8'),
-        )
-      } catch (e) {
-        if (e.code !== 'ENOENT') throw e
-        // TODO: Remove this fallback code once all old artifacts without packages.json
-        // have expired. This should be the case in ~ February 2026.
-        packages = Array.from(
-          new Set(
-            Object.values(
-              JSON.parse(
-                await readFile(`${pull_number}/maintainers.json`, 'utf-8'),
-              ),
-            ).flat(1),
-          ),
-        )
-      }
-
-      Object.assign(prLabels, evalLabels, {
-        '11.by: package-maintainer':
-          Boolean(packages.length) &&
-          packages.every((pkg) =>
-            maintainers[pkg]?.includes(pull_request.user.id),
-          ),
-        '12.approved-by: package-maintainer': packages.some((pkg) =>
-          maintainers[pkg]?.some((m) => approvals.has(m)),
-        ),
-      })
-
-      if (!pull_request.draft) {
-        let owners = []
-        try {
-          // TODO: Create owner map similar to maintainer map.
-          owners =
-            (await readFile(`${pull_number}/owners.txt`, 'utf-8')).match(
-              /[^\n]+/g,
-            ) || []
-        } catch (e) {
-          // Older artifacts don't have the owners.txt, yet.
-          if (e.code !== 'ENOENT') throw e
-        }
-
-        let team_maintainers = []
-        try {
-          team_maintainers = Object.keys(
-            JSON.parse(await readFile(`${pull_number}/teams.json`, 'utf-8')),
-          ).map((id) => parseInt(id))
-        } catch (e) {
-          // Older artifacts don't have the teams.json, yet.
-          if (e.code !== 'ENOENT') throw e
-        }
-
-        // TODO: Use maintainer map instead of the artifact.
-        const user_maintainers = Object.keys(
-          JSON.parse(
-            await readFile(`${pull_number}/maintainers.json`, 'utf-8'),
-          ),
-        ).map((id) => parseInt(id))
-
-        prLabels['7.no default reviewers'] =
-          user_maintainers.length === 0 &&
-          team_maintainers.length === 0 &&
-          owners.length === 0
-
-        // We set this label earlier already, but the current PR state can be very different
-        // after handleReviewers has requested reviews, so update it in this case to prevent
-        // this label from flip-flopping.
-        prLabels['9.needs: reviewer'] = await handleReviewers({
-          github,
-          context,
-          core,
-          log,
-          dry,
-          pull_request,
-          reviews,
-          user_maintainers,
-          team_maintainers,
-          owners,
-          getUser,
-          getTeam,
-        })
-      }
-    }
-
-    return prLabels
-  }
-
-  // Returns true if the issue was closed. In this case, the labeling does not need to
-  // continue for this issue. Returns false if no action was taken.
-  async function handleAutoClose(item) {
-    const issue_number = item.number
-
-    if (item.labels.some(({ name }) => name === '0.kind: packaging request')) {
-      const body = [
-        'Thank you for your interest in packaging new software in Nixpkgs. Unfortunately, to mitigate the unsustainable growth of unmaintained packages, **Nixpkgs is no longer accepting package requests** via Issues.',
-        '',
-        'As a [volunteer community][community], we are always open to new contributors. If you wish to see this package in Nixpkgs, **we encourage you to [contribute] it yourself**, via a Pull Request. Anyone can [become a package maintainer][maintainers]! You can find language-specific packaging information in the [Nixpkgs Manual][nixpkgs]. Should you need any help, please reach out to the community on [Matrix] or [Discourse].',
-        '',
-        '[community]: https://nixos.org/community',
-        '[contribute]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package',
-        '[maintainers]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md',
-        '[nixpkgs]: https://nixos.org/manual/nixpkgs/unstable/',
-        '[Matrix]: https://matrix.to/#/#dev:nixos.org',
-        '[Discourse]: https://discourse.nixos.org/c/dev/14',
-      ].join('\n')
-
-      core.info(`Issue #${item.number}: auto-closed`)
-
-      if (!dry) {
-        await github.rest.issues.createComment({
-          ...context.repo,
-          issue_number,
-          body,
-        })
-
-        await github.rest.issues.update({
-          ...context.repo,
-          issue_number,
-          state: 'closed',
-          state_reason: 'not_planned',
-        })
-      }
-
-      return true
-    }
-    return false
-  }
-
-  async function handle({ item, stats }) {
-    try {
-      const log = (k, v, skip) => {
-        core.info(`#${item.number} - ${k}: ${v}${skip ? ' (skipped)' : ''}`)
-        return skip
-      }
-
-      log('Last updated at', item.updated_at)
-      log('URL', item.html_url)
-
-      const issue_number = item.number
-
-      const itemLabels = {}
-
-      const events = await github.paginate(
-        github.rest.issues.listEventsForTimeline,
-        {
-          ...context.repo,
-          issue_number,
-          per_page: 100,
-        },
-      )
-
-      const latest_event_at = new Date(
-        events
-          .filter(({ event }) =>
-            [
-              // These events are hand-picked from:
-              //   https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28
-              // Each of those causes a PR/issue to *not* be considered as stale anymore.
-              // Most of these use created_at.
-              'assigned',
-              'commented', // uses updated_at, because that could be > created_at
-              'committed', // uses committer.date
-              ...(item.labels.some(({ name }) => name === '5.scope: tracking')
-                ? ['cross-referenced']
-                : []),
-              'head_ref_force_pushed',
-              'milestoned',
-              'pinned',
-              'ready_for_review',
-              'renamed',
-              'reopened',
-              'review_dismissed',
-              'review_requested',
-              'reviewed', // uses submitted_at
-              'unlocked',
-              'unmarked_as_duplicate',
-            ].includes(event),
-          )
-          .map(
-            ({ created_at, updated_at, committer, submitted_at }) =>
-              new Date(
-                updated_at ?? created_at ?? submitted_at ?? committer.date,
-              ),
-          )
-          // Reverse sort by date value. The default sort() sorts by string representation, which is bad for dates.
-          .sort((a, b) => b - a)
-          .at(0) ?? item.created_at,
-      )
-      log('latest_event_at', latest_event_at.toISOString())
-
-      const stale_at = new Date(new Date().setDate(new Date().getDate() - 180))
-      const is_stale = latest_event_at < stale_at
-
-      if (item.pull_request || context.payload.pull_request) {
-        // No need to compute merge commits for stale PRs over and over again.
-        // This increases the repo size on GitHub's side unnecessarily and wastes
-        // a lot of API requests, too. Any relevant change will result in the
-        // stale status to change and thus pick up the PR again for labeling.
-        if (!is_stale) {
-          stats.prs++
-          Object.assign(
-            itemLabels,
-            await handlePullRequest({ item, stats, events }),
-          )
-        }
-      } else {
-        stats.issues++
-        if (item.labels.some(({ name }) => name === '4.workflow: auto-close')) {
-          // If this returns true, the issue was closed. In this case we return, to not
-          // label the issue anymore. Most importantly this avoids unlabeling stale issues
-          // which are closed via auto-close.
-          if (await handleAutoClose(item)) return
-        }
-      }
-
-      // Create a map (Label -> Boolean) of all currently set labels.
-      // Each label is set to True and can be disabled later.
-      const before = Object.fromEntries(
-        (
-          await github.paginate(github.rest.issues.listLabelsOnIssue, {
-            ...context.repo,
-            issue_number,
-          })
-        ).map(({ name }) => [name, true]),
-      )
-
-      Object.assign(itemLabels, {
-        '2.status: stale': !before['1.severity: security'] && is_stale,
-      })
-
-      const after = Object.assign({}, before, itemLabels)
-
-      // No need for an API request, if all labels are the same.
-      const hasChanges = Object.keys(after).some(
-        (name) => (before[name] ?? false) !== after[name],
-      )
-      if (log('Has label changes', hasChanges, !hasChanges)) return
-
-      // Skipping labeling on a pull_request event, because we have no privileges.
-      const labels = Object.entries(after)
-        .filter(([, value]) => value)
-        .map(([name]) => name)
-      if (log('Set labels', labels, dry)) return
-
-      await github.rest.issues.setLabels({
-        ...context.repo,
-        issue_number,
-        labels,
-      })
-    } catch (cause) {
-      throw new Error(`Labeling #${item.number} failed.`, { cause })
-    }
-  }
-
-  // Controls level of parallelism. Applies to both the number of concurrent requests
-  // as well as the number of concurrent workers going through the list of PRs.
-  // We'll only boost concurrency when we're running many PRs in parallel on a schedule,
-  // but not for single PRs. This avoids things going wild, when we accidentally make
-  // too many API requests on treewides.
-  const maxConcurrent = context.payload.pull_request ? 1 : 20
-
-  await withRateLimit({ github, core, maxConcurrent }, async (stats) => {
-    if (context.payload.pull_request) {
-      await handle({ item: context.payload.pull_request, stats })
-    } else {
-      // We don't use filters here because that causes GitHub to use an often-outdated index,
-      // resulting in the cursor not being updated, and therefore causing the same PRs
-      // to use up our rate limit over and over again.
-      const lastRun = (
-        await github.rest.actions.listWorkflowRuns({
-          ...context.repo,
-          workflow_id: 'bot.yml',
-        })
-      ).data.workflow_runs.find(
-        (run) => run.event === 'schedule' && run.conclusion === 'success',
-      )
-
-      core.info(
-        `Last successful run created at: ${lastRun?.created_at ?? '<n/a>'}`,
-      )
-
-      const cutoff = new Date(
-        Math.max(
-          // Go back as far as the last successful run of this workflow to make sure
-          // we are not leaving anyone behind on GHA failures.
-          // Defaults to go back 1 hour on the first run.
-          new Date(
-            lastRun?.created_at ?? Date.now() - 1 * 60 * 60 * 1000,
-          ).getTime(),
-          // Go back max. 1 day to prevent hitting all API rate limits immediately,
-          // when GH API returns a wrong workflow by accident.
-          Date.now() - 24 * 60 * 60 * 1000,
-        ),
-      )
-      core.info(`cutoff timestamp: ${cutoff.toISOString()}`)
-
-      const updatedItems = await github.paginate(
-        github.rest.search.issuesAndPullRequests,
-        {
-          q: [
-            `repo:"${context.repo.owner}/${context.repo.repo}"`,
-            'is:open',
-            `updated:>=${cutoff.toISOString()}`,
-          ].join(' AND '),
-          per_page: 100,
-          // TODO: Remove after 2025-11-04, when it becomes the default.
-          advanced_search: true,
-        },
-      )
-
-      let cursor
-
-      // No workflow run available the first time.
-      if (lastRun) {
-        // The cursor to iterate through the full list of issues and pull requests
-        // is passed between jobs as an artifact.
-        const artifact = (
-          await github.rest.actions.listWorkflowRunArtifacts({
-            ...context.repo,
-            run_id: lastRun.id,
-            name: 'pagination-cursor',
-          })
-        ).data.artifacts[0]
-
-        // If the artifact is not available, the next iteration starts at the beginning.
-        if (artifact && !artifact.expired) {
-          stats.artifacts++
-
-          const { downloadPath } = await artifactClient.downloadArtifact(
-            artifact.id,
-            {
-              findBy: {
-                repositoryName: context.repo.repo,
-                repositoryOwner: context.repo.owner,
-                token: core.getInput('github-token'),
-              },
-              expectedHash: artifact.digest,
-            },
-          )
-
-          cursor = await readFile(path.resolve(downloadPath, 'cursor'), 'utf-8')
-        }
-      }
-
-      // From GitHub's API docs:
-      //   GitHub's REST API considers every pull request an issue, but not every issue is a pull request.
-      //   For this reason, "Issues" endpoints may return both issues and pull requests in the response.
-      //   You can identify pull requests by the pull_request key.
-      const allItems = await github.rest.issues.listForRepo({
-        ...context.repo,
-        state: 'open',
-        sort: 'created',
-        direction: 'asc',
-        per_page: 100,
-        after: cursor,
-      })
-
-      // Regex taken and comment adjusted from:
-      // https://github.com/octokit/plugin-paginate-rest.js/blob/8e5da25f975d2f31dda6b8b588d71f2c768a8df2/src/iterator.ts#L36-L41
-      // `allItems.headers.link` format:
-      //   <https://api.github.com/repositories/4542716/issues?page=3&per_page=100&after=Y3Vyc29yOnYyOpLPAAABl8qNnYDOvnSJxA%3D%3D>; rel="next",
-      //   <https://api.github.com/repositories/4542716/issues?page=1&per_page=100&before=Y3Vyc29yOnYyOpLPAAABl8xFV9DOvoouJg%3D%3D>; rel="prev"
-      // Sets `next` to undefined if "next" URL is not present or `link` header is not set.
-      const next = ((allItems.headers.link ?? '').match(
-        /<([^<>]+)>;\s*rel="next"/,
-      ) ?? [])[1]
-      if (next) {
-        cursor = new URL(next).searchParams.get('after')
-        const uploadPath = path.resolve('cursor')
-        await writeFile(uploadPath, cursor, 'utf-8')
-        if (dry) {
-          core.info(`pagination-cursor: ${cursor} (upload skipped)`)
-        } else {
-          // No stats.artifacts++, because this does not allow passing a custom token.
-          // Thus, the upload will not happen with the app token, but the default github.token.
-          core.info(`pagination-cursor: ${cursor}`)
-          await artifactClient.uploadArtifact(
-            'pagination-cursor',
-            [uploadPath],
-            path.resolve('.'),
-            {
-              retentionDays: 1,
-            },
-          )
-        }
-      } else {
-        core.info('pagination-cursor: <n/a>')
-      }
-
-      // Some items might be in both search results, so filtering out duplicates as well.
-      const items = []
-        .concat(updatedItems, allItems.data)
-        .filter(
-          (thisItem, idx, arr) =>
-            idx ===
-            arr.findIndex((firstItem) => firstItem.number === thisItem.number),
-        )
-
-      // Instead of handling all items in parallel we set up some workers to handle the queue
-      // with more controlled parallelism. This avoids problems with `pull_request` fetched at
-      // the beginning getting out of date towards the end, because it took the whole job 20
-      // minutes or more to go through 100's of PRs.
-      await Promise.all(
-        Array.from({ length: maxConcurrent }, async () => {
-          while (true) {
-            const item = items.pop()
-            if (!item) break
-            try {
-              await handle({ item, stats })
-            } catch (e) {
-              core.setFailed(`${e.message}\n${e.cause.stack}`)
-            }
-          }
-        }),
-      )
-    }
-  })
-}
diff --git a/ci/github-script/bot.ts b/ci/github-script/bot.ts
new file mode 100644
index 000000000000..5ff55f666ba7
--- /dev/null
+++ b/ci/github-script/bot.ts
@@ -0,0 +1,914 @@
+import { readFile, writeFile } from 'node:fs/promises'
+import path from 'node:path'
+import { DefaultArtifactClient } from '@actions/artifact'
+import {
+  handleMerge,
+  type Maintainers,
+  type MergeProps,
+  type Review,
+  type TimelineEvent,
+  type User,
+} from './merge.ts'
+import { handleReviewers } from './reviewers.ts'
+import { classify } from './supportedBranches.ts'
+import withRateLimit, { type Stats } from './withRateLimit.ts'
+
+type GitHub = MergeProps['github']
+type Item = Pick<
+  Awaited<ReturnType<GitHub['rest']['issues']['listForRepo']>>['data'][number],
+  'number' | 'updated_at' | 'created_at' | 'html_url' | 'pull_request'
+> & { labels: ({ name?: string } | string)[] }
+type ReviewNode = Omit<Review, 'user'> & { user: Partial<User> | null }
+interface ChangedPaths {
+  labels: Record<string, boolean>
+  attrdiff?: { added?: string[] }
+}
+
+export default async ({
+  github,
+  context,
+  core,
+  dry,
+}: Pick<MergeProps, 'github' | 'context' | 'core' | 'dry'>) => {
+  const artifactClient = new DefaultArtifactClient()
+
+  // Detect if running in a fork (not NixOS/nixpkgs)
+  const isFork = context.repo.owner !== 'NixOS'
+
+  const orgId = (
+    await github.rest.orgs.get({
+      org: context.repo.owner,
+    })
+  ).data.id
+
+  async function downloadMaintainerMap(branch: string): Promise<Maintainers> {
+    const commits = (
+      await github.rest.repos.listCommits({
+        ...context.repo,
+        sha: branch,
+        // We look at 10 commits to find a maintainer map, but this is an arbitrary number. The
+        // head commit might not have a map, if the queue was bypassed to merge it. This happens
+        // frequently on staging-esque branches. The branch with the highest chance of getting
+        // 10 consecutive bypassing commits is the stable staging-next branch. Luckily, this
+        // also means that the number of PRs open towards that branch is very low, so falling
+        // back to slightly imprecise maintainer data from master only has a marginal effect.
+        per_page: 10,
+      })
+    ).data
+
+    for (const commit of commits) {
+      const run = (
+        await github.rest.actions.listWorkflowRuns({
+          ...context.repo,
+          workflow_id: 'merge-group.yml',
+          status: 'success',
+          exclude_pull_requests: true,
+          per_page: 1,
+          head_sha: commit.sha,
+        })
+      ).data.workflow_runs[0]
+      if (!run) continue
+
+      const artifact = (
+        await github.rest.actions.listWorkflowRunArtifacts({
+          ...context.repo,
+          run_id: run.id,
+          name: 'maintainers',
+        })
+      ).data.artifacts[0]
+      if (!artifact || artifact.expired) continue
+
+      await artifactClient.downloadArtifact(artifact.id, {
+        findBy: {
+          workflowRunId: run.id,
+          repositoryName: context.repo.repo,
+          repositoryOwner: context.repo.owner,
+          token: core.getInput('github-token'),
+        },
+        path: path.resolve(path.join('branches', branch)),
+        expectedHash: artifact.digest ?? undefined,
+      })
+
+      return JSON.parse(
+        await readFile(
+          path.resolve(path.join('branches', branch, 'maintainers.json')),
+          'utf-8',
+        ),
+      )
+    }
+
+    // We get here when none of the 10 commits we looked at contained a maintainer map.
+    // For the master branch, we don't have any fallback options, so we error out.
+    // In forks without merge-group history, return empty map to allow testing.
+    if (branch === 'master') {
+      if (isFork) {
+        core.warning(
+          'No maintainer map found. Using empty map (expected in forks without merge-group history).',
+        )
+        return {}
+      }
+      throw new Error('No maintainer map found.')
+    }
+
+    // For other branches, we select a suitable fallback below.
+    const { stable, version } = classify(branch)
+
+    const release = `release-${version}`
+    if (stable && branch !== release) {
+      // Only fallback to the release branch from *other* stable branches.
+      // Explicitly avoids infinite recursion.
+      return await getMaintainerMap(release)
+    } else {
+      // Falling back to master as last resort.
+      // This can either be the case for unstable staging-esque or wip branches,
+      // or for the primary stable branch (release-XX.YY).
+      return await getMaintainerMap('master')
+    }
+  }
+
+  // Simple cache for maintainer maps to avoid downloading the same artifacts
+  // over and over again. Ultimately returns a promise, so the result must be
+  // awaited for.
+  const maintainerMaps: Record<string, Promise<Maintainers>> = {}
+  function getMaintainerMap(branch: string): Promise<Maintainers> {
+    if (!maintainerMaps[branch]) {
+      maintainerMaps[branch] = downloadMaintainerMap(branch)
+    }
+    return maintainerMaps[branch]
+  }
+
+  // Caching the list of team members saves API requests when running the bot on the schedule and
+  // processing many PRs at once.
+  const members: Record<string, Promise<User[]>> = {}
+  function getTeamMembers(team_slug: string) {
+    if (context.eventName === 'pull_request') {
+      // We have no chance of getting a token in the pull_request context with the right
+      // permissions to access the members endpoint below. Thus, we're pretending to have
+      // no members. This is OK; because this is only for the Test workflow, not for
+      // real use.
+      return []
+    }
+
+    // Forks don't have NixOS teams, return empty list
+    if (isFork) {
+      return []
+    }
+
+    if (!members[team_slug]) {
+      members[team_slug] = github.paginate(github.rest.teams.listMembersInOrg, {
+        org: context.repo.owner,
+        team_slug,
+        per_page: 100,
+      })
+    }
+
+    return members[team_slug]
+  }
+
+  // Caching users saves API requests when running the bot on the schedule and processing
+  // many PRs at once. It also helps to encapsulate the special logic we need, because
+  // actions/github doesn't support that endpoint fully, yet.
+  const users: Record<number, Promise<User | null>> = {}
+  function getUser(id: number) {
+    if (!users[id]) {
+      users[id] = github
+        .request<User>({
+          method: 'GET',
+          url: '/user/{id}',
+          id,
+        })
+        .then((resp) => resp.data)
+        .catch((e) => {
+          // User may have deleted their account
+          if (e.status === 404) return null
+          throw e
+        })
+    }
+
+    return users[id]
+  }
+
+  // Same for teams
+  const teams: Record<number, Promise<{ slug: string } | null>> = {}
+  function getTeam(id: number) {
+    if (!teams[id]) {
+      teams[id] = github
+        .request<{ slug: string }>({
+          method: 'GET',
+          url: '/organizations/{orgId}/team/{id}',
+          orgId,
+          id,
+        })
+        .then((resp) => resp.data)
+        .catch((e) => {
+          // Team may have been deleted
+          if (e.status === 404) return null
+          throw e
+        })
+    }
+
+    return teams[id]
+  }
+
+  async function handlePullRequest({
+    item,
+    stats,
+    events,
+  }: {
+    item: Item
+    stats: Stats
+    events: TimelineEvent[]
+  }) {
+    const log = (k: string, v: unknown) =>
+      core.info(`PR #${item.number} - ${k}: ${v}`)
+
+    const pull_number = item.number
+
+    // This API request is important for the merge-conflict label, because it triggers the
+    // creation of a new test merge commit. This is needed to actually determine the state of a PR.
+    const pull_request = (
+      await github.rest.pulls.get({
+        ...context.repo,
+        pull_number,
+      })
+    ).data
+
+    log('author', pull_request.user?.login)
+
+    const maintainers = await getMaintainerMap(pull_request.base.ref)
+
+    // Check for any human reviews other than the PR author, GitHub actions and other GitHub apps.
+    // `commit { oid }` is needed by handleMerge to verify approvals are against the current head.
+    const reviews = (
+      await github.graphql<{
+        repository: { pullRequest: { reviews: { nodes: ReviewNode[] } } }
+      }>(
+        `query($owner: String!, $repo: String!, $pr: Int!) {
+        repository(owner: $owner, name: $repo) {
+          pullRequest(number: $pr) {
+            # Unlikely that there's ever more than 100 reviews, so let's not bother,
+            # but once https://github.com/actions/github-script/issues/309 is resolved,
+            # it would be easy to enable pagination.
+            reviews(first: 100) {
+              nodes {
+                state
+                commit { oid }
+                user: author {
+                  # Only get users, no bots
+                  ... on User {
+                    login
+                    # Set the id field in the resulting JSON to GraphQL's databaseId
+                    # databaseId in GraphQL-land is the same as id in REST-land
+                    id: databaseId
+                  }
+                }
+                onBehalfOf(first: 100) {
+                  nodes {
+                    slug
+                  }
+                }
+              }
+            }
+          }
+        }
+      }`,
+        {
+          owner: context.repo.owner,
+          repo: context.repo.repo,
+          pr: pull_number,
+        },
+      )
+    ).repository.pullRequest.reviews.nodes.filter(
+      (r): r is Review =>
+        // The `... on User` makes it such that .login only exists for users,
+        // but we still need to filter the others out.
+        // Accounts could be deleted as well, so don't count them.
+        !!r.user?.login &&
+        typeof r.user.id === 'number' &&
+        // Also exclude author reviews, can't request their review in any case
+        r.user.id !== pull_request.user?.id,
+    )
+
+    const merge_bot_eligible = await handleMerge({
+      github,
+      context,
+      core,
+      log,
+      dry,
+      pull_request,
+      events,
+      reviews,
+      maintainers,
+      getTeamMembers,
+      getUser,
+    })
+
+    const approvals = new Set(
+      reviews
+        .filter((review) => review.state === 'APPROVED')
+        .map((review) => review.user?.id),
+    )
+
+    // After creation of a Pull Request, `merge_commit_sha` will be null initially:
+    // The very first merge commit will only be calculated after a little while.
+    // To avoid labeling the PR as conflicted before that, we wait a few minutes.
+    // This is intentionally less than the time that Eval takes, so that the label job
+    // running after Eval can indeed label the PR as conflicted if that is the case.
+    const merge_commit_sha_valid =
+      Date.now() - new Date(pull_request.created_at).getTime() > 3 * 60 * 1000
+
+    const prLabels: Record<string, boolean> = {
+      // We intentionally don't use the mergeable or mergeable_state attributes.
+      // Those have an intermediate state while the test merge commit is created.
+      // This doesn't work well for us, because we might have just triggered another
+      // test merge commit creation by request the pull request via API at the start
+      // of this function.
+      // The attribute merge_commit_sha keeps the old value of null or the hash *until*
+      // the new test merge commit has either successfully been created or failed so.
+      // This essentially means we are updating the merge conflict label in two steps:
+      // On the first pass of the day, we just fetch the pull request, which triggers
+      // the creation. At this stage, the label is likely not updated, yet.
+      // The second pass will then read the result from the first pass and set the label.
+      '2.status: merge conflict':
+        merge_commit_sha_valid && !pull_request.merge_commit_sha,
+      '2.status: merge-bot eligible': merge_bot_eligible,
+      '12.approvals: 1': approvals.size === 1,
+      '12.approvals: 2': approvals.size === 2,
+      '12.approvals: 3+': approvals.size >= 3,
+      '12.first-time contribution': [
+        'NONE',
+        'FIRST_TIMER',
+        'FIRST_TIME_CONTRIBUTOR',
+      ].includes(pull_request.author_association),
+    }
+
+    const { id: run_id, conclusion } =
+      (
+        await github.rest.actions.listWorkflowRuns({
+          ...context.repo,
+          workflow_id: 'pull-request-target.yml',
+          event: 'pull_request_target',
+          exclude_pull_requests: true,
+          head_sha: pull_request.head.sha,
+        })
+      ).data.workflow_runs[0] ??
+      // TODO: Remove this after 2026-02-01, at which point all pr.yml artifacts will have expired.
+      (
+        await github.rest.actions.listWorkflowRuns({
+          ...context.repo,
+          // In older PRs, we need pr.yml instead of pull-request-target.yml.
+          workflow_id: 'pr.yml',
+          event: 'pull_request_target',
+          exclude_pull_requests: true,
+          head_sha: pull_request.head.sha,
+        })
+      ).data.workflow_runs[0] ??
+      {}
+
+    // Newer PRs might not have run Eval to completion, yet.
+    // Older PRs might not have an eval.yml workflow, yet.
+    // In either case we continue without fetching an artifact on a best-effort basis.
+    log('Last eval run', run_id ?? '<n/a>')
+
+    if (conclusion === 'success') {
+      Object.assign(prLabels, {
+        // We only set this label if the latest eval run was successful, because if it was not, it
+        // *could* have requested reviewers. We will let the PR author fix CI first, before "escalating"
+        // this PR to "needs: reviewer".
+        // Since the first Eval run on a PR always sets rebuild labels, the same PR will be "recently
+        // updated" for the next scheduled run. Thus, this label will still be set within a few minutes
+        // after a PR is created, if required.
+        // Note that a "requested reviewer" disappears once they have given a review, so we check
+        // existing reviews, too.
+        '9.needs: reviewer':
+          !pull_request.draft &&
+          (pull_request.requested_reviewers ?? []).length === 0 &&
+          reviews.length === 0,
+      })
+    }
+
+    const artifact = run_id
+      ? (
+          await github.rest.actions.listWorkflowRunArtifacts({
+            ...context.repo,
+            run_id,
+            name: 'comparison',
+          })
+        ).data.artifacts[0]
+      : undefined
+
+    // Instead of checking the boolean artifact.expired, we will give us a minute to
+    // actually download the artifact in the next step and avoid that race condition.
+    // Older PRs, where the workflow run was already eval.yml, but the artifact was not
+    // called "comparison", yet, will skip the download.
+    const expired =
+      !artifact ||
+      new Date(artifact?.expires_at ?? 0) < new Date(Date.now() + 60 * 1000)
+    log('Artifact expires at', artifact?.expires_at ?? '<n/a>')
+    if (run_id && artifact && !expired) {
+      stats.artifacts++
+
+      await artifactClient.downloadArtifact(artifact.id, {
+        findBy: {
+          workflowRunId: run_id,
+          repositoryName: context.repo.repo,
+          repositoryOwner: context.repo.owner,
+          token: core.getInput('github-token'),
+        },
+        path: path.resolve(pull_number.toString()),
+        expectedHash: artifact.digest ?? undefined,
+      })
+
+      const changedPaths: ChangedPaths = JSON.parse(
+        await readFile(`${pull_number}/changed-paths.json`, 'utf-8'),
+      )
+      const evalLabels = changedPaths.labels
+
+      // Fetch all PR commits to check their messages for package patterns
+      const prCommits = await github.paginate(github.rest.pulls.listCommits, {
+        ...context.repo,
+        pull_number,
+        per_page: 100,
+      })
+
+      // label llm-assisted PRs accordingly, retaining it if manually set
+      const assistedByPattern = /Assisted-by: (?!nix-init)/i
+      if (prCommits.some((c) => assistedByPattern.test(c.commit.message))) {
+        evalLabels['llm-assisted'] = true
+      }
+
+      const commitSubjects = prCommits.map(
+        (c) => c.commit.message.split('\n')[0],
+      )
+
+      // Label new package PRs: "packagename: init at X.Y.Z"
+      // Exclude NixOS module commits like "nixos/timekpr: init at 0.5.8"
+      const newPackagePattern = /^(?<!nixos\/)\S+: init at\b/
+      const hasNewPackages = (changedPaths.attrdiff?.added?.length ?? 0) > 0
+      const commitsIndicateNewPackage = commitSubjects.some((msg) =>
+        newPackagePattern.test(msg),
+      )
+      evalLabels['8.has: package (new)'] =
+        hasNewPackages && commitsIndicateNewPackage
+
+      // Label package update PRs: "packagename: X.Y.Z -> A.B.C"
+      // Matches versions like: 1.2.3, 0-unstable-2024-01-15, 1.3rc1, alpha, unstable
+      // Exclude NixOS module commits like "nixos/ncps: types.str -> types.path"
+      const updatePackagePattern =
+        /^(?<!nixos\/)\S+: [\w.-]*\d[\w.-]* (->|→) [\w.-]*\d[\w.-]*$/
+      const commitsIndicateUpdate = commitSubjects.some((msg) =>
+        updatePackagePattern.test(msg),
+      )
+      evalLabels['8.has: package (update)'] = commitsIndicateUpdate
+
+      // TODO: Get "changed packages" information from list of changed by-name files
+      // in addition to just the Eval results, to make this work for these packages
+      // when Eval results have expired as well.
+      let packages: string[]
+      try {
+        packages = JSON.parse(
+          await readFile(`${pull_number}/packages.json`, 'utf-8'),
+        )
+      } catch (e) {
+        if (!(e instanceof Error && 'code' in e && e.code === 'ENOENT')) throw e
+        // TODO: Remove this fallback code once all old artifacts without packages.json
+        // have expired. This should be the case in ~ February 2026.
+        packages = Array.from(
+          new Set(
+            Object.values(
+              JSON.parse(
+                await readFile(`${pull_number}/maintainers.json`, 'utf-8'),
+              ) as Record<string, string[]>,
+            ).flat(1),
+          ),
+        )
+      }
+
+      Object.assign(prLabels, evalLabels, {
+        '11.by: package-maintainer':
+          Boolean(packages.length) &&
+          packages.every((pkg) =>
+            maintainers[pkg]?.includes(pull_request.user.id),
+          ),
+        '12.approved-by: package-maintainer': packages.some((pkg) =>
+          maintainers[pkg]?.some((m) => approvals.has(m)),
+        ),
+      })
+
+      if (!pull_request.draft) {
+        let owners: string[] = []
+        try {
+          // TODO: Create owner map similar to maintainer map.
+          owners =
+            (await readFile(`${pull_number}/owners.txt`, 'utf-8')).match(
+              /[^\n]+/g,
+            ) || []
+        } catch (e) {
+          // Older artifacts don't have the owners.txt, yet.
+          if (!(e instanceof Error && 'code' in e && e.code === 'ENOENT')) {
+            throw e
+          }
+        }
+
+        let team_maintainers: number[] = []
+        try {
+          team_maintainers = Object.keys(
+            JSON.parse(await readFile(`${pull_number}/teams.json`, 'utf-8')),
+          ).map((id) => parseInt(id))
+        } catch (e) {
+          // Older artifacts don't have the teams.json, yet.
+          if (!(e instanceof Error && 'code' in e && e.code === 'ENOENT')) {
+            throw e
+          }
+        }
+
+        // TODO: Use maintainer map instead of the artifact.
+        const user_maintainers = Object.keys(
+          JSON.parse(
+            await readFile(`${pull_number}/maintainers.json`, 'utf-8'),
+          ),
+        ).map((id) => parseInt(id))
+
+        prLabels['7.no default reviewers'] =
+          user_maintainers.length === 0 &&
+          team_maintainers.length === 0 &&
+          owners.length === 0
+
+        // We set this label earlier already, but the current PR state can be very different
+        // after handleReviewers has requested reviews, so update it in this case to prevent
+        // this label from flip-flopping.
+        prLabels['9.needs: reviewer'] = await handleReviewers({
+          github,
+          context,
+          core,
+          log,
+          dry,
+          pull_request,
+          reviews,
+          user_maintainers,
+          team_maintainers,
+          owners,
+          getUser,
+          getTeam,
+        })
+      }
+    }
+
+    return prLabels
+  }
+
+  // Returns true if the issue was closed. In this case, the labeling does not need to
+  // continue for this issue. Returns false if no action was taken.
+  async function handleAutoClose(item: Item) {
+    const issue_number = item.number
+
+    if (
+      item.labels.some(
+        (label) =>
+          (typeof label === 'string' ? label : label.name) ===
+          '0.kind: packaging request',
+      )
+    ) {
+      const body = [
+        'Thank you for your interest in packaging new software in Nixpkgs. Unfortunately, to mitigate the unsustainable growth of unmaintained packages, **Nixpkgs is no longer accepting package requests** via Issues.',
+        '',
+        'As a [volunteer community][community], we are always open to new contributors. If you wish to see this package in Nixpkgs, **we encourage you to [contribute] it yourself**, via a Pull Request. Anyone can [become a package maintainer][maintainers]! You can find language-specific packaging information in the [Nixpkgs Manual][nixpkgs]. Should you need any help, please reach out to the community on [Matrix] or [Discourse].',
+        '',
+        '[community]: https://nixos.org/community',
+        '[contribute]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package',
+        '[maintainers]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md',
+        '[nixpkgs]: https://nixos.org/manual/nixpkgs/unstable/',
+        '[Matrix]: https://matrix.to/#/#dev:nixos.org',
+        '[Discourse]: https://discourse.nixos.org/c/dev/14',
+      ].join('\n')
+
+      core.info(`Issue #${item.number}: auto-closed`)
+
+      if (!dry) {
+        await github.rest.issues.createComment({
+          ...context.repo,
+          issue_number,
+          body,
+        })
+
+        await github.rest.issues.update({
+          ...context.repo,
+          issue_number,
+          state: 'closed',
+          state_reason: 'not_planned',
+        })
+      }
+
+      return true
+    }
+    return false
+  }
+
+  async function handle({ item, stats }: { item: Item; stats: Stats }) {
+    try {
+      const log = (k: string, v: unknown, skip = false) => {
+        core.info(`#${item.number} - ${k}: ${v}${skip ? ' (skipped)' : ''}`)
+        return skip
+      }
+
+      log('Last updated at', item.updated_at)
+      log('URL', item.html_url)
+
+      const issue_number = item.number
+
+      const itemLabels: Record<string, boolean> = {}
+
+      const events = await github.paginate(
+        github.rest.issues.listEventsForTimeline,
+        {
+          ...context.repo,
+          issue_number,
+          per_page: 100,
+        },
+      )
+
+      const timelineEvents = events as TimelineEvent[]
+
+      const latest_event_at = new Date(
+        timelineEvents
+          .filter(({ event }) =>
+            [
+              // These events are hand-picked from:
+              //   https://docs.github.com/en/rest/using-the-rest-api/issue-event-types?apiVersion=2022-11-28
+              // Each of those causes a PR/issue to *not* be considered as stale anymore.
+              // Most of these use created_at.
+              'assigned',
+              'commented', // uses updated_at, because that could be > created_at
+              'committed', // uses committer!.date
+              ...(item.labels.some(
+                (label) =>
+                  (typeof label === 'string' ? label : label.name) ===
+                  '5.scope: tracking',
+              )
+                ? ['cross-referenced']
+                : []),
+              'head_ref_force_pushed',
+              'milestoned',
+              'pinned',
+              'ready_for_review',
+              'renamed',
+              'reopened',
+              'review_dismissed',
+              'review_requested',
+              'reviewed', // uses submitted_at
+              'unlocked',
+              'unmarked_as_duplicate',
+            ].includes(event),
+          )
+          .map(
+            ({ created_at, updated_at, committer, submitted_at }) =>
+              new Date(
+                updated_at ?? created_at ?? submitted_at ?? committer!.date,
+              ),
+          )
+          // Reverse sort by date value. The default sort() sorts by string representation, which is bad for dates.
+          .sort((a, b) => b.getTime() - a.getTime())
+          .at(0) ?? item.created_at,
+      )
+      log('latest_event_at', latest_event_at.toISOString())
+
+      const stale_at = new Date(new Date().setDate(new Date().getDate() - 180))
+      const is_stale = latest_event_at < stale_at
+
+      if (item.pull_request || context.payload.pull_request) {
+        // No need to compute merge commits for stale PRs over and over again.
+        // This increases the repo size on GitHub's side unnecessarily and wastes
+        // a lot of API requests, too. Any relevant change will result in the
+        // stale status to change and thus pick up the PR again for labeling.
+        if (!is_stale) {
+          stats.prs++
+          Object.assign(
+            itemLabels,
+            await handlePullRequest({ item, stats, events: timelineEvents }),
+          )
+        }
+      } else {
+        stats.issues++
+        if (
+          item.labels.some(
+            (label) =>
+              (typeof label === 'string' ? label : label.name) ===
+              '4.workflow: auto-close',
+          )
+        ) {
+          // If this returns true, the issue was closed. In this case we return, to not
+          // label the issue anymore. Most importantly this avoids unlabeling stale issues
+          // which are closed via auto-close.
+          if (await handleAutoClose(item)) return
+        }
+      }
+
+      // Create a map (Label -> Boolean) of all currently set labels.
+      // Each label is set to True and can be disabled later.
+      const before = Object.fromEntries(
+        (
+          await github.paginate(github.rest.issues.listLabelsOnIssue, {
+            ...context.repo,
+            issue_number,
+          })
+        ).map(({ name }) => [name, true]),
+      )
+
+      Object.assign(itemLabels, {
+        '2.status: stale': !before['1.severity: security'] && is_stale,
+      })
+
+      const after = Object.assign({}, before, itemLabels)
+
+      // No need for an API request, if all labels are the same.
+      const hasChanges = Object.keys(after).some(
+        (name) => (before[name] ?? false) !== after[name],
+      )
+      if (log('Has label changes', hasChanges, !hasChanges)) return
+
+      // Skipping labeling on a pull_request event, because we have no privileges.
+      const labels = Object.entries(after)
+        .filter(([, value]) => value)
+        .map(([name]) => name)
+      if (log('Set labels', labels, dry)) return
+
+      await github.rest.issues.setLabels({
+        ...context.repo,
+        issue_number,
+        labels,
+      })
+    } catch (cause) {
+      throw new Error(`Labeling #${item.number} failed.`, { cause })
+    }
+  }
+
+  // Controls level of parallelism. Applies to both the number of concurrent requests
+  // as well as the number of concurrent workers going through the list of PRs.
+  // We'll only boost concurrency when we're running many PRs in parallel on a schedule,
+  // but not for single PRs. This avoids things going wild, when we accidentally make
+  // too many API requests on treewides.
+  const maxConcurrent = context.payload.pull_request ? 1 : 20
+
+  await withRateLimit({ github, core, maxConcurrent }, async (stats) => {
+    if (context.payload.pull_request) {
+      await handle({ item: context.payload.pull_request as Item, stats })
+    } else {
+      // We don't use filters here because that causes GitHub to use an often-outdated index,
+      // resulting in the cursor not being updated, and therefore causing the same PRs
+      // to use up our rate limit over and over again.
+      const lastRun = (
+        await github.rest.actions.listWorkflowRuns({
+          ...context.repo,
+          workflow_id: 'bot.yml',
+        })
+      ).data.workflow_runs.find(
+        (run) => run.event === 'schedule' && run.conclusion === 'success',
+      )
+
+      core.info(
+        `Last successful run created at: ${lastRun?.created_at ?? '<n/a>'}`,
+      )
+
+      const cutoff = new Date(
+        Math.max(
+          // Go back as far as the last successful run of this workflow to make sure
+          // we are not leaving anyone behind on GHA failures.
+          // Defaults to go back 1 hour on the first run.
+          new Date(
+            lastRun?.created_at ?? Date.now() - 1 * 60 * 60 * 1000,
+          ).getTime(),
+          // Go back max. 1 day to prevent hitting all API rate limits immediately,
+          // when GH API returns a wrong workflow by accident.
+          Date.now() - 24 * 60 * 60 * 1000,
+        ),
+      )
+      core.info(`cutoff timestamp: ${cutoff.toISOString()}`)
+
+      const updatedItems = await github.paginate(
+        github.rest.search.issuesAndPullRequests,
+        {
+          q: [
+            `repo:"${context.repo.owner}/${context.repo.repo}"`,
+            'is:open',
+            `updated:>=${cutoff.toISOString()}`,
+          ].join(' AND '),
+          per_page: 100,
+          // TODO: Remove after 2025-11-04, when it becomes the default.
+          advanced_search: 'true',
+        },
+      )
+
+      let cursor: string | undefined
+
+      // No workflow run available the first time.
+      if (lastRun) {
+        // The cursor to iterate through the full list of issues and pull requests
+        // is passed between jobs as an artifact.
+        const artifact = (
+          await github.rest.actions.listWorkflowRunArtifacts({
+            ...context.repo,
+            run_id: lastRun.id,
+            name: 'pagination-cursor',
+          })
+        ).data.artifacts[0]
+
+        // If the artifact is not available, the next iteration starts at the beginning.
+        if (artifact && !artifact.expired) {
+          stats.artifacts++
+
+          const { downloadPath } = await artifactClient.downloadArtifact(
+            artifact.id,
+            {
+              findBy: {
+                workflowRunId: lastRun.id,
+                repositoryName: context.repo.repo,
+                repositoryOwner: context.repo.owner,
+                token: core.getInput('github-token'),
+              },
+              expectedHash: artifact.digest ?? undefined,
+            },
+          )
+
+          if (!downloadPath)
+            throw new Error('Artifact download returned no path.')
+          cursor = await readFile(path.resolve(downloadPath, 'cursor'), 'utf-8')
+        }
+      }
+
+      // From GitHub's API docs:
+      //   GitHub's REST API considers every pull request an issue, but not every issue is a pull request.
+      //   For this reason, "Issues" endpoints may return both issues and pull requests in the response.
+      //   You can identify pull requests by the pull_request key.
+      const allItems = await github.rest.issues.listForRepo({
+        ...context.repo,
+        state: 'open',
+        sort: 'created',
+        direction: 'asc',
+        per_page: 100,
+        after: cursor,
+      })
+
+      // Regex taken and comment adjusted from:
+      // https://github.com/octokit/plugin-paginate-rest.js/blob/8e5da25f975d2f31dda6b8b588d71f2c768a8df2/src/iterator.ts#L36-L41
+      // `allItems.headers.link` format:
+      //   <https://api.github.com/repositories/4542716/issues?page=3&per_page=100&after=Y3Vyc29yOnYyOpLPAAABl8qNnYDOvnSJxA%3D%3D>; rel="next",
+      //   <https://api.github.com/repositories/4542716/issues?page=1&per_page=100&before=Y3Vyc29yOnYyOpLPAAABl8xFV9DOvoouJg%3D%3D>; rel="prev"
+      // Sets `next` to undefined if "next" URL is not present or `link` header is not set.
+      const next = ((allItems.headers.link ?? '').match(
+        /<([^<>]+)>;\s*rel="next"/,
+      ) ?? [])[1]
+      if (next) {
+        cursor = new URL(next).searchParams.get('after') ?? undefined
+        if (!cursor) throw new Error('Pagination link contains no cursor.')
+        const uploadPath = path.resolve('cursor')
+        await writeFile(uploadPath, cursor, 'utf-8')
+        if (dry) {
+          core.info(`pagination-cursor: ${cursor} (upload skipped)`)
+        } else {
+          // No stats.artifacts++, because this does not allow passing a custom token.
+          // Thus, the upload will not happen with the app token, but the default github.token.
+          core.info(`pagination-cursor: ${cursor}`)
+          await artifactClient.uploadArtifact(
+            'pagination-cursor',
+            [uploadPath],
+            path.resolve('.'),
+            {
+              retentionDays: 1,
+            },
+          )
+        }
+      } else {
+        core.info('pagination-cursor: <n/a>')
+      }
+
+      // Some items might be in both search results, so filtering out duplicates as well.
+      const items: Item[] = [...updatedItems, ...allItems.data].filter(
+        (thisItem, idx, arr) =>
+          idx ===
+          arr.findIndex((firstItem) => firstItem.number === thisItem.number),
+      )
+
+      // Instead of handling all items in parallel we set up some workers to handle the queue
+      // with more controlled parallelism. This avoids problems with `pull_request` fetched at
+      // the beginning getting out of date towards the end, because it took the whole job 20
+      // minutes or more to go through 100's of PRs.
+      await Promise.all(
+        Array.from({ length: maxConcurrent }, async () => {
+          while (true) {
+            const item = items.pop()
+            if (!item) break
+            try {
+              await handle({ item, stats })
+            } catch (e) {
+              core.setFailed(
+                e instanceof Error
+                  ? `${e.message}\n${e.cause instanceof Error ? e.cause.stack : e.cause}`
+                  : String(e),
+              )
+            }
+          }
+        }),
+      )
+    }
+  })
+}
diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
deleted file mode 100644
index 98c192ae8c02..000000000000
--- a/ci/github-script/merge.js
+++ /dev/null
@@ -1,411 +0,0 @@
-// @ts-nocheck
-import { classify } from './supportedBranches.ts'
-
-function runChecklist({
-  committers,
-  files,
-  pull_request,
-  log,
-  maintainers,
-  reviews,
-  user,
-  userIsMaintainer,
-}) {
-  const allByName = files.every(
-    ({ filename }) =>
-      filename.startsWith('pkgs/by-name/') && filename.split('/').length > 4,
-  )
-
-  const packages = files
-    .filter(({ filename }) => filename.startsWith('pkgs/by-name/'))
-    .map(({ filename }) => filename.split('/')[3])
-    .filter(Boolean)
-
-  const eligible = !packages.length
-    ? new Set()
-    : packages
-        .map((pkg) => new Set(maintainers[pkg]))
-        .reduce((acc, cur) => acc?.intersection(cur) ?? cur)
-
-  const approvals = new Set(
-    reviews
-      .filter(
-        ({ state, commit }) =>
-          state === 'APPROVED' &&
-          // Only approvals for the current head SHA count, otherwise authors could push
-          // bad code between the approval and the merge.
-          commit?.oid === pull_request.head.sha,
-      )
-      .map(({ user }) => user.id),
-  )
-
-  // A "changes requested" review from a committer blocks both the merge queue and
-  // auto-merge, even if it was made on an older commit (unlike approvals, GitHub does
-  // not auto-dismiss changes-requested reviews on push). For each committer, take their
-  // latest actionable review; if it's CHANGES_REQUESTED, they're blocking the PR.
-  // Dismissed reviews surface as DISMISSED and comment-only follow-ups as COMMENTED, so
-  // both are skipped naturally — the prior actionable review still stands until the
-  // committer explicitly approves or requests changes again.
-  const committerReviewState = new Map()
-  for (const { user, state } of reviews) {
-    if (
-      committers.has(user.id) &&
-      ['APPROVED', 'CHANGES_REQUESTED'].includes(state)
-    ) {
-      committerReviewState.set(user.id, state)
-    }
-  }
-  const noBlockingReviews = !Array.from(committerReviewState.values()).includes(
-    'CHANGES_REQUESTED',
-  )
-
-  const checklist = {
-    'PR targets a [development branch](https://github.com/NixOS/nixpkgs/blob/-/ci/README.md#branch-classification).':
-      classify(pull_request.base.ref).type.includes('development'),
-    'PR touches only files of packages in `pkgs/by-name/`.': allByName,
-    'PR is at least one of:': {
-      'Approved by a [committer](https://github.com/orgs/NixOS/teams/nixpkgs-committers).':
-        committers.intersection(approvals).size > 0,
-      'Backported via label.':
-        pull_request.user.login === 'nixpkgs-ci[bot]' &&
-        pull_request.head.ref.startsWith('backport-'),
-      'Opened by a [committer](https://github.com/orgs/NixOS/teams/nixpkgs-committers).':
-        committers.has(pull_request.user.id),
-      'Opened by [@r-ryantm](https://nixos.github.io/nixpkgs-update/r-ryantm/).':
-        pull_request.user.login === 'r-ryantm',
-    },
-    'PR is not a draft': !pull_request.draft,
-    // CI state is intentionally *not* a checklist item: auto-merge exists precisely to
-    // cover unfinished CI, and an already-failed CI is reported via the merge message
-    // (see merge() below) rather than a blanket refusal.
-    'PR is not blocked by a "changes requested" review from a [committer](https://github.com/orgs/NixOS/teams/nixpkgs-committers).':
-      noBlockingReviews,
-  }
-
-  if (user) {
-    checklist[
-      `${user.login} is a member of [@NixOS/nixpkgs-maintainers](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers) (_see [requesting a new invitation](https://github.com/NixOS/rfc39-record/blob/main/README.md#requesting-a-new-invitation)_).`
-    ] = userIsMaintainer
-    if (allByName) {
-      // We can only determine the below, if all packages are in by-name, since
-      // we can't reliably relate changed files to packages outside by-name.
-      checklist[
-        `${user.login} is a maintainer of all touched packages on the ${pull_request.base.ref} branch.`
-      ] = eligible.has(user.id)
-    }
-  } else {
-    // This is only used when no user is passed, i.e. for labeling.
-    checklist['PR has maintainers eligible to merge.'] = eligible.size > 0
-  }
-
-  const result = Object.values(checklist).every((v) =>
-    typeof v === 'boolean' ? v : Object.values(v).some(Boolean),
-  )
-
-  log('checklist', JSON.stringify(checklist))
-  log('eligible', JSON.stringify(Array.from(eligible)))
-  log('result', result)
-
-  return {
-    checklist,
-    eligible,
-    result,
-  }
-}
-
-// The merge command must be on a separate line and not within codeblocks or html comments.
-// Codeblocks can have any number of ` larger than 3 to open/close. We only look at code
-// blocks that are not indented, because the later regex wouldn't match those anyway.
-function hasMergeCommand(body) {
-  return (body ?? '')
-    .replace(/<!--.*?-->/gms, '')
-    .replace(/(^`{3,})[^`].*?\1/gms, '')
-    .match(/^@NixOS\/nixpkgs-merge-bot merge\s*$/im)
-}
-
-export async function handleMergeComment({ github, body, node_id, reaction }) {
-  if (!hasMergeCommand(body)) return
-
-  await github.graphql(
-    `mutation($node_id: ID!, $reaction: ReactionContent!) {
-      addReaction(input: {
-        content: $reaction,
-        subjectId: $node_id
-      })
-      { clientMutationId }
-    }`,
-    { node_id, reaction },
-  )
-}
-
-export async function handleMerge({
-  github,
-  context,
-  core,
-  log,
-  dry,
-  pull_request,
-  events,
-  reviews,
-  maintainers,
-  getTeamMembers,
-  getUser,
-}) {
-  const pull_number = pull_request.number
-
-  const committers = new Set(
-    (await getTeamMembers('nixpkgs-committers')).map(({ id }) => id),
-  )
-
-  const files = (
-    await github.rest.pulls.listFiles({
-      ...context.repo,
-      pull_number,
-      per_page: 100,
-    })
-  ).data
-
-  // Early exit to prevent treewides from using up a lot of API requests (and time!) to list
-  // all the files in the pull request. For now, the merge-bot will not work when 100 or more
-  // files are touched in a PR - which should be more than fine.
-  // TODO: Find a more efficient way of downloading all the *names* of the touched files,
-  // including an early exit when the first non-by-name file is found.
-  if (files.length >= 100) return false
-
-  const noPrFailuresState = (
-    await github.rest.repos.listCommitStatusesForRef({
-      ...context.repo,
-      ref: pull_request.head.sha,
-      per_page: 100,
-    })
-  ).data.find(({ context }) => context === 'no PR failures')?.state
-
-  // Only look through comments *after* the latest (force) push.
-  const lastPush = events.findLastIndex(
-    ({ event, sha, commit_id }) =>
-      ['committed', 'head_ref_force_pushed'].includes(event) &&
-      (sha ?? commit_id) === pull_request.head.sha,
-  )
-
-  const comments = events.slice(lastPush + 1).filter(
-    ({ event, body, user, node_id }) =>
-      ['commented', 'reviewed'].includes(event) &&
-      hasMergeCommand(body) &&
-      // Ignore comments where the user has been deleted already.
-      user &&
-      // Ignore comments which had already been responded to by the bot.
-      (dry ||
-        !events.some(
-          ({ event, body }) =>
-            ['commented'].includes(event) &&
-            // We're only testing this hidden reference, but not the author of the comment.
-            // We'll just assume that nobody creates comments with this marker on purpose.
-            // Additionally checking the author is quite annoying for local debugging.
-            body.match(new RegExp(`^<!-- comment: ${node_id} -->$`, 'm')),
-        )),
-  )
-
-  // Returns `{ reaction, messages }`: the reaction to leave on the merge comment and the
-  // lines to append to the bot's reply. Throws only on an unexpected API error.
-  async function merge() {
-    if (dry) {
-      core.info(`Merging #${pull_number}... (dry)`)
-      return { reaction: 'ROCKET', messages: ['Merge completed (dry)'] }
-    }
-
-    // Using GraphQL mutations instead of the REST /merge endpoint, because the latter
-    // doesn't work with Merge Queues. We now have merge queues enabled on all development
-    // branches, so we don't need a fallback for regular merges.
-    try {
-      const resp = await github.graphql(
-        `mutation($node_id: ID!, $sha: GitObjectID) {
-          enqueuePullRequest(input: {
-            expectedHeadOid: $sha,
-            pullRequestId: $node_id
-          })
-          {
-            clientMutationId,
-            mergeQueueEntry { mergeQueue { url } }
-          }
-        }`,
-        { node_id: pull_request.node_id, sha: pull_request.head.sha },
-      )
-      log('merge', 'Queued for merge')
-      return {
-        reaction: 'ROCKET',
-        messages: [
-          `:heavy_check_mark: [Queued](${resp.enqueuePullRequest.mergeQueueEntry.mergeQueue.url}) for merge (#306934)`,
-        ],
-      }
-    } catch (e) {
-      log('Enqueuing failed', e.response.errors[0].message)
-    }
-
-    // Enqueuing fails when the required status checks are not satisfied, yet. If CI has
-    // already failed, enabling auto-merge would be pointless: it would never fire, and
-    // fixing CI requires a new push, which invalidates this merge command anyway (we only
-    // act on comments after the latest push). So we don't enable auto-merge and instead
-    // ask for a fresh command once CI is green again.
-    if (['error', 'failure'].includes(noPrFailuresState)) {
-      log('merge', 'CI has failed, not enabling auto-merge')
-      return {
-        reaction: 'THUMBS_DOWN',
-        messages: [
-          ':x: Pull Request could not be merged: CI has failed (#305350).',
-          '',
-          '> [!TIP]',
-          '> PRs cannot be merged while CI is failing.',
-          '> Once CI is passing, comment `@NixOS/nixpkgs-merge-bot merge` again.',
-        ],
-      }
-    }
-
-    // CI has not finished yet, so we enable auto-merge. We could also only use auto-merge,
-    // but this often gets stuck for no apparent reason.
-    try {
-      await github.graphql(
-        `mutation($node_id: ID!, $sha: GitObjectID) {
-          enablePullRequestAutoMerge(input: {
-            expectedHeadOid: $sha,
-            pullRequestId: $node_id
-          })
-          { clientMutationId }
-        }`,
-        { node_id: pull_request.node_id, sha: pull_request.head.sha },
-      )
-      log('merge', 'Auto-merge enabled')
-      return {
-        reaction: 'ROCKET',
-        messages: [
-          `:heavy_check_mark: Enabled Auto Merge (#306934)`,
-          '',
-          '> [!TIP]',
-          '> [Auto Merge](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/automatically-merging-a-pull-request) will queue this PR once required CI checks succeed.',
-          '> If CI fails instead, fixing it needs a new push, which disables Auto Merge and invalidates this command — comment `@NixOS/nixpkgs-merge-bot merge` again once CI is green.',
-          '> If GitHub gets stuck even though CI passed (it sometimes does), leaving another approval should kick off the merge.',
-        ],
-      }
-    } catch (e) {
-      log('Auto Merge failed', e.response.errors[0].message)
-      throw new Error(e.response.errors[0].message)
-    }
-  }
-
-  for (const comment of comments) {
-    log('comment', comment.node_id)
-
-    async function react(reaction) {
-      if (dry) {
-        core.info(`Reaction ${reaction} on ${comment.node_id} (dry)`)
-        return
-      }
-
-      await handleMergeComment({
-        github,
-        body: comment.body,
-        node_id: comment.node_id,
-        reaction,
-      })
-    }
-
-    async function isMaintainer(username) {
-      try {
-        return (
-          (
-            await github.rest.teams.getMembershipForUserInOrg({
-              org: context.repo.owner,
-              team_slug: 'nixpkgs-maintainers',
-              username,
-            })
-          ).data.state === 'active'
-        )
-      } catch (e) {
-        if (e.status === 404) return false
-        else throw e
-      }
-    }
-
-    const { result, eligible, checklist } = runChecklist({
-      committers,
-      files,
-      pull_request,
-      log,
-      maintainers,
-      reviews,
-      user: comment.user,
-      userIsMaintainer: await isMaintainer(comment.user.login),
-    })
-
-    const body = [
-      `<!-- comment: ${comment.node_id} -->`,
-      `@${comment.user.login} wants to merge this PR.`,
-      '',
-      'Requirements to merge this PR with `@NixOS/nixpkgs-merge-bot merge`:',
-      ...Object.entries(checklist).flatMap(([msg, res]) =>
-        typeof res === 'boolean'
-          ? `- :${res ? 'white_check_mark' : 'x'}: ${msg}`
-          : [
-              `- :${Object.values(res).some(Boolean) ? 'white_check_mark' : 'x'}: ${msg}`,
-              ...Object.entries(res).map(
-                ([msg, res]) =>
-                  `  - ${res ? ':white_check_mark:' : ':white_large_square:'} ${msg}`,
-              ),
-            ],
-      ),
-      '',
-    ]
-
-    if (eligible.size > 0 && !eligible.has(comment.user.id)) {
-      const users = await Promise.all(
-        Array.from(eligible, async (id) => (await getUser(id)).login),
-      )
-      body.push(
-        '> [!TIP]',
-        '> Maintainers eligible to merge are:',
-        ...users.map((login) => `> - ${login}`),
-        '',
-      )
-    }
-
-    if (result) {
-      try {
-        const { reaction, messages } = await merge()
-        await react(reaction)
-        body.push(...messages)
-      } catch (e) {
-        await react('THUMBS_DOWN')
-        // Remove the HTML comment with node_id reference to allow retrying this merge on the next run.
-        body.shift()
-        body.push(`:x: Merge failed with: ${e} (#371492)`)
-      }
-    } else {
-      await react('THUMBS_DOWN')
-      body.push(':x: Pull Request could not be merged (#305350)')
-    }
-
-    if (dry) {
-      core.info(body.join('\n'))
-    } else {
-      await github.rest.issues.createComment({
-        ...context.repo,
-        issue_number: pull_number,
-        body: body.join('\n'),
-      })
-    }
-
-    if (result) break
-  }
-
-  const { result } = runChecklist({
-    committers,
-    files,
-    pull_request,
-    log,
-    maintainers,
-    reviews,
-  })
-
-  // Returns a boolean, which indicates whether the PR is merge-bot eligible in principle.
-  // This is used to set the respective label in bot.js.
-  return result
-}
diff --git a/ci/github-script/merge.ts b/ci/github-script/merge.ts
new file mode 100644
index 000000000000..3abb9363ce2f
--- /dev/null
+++ b/ci/github-script/merge.ts
@@ -0,0 +1,472 @@
+import { classify } from './supportedBranches.ts'
+
+type GitHub = InstanceType<typeof import('@actions/github/lib/utils').GitHub>
+type Context = typeof import('@actions/github').context
+type Core = typeof import('@actions/core')
+export type PullRequest = Awaited<
+  ReturnType<GitHub['rest']['pulls']['get']>
+>['data']
+export type User = Pick<NonNullable<PullRequest['user']>, 'id' | 'login'>
+export interface Review {
+  state: string
+  commit: { oid: string } | null
+  user: User
+  onBehalfOf: { nodes: { slug: string }[] }
+}
+export interface TimelineEvent {
+  event: string
+  sha?: string
+  commit_id?: string | null
+  body?: string
+  user?: User | null
+  node_id?: string
+  created_at?: string
+  updated_at?: string
+  submitted_at?: string
+  committer?: { date: string }
+}
+export type Maintainers = Record<string, number[]>
+export interface MergeProps {
+  github: GitHub
+  context: Context
+  core: Core
+  log: (key: string, value: unknown) => void
+  dry: boolean
+  pull_request: PullRequest
+  events: TimelineEvent[]
+  reviews: Review[]
+  maintainers: Maintainers
+  getTeamMembers: (slug: string) => Promise<User[]> | User[]
+  getUser: (id: number) => Promise<User | null>
+}
+
+function runChecklist({
+  committers,
+  files,
+  pull_request,
+  log,
+  maintainers,
+  reviews,
+  user,
+  userIsMaintainer,
+}: Pick<MergeProps, 'pull_request' | 'log' | 'maintainers' | 'reviews'> & {
+  committers: Set<number>
+  files: Awaited<ReturnType<GitHub['rest']['pulls']['listFiles']>>['data']
+  user?: User
+  userIsMaintainer?: boolean
+}) {
+  const allByName = files.every(
+    ({ filename }) =>
+      filename.startsWith('pkgs/by-name/') && filename.split('/').length > 4,
+  )
+
+  const packages = files
+    .filter(({ filename }) => filename.startsWith('pkgs/by-name/'))
+    .map(({ filename }) => filename.split('/')[3])
+    .filter(Boolean)
+
+  const eligible = !packages.length
+    ? new Set<number>()
+    : packages
+        .map((pkg) => new Set(maintainers[pkg]))
+        .reduce((acc, cur) => acc?.intersection(cur) ?? cur)
+
+  const approvals = new Set(
+    reviews
+      .filter(
+        ({ state, commit }) =>
+          state === 'APPROVED' &&
+          // Only approvals for the current head SHA count, otherwise authors could push
+          // bad code between the approval and the merge.
+          commit?.oid === pull_request.head.sha,
+      )
+      .map(({ user }) => user.id),
+  )
+
+  // A "changes requested" review from a committer blocks both the merge queue and
+  // auto-merge, even if it was made on an older commit (unlike approvals, GitHub does
+  // not auto-dismiss changes-requested reviews on push). For each committer, take their
+  // latest actionable review; if it's CHANGES_REQUESTED, they're blocking the PR.
+  // Dismissed reviews surface as DISMISSED and comment-only follow-ups as COMMENTED, so
+  // both are skipped naturally — the prior actionable review still stands until the
+  // committer explicitly approves or requests changes again.
+  const committerReviewState = new Map<number, string>()
+  for (const { user, state } of reviews) {
+    if (
+      committers.has(user.id) &&
+      ['APPROVED', 'CHANGES_REQUESTED'].includes(state)
+    ) {
+      committerReviewState.set(user.id, state)
+    }
+  }
+  const noBlockingReviews = !Array.from(committerReviewState.values()).includes(
+    'CHANGES_REQUESTED',
+  )
+
+  const checklist: Record<string, boolean | Record<string, boolean>> = {
+    'PR targets a [development branch](https://github.com/NixOS/nixpkgs/blob/-/ci/README.md#branch-classification).':
+      classify(pull_request.base.ref).type.includes('development'),
+    'PR touches only files of packages in `pkgs/by-name/`.': allByName,
+    'PR is at least one of:': {
+      'Approved by a [committer](https://github.com/orgs/NixOS/teams/nixpkgs-committers).':
+        committers.intersection(approvals).size > 0,
+      'Backported via label.':
+        pull_request.user.login === 'nixpkgs-ci[bot]' &&
+        pull_request.head.ref.startsWith('backport-'),
+      'Opened by a [committer](https://github.com/orgs/NixOS/teams/nixpkgs-committers).':
+        committers.has(pull_request.user.id),
+      'Opened by [@r-ryantm](https://nixos.github.io/nixpkgs-update/r-ryantm/).':
+        pull_request.user.login === 'r-ryantm',
+    },
+    'PR is not a draft': !pull_request.draft,
+    // CI state is intentionally *not* a checklist item: auto-merge exists precisely to
+    // cover unfinished CI, and an already-failed CI is reported via the merge message
+    // (see merge() below) rather than a blanket refusal.
+    'PR is not blocked by a "changes requested" review from a [committer](https://github.com/orgs/NixOS/teams/nixpkgs-committers).':
+      noBlockingReviews,
+  }
+
+  if (user) {
+    checklist[
+      `${user.login} is a member of [@NixOS/nixpkgs-maintainers](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers) (_see [requesting a new invitation](https://github.com/NixOS/rfc39-record/blob/main/README.md#requesting-a-new-invitation)_).`
+    ] = !!userIsMaintainer
+    if (allByName) {
+      // We can only determine the below, if all packages are in by-name, since
+      // we can't reliably relate changed files to packages outside by-name.
+      checklist[
+        `${user.login} is a maintainer of all touched packages on the ${pull_request.base.ref} branch.`
+      ] = eligible.has(user.id)
+    }
+  } else {
+    // This is only used when no user is passed, i.e. for labeling.
+    checklist['PR has maintainers eligible to merge.'] = eligible.size > 0
+  }
+
+  const result = Object.values(checklist).every((v) =>
+    typeof v === 'boolean' ? v : Object.values(v).some(Boolean),
+  )
+
+  log('checklist', JSON.stringify(checklist))
+  log('eligible', JSON.stringify(Array.from(eligible)))
+  log('result', result)
+
+  return {
+    checklist,
+    eligible,
+    result,
+  }
+}
+
+// The merge command must be on a separate line and not within codeblocks or html comments.
+// Codeblocks can have any number of ` larger than 3 to open/close. We only look at code
+// blocks that are not indented, because the later regex wouldn't match those anyway.
+function hasMergeCommand(body: string | null | undefined) {
+  return (body ?? '')
+    .replace(/<!--.*?-->/gms, '')
+    .replace(/(^`{3,})[^`].*?\1/gms, '')
+    .match(/^@NixOS\/nixpkgs-merge-bot merge\s*$/im)
+}
+
+export async function handleMergeComment({
+  github,
+  body,
+  node_id,
+  reaction,
+}: {
+  github: GitHub
+  body: string | null | undefined
+  node_id: string
+  reaction: string
+}) {
+  if (!hasMergeCommand(body)) return
+
+  await github.graphql(
+    `mutation($node_id: ID!, $reaction: ReactionContent!) {
+      addReaction(input: {
+        content: $reaction,
+        subjectId: $node_id
+      })
+      { clientMutationId }
+    }`,
+    { node_id, reaction },
+  )
+}
+
+export async function handleMerge({
+  github,
+  context,
+  core,
+  log,
+  dry,
+  pull_request,
+  events,
+  reviews,
+  maintainers,
+  getTeamMembers,
+  getUser,
+}: MergeProps) {
+  const pull_number = pull_request.number
+
+  const committers = new Set(
+    (await getTeamMembers('nixpkgs-committers')).map(({ id }) => id),
+  )
+
+  const files = (
+    await github.rest.pulls.listFiles({
+      ...context.repo,
+      pull_number,
+      per_page: 100,
+    })
+  ).data
+
+  // Early exit to prevent treewides from using up a lot of API requests (and time!) to list
+  // all the files in the pull request. For now, the merge-bot will not work when 100 or more
+  // files are touched in a PR - which should be more than fine.
+  // TODO: Find a more efficient way of downloading all the *names* of the touched files,
+  // including an early exit when the first non-by-name file is found.
+  if (files.length >= 100) return false
+
+  const noPrFailuresState = (
+    await github.rest.repos.listCommitStatusesForRef({
+      ...context.repo,
+      ref: pull_request.head.sha,
+      per_page: 100,
+    })
+  ).data.find(({ context }) => context === 'no PR failures')?.state
+
+  // Only look through comments *after* the latest (force) push.
+  const lastPush = events.findLastIndex(
+    ({ event, sha, commit_id }) =>
+      ['committed', 'head_ref_force_pushed'].includes(event) &&
+      (sha ?? commit_id) === pull_request.head.sha,
+  )
+
+  const comments = events.slice(lastPush + 1).filter(
+    ({ event, body, user, node_id }) =>
+      ['commented', 'reviewed'].includes(event) &&
+      hasMergeCommand(body) &&
+      // Ignore comments where the user has been deleted already.
+      user &&
+      // Ignore comments which had already been responded to by the bot.
+      (dry ||
+        !events.some(
+          ({ event, body }) =>
+            ['commented'].includes(event) &&
+            // We're only testing this hidden reference, but not the author of the comment.
+            // We'll just assume that nobody creates comments with this marker on purpose.
+            // Additionally checking the author is quite annoying for local debugging.
+            body?.match(new RegExp(`^<!-- comment: ${node_id} -->$`, 'm')),
+        )),
+  )
+
+  // Returns `{ reaction, messages }`: the reaction to leave on the merge comment and the
+  // lines to append to the bot's reply. Throws only on an unexpected API error.
+  async function merge() {
+    if (dry) {
+      core.info(`Merging #${pull_number}... (dry)`)
+      return { reaction: 'ROCKET', messages: ['Merge completed (dry)'] }
+    }
+
+    // Using GraphQL mutations instead of the REST /merge endpoint, because the latter
+    // doesn't work with Merge Queues. We now have merge queues enabled on all development
+    // branches, so we don't need a fallback for regular merges.
+    try {
+      const resp = await github.graphql<{
+        enqueuePullRequest: { mergeQueueEntry: { mergeQueue: { url: string } } }
+      }>(
+        `mutation($node_id: ID!, $sha: GitObjectID) {
+          enqueuePullRequest(input: {
+            expectedHeadOid: $sha,
+            pullRequestId: $node_id
+          })
+          {
+            clientMutationId,
+            mergeQueueEntry { mergeQueue { url } }
+          }
+        }`,
+        { node_id: pull_request.node_id, sha: pull_request.head.sha },
+      )
+      log('merge', 'Queued for merge')
+      return {
+        reaction: 'ROCKET',
+        messages: [
+          `:heavy_check_mark: [Queued](${resp.enqueuePullRequest.mergeQueueEntry.mergeQueue.url}) for merge (#306934)`,
+        ],
+      }
+    } catch (e: any) {
+      log('Enqueuing failed', e.response.errors[0].message)
+    }
+
+    // Enqueuing fails when the required status checks are not satisfied, yet. If CI has
+    // already failed, enabling auto-merge would be pointless: it would never fire, and
+    // fixing CI requires a new push, which invalidates this merge command anyway (we only
+    // act on comments after the latest push). So we don't enable auto-merge and instead
+    // ask for a fresh command once CI is green again.
+    if (['error', 'failure'].includes(noPrFailuresState ?? '')) {
+      log('merge', 'CI has failed, not enabling auto-merge')
+      return {
+        reaction: 'THUMBS_DOWN',
+        messages: [
+          ':x: Pull Request could not be merged: CI has failed (#305350).',
+          '',
+          '> [!TIP]',
+          '> PRs cannot be merged while CI is failing.',
+          '> Once CI is passing, comment `@NixOS/nixpkgs-merge-bot merge` again.',
+        ],
+      }
+    }
+
+    // CI has not finished yet, so we enable auto-merge. We could also only use auto-merge,
+    // but this often gets stuck for no apparent reason.
+    try {
+      await github.graphql(
+        `mutation($node_id: ID!, $sha: GitObjectID) {
+          enablePullRequestAutoMerge(input: {
+            expectedHeadOid: $sha,
+            pullRequestId: $node_id
+          })
+          { clientMutationId }
+        }`,
+        { node_id: pull_request.node_id, sha: pull_request.head.sha },
+      )
+      log('merge', 'Auto-merge enabled')
+      return {
+        reaction: 'ROCKET',
+        messages: [
+          `:heavy_check_mark: Enabled Auto Merge (#306934)`,
+          '',
+          '> [!TIP]',
+          '> [Auto Merge](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/automatically-merging-a-pull-request) will queue this PR once required CI checks succeed.',
+          '> If CI fails instead, fixing it needs a new push, which disables Auto Merge and invalidates this command — comment `@NixOS/nixpkgs-merge-bot merge` again once CI is green.',
+          '> If GitHub gets stuck even though CI passed (it sometimes does), leaving another approval should kick off the merge.',
+        ],
+      }
+    } catch (e: any) {
+      log('Auto Merge failed', e.response.errors[0].message)
+      throw new Error(e.response.errors[0].message)
+    }
+  }
+
+  for (const comment of comments) {
+    if (!comment.user || !comment.node_id) continue
+    const node_id = comment.node_id
+    log('comment', node_id)
+
+    async function react(reaction: string) {
+      if (dry) {
+        core.info(`Reaction ${reaction} on ${comment.node_id} (dry)`)
+        return
+      }
+
+      await handleMergeComment({
+        github,
+        body: comment.body,
+        node_id,
+        reaction,
+      })
+    }
+
+    async function isMaintainer(username: string) {
+      try {
+        return (
+          (
+            await github.rest.teams.getMembershipForUserInOrg({
+              org: context.repo.owner,
+              team_slug: 'nixpkgs-maintainers',
+              username,
+            })
+          ).data.state === 'active'
+        )
+      } catch (e) {
+        if (e instanceof Error && 'status' in e && e.status === 404) {
+          return false
+        } else {
+          throw e
+        }
+      }
+    }
+
+    const { result, eligible, checklist } = runChecklist({
+      committers,
+      files,
+      pull_request,
+      log,
+      maintainers,
+      reviews,
+      user: comment.user,
+      userIsMaintainer: await isMaintainer(comment.user.login),
+    })
+
+    const body = [
+      `<!-- comment: ${comment.node_id} -->`,
+      `@${comment.user.login} wants to merge this PR.`,
+      '',
+      'Requirements to merge this PR with `@NixOS/nixpkgs-merge-bot merge`:',
+      ...Object.entries(checklist).flatMap(([msg, res]) =>
+        typeof res === 'boolean'
+          ? `- :${res ? 'white_check_mark' : 'x'}: ${msg}`
+          : [
+              `- :${Object.values(res).some(Boolean) ? 'white_check_mark' : 'x'}: ${msg}`,
+              ...Object.entries(res).map(
+                ([msg, res]) =>
+                  `  - ${res ? ':white_check_mark:' : ':white_large_square:'} ${msg}`,
+              ),
+            ],
+      ),
+      '',
+    ]
+
+    if (eligible.size > 0 && !eligible.has(comment.user.id)) {
+      const users = await Promise.all(
+        Array.from(eligible, async (id) => (await getUser(id))?.login),
+      )
+      body.push(
+        '> [!TIP]',
+        '> Maintainers eligible to merge are:',
+        ...users.map((login) => `> - ${login}`),
+        '',
+      )
+    }
+
+    if (result) {
+      try {
+        const { reaction, messages } = await merge()
+        await react(reaction)
+        body.push(...messages)
+      } catch (e) {
+        await react('THUMBS_DOWN')
+        // Remove the HTML comment with node_id reference to allow retrying this merge on the next run.
+        body.shift()
+        body.push(`:x: Merge failed with: ${e} (#371492)`)
+      }
+    } else {
+      await react('THUMBS_DOWN')
+      body.push(':x: Pull Request could not be merged (#305350)')
+    }
+
+    if (dry) {
+      core.info(body.join('\n'))
+    } else {
+      await github.rest.issues.createComment({
+        ...context.repo,
+        issue_number: pull_number,
+        body: body.join('\n'),
+      })
+    }
+
+    if (result) break
+  }
+
+  const { result } = runChecklist({
+    committers,
+    files,
+    pull_request,
+    log,
+    maintainers,
+    reviews,
+  })
+
+  // Returns a boolean, which indicates whether the PR is merge-bot eligible in principle.
+  // This is used to set the respective label in bot.ts.
+  return result
+}
diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
deleted file mode 100644
index 31ae58c70d40..000000000000
--- a/ci/github-script/reviewers.js
+++ /dev/null
@@ -1,185 +0,0 @@
-// @ts-nocheck
-export async function handleReviewers({
-  github,
-  context,
-  core,
-  log,
-  dry,
-  pull_request,
-  reviews,
-  user_maintainers,
-  team_maintainers,
-  owners,
-  getUser,
-  getTeam,
-}) {
-  const pull_number = pull_request.number
-
-  // Users that the PR has already reached, e.g. they've left a review or have been requested for one
-  const users_reached = new Set([
-    ...pull_request.requested_reviewers.map(({ login }) => login.toLowerCase()),
-    ...reviews.map(({ user }) => user.login.toLowerCase()),
-  ])
-  log('reviewers - users_reached', Array.from(users_reached).join(', '))
-
-  // Same for teams
-  const teams_reached = new Set([
-    ...pull_request.requested_teams.map(({ slug }) => slug.toLowerCase()),
-    ...reviews.flatMap(({ onBehalfOf }) =>
-      onBehalfOf.nodes.map(({ slug }) => slug.toLowerCase()),
-    ),
-  ])
-  log('reviewers - teams_reached', Array.from(teams_reached).join(', '))
-
-  // Early sanity check, before we start making any API requests. The list of maintainers
-  // does not have duplicates so the only user to filter out from this list would be the
-  // PR author. Therefore, we check for a limit of 15+1, where 15 is the limit we check
-  // further down again.
-  // This is to protect against huge treewides consuming all our API requests for no
-  // reason.
-  if (user_maintainers.length + team_maintainers.length > 16) {
-    core.warning('Too many potential reviewers, skipping review requests.')
-    // Return a boolean on whether the "needs: reviewers" label should be set.
-    return users_reached.size === 0 && teams_reached.size === 0
-  }
-
-  // Users that should be reached
-  var users_to_reach = new Set([
-    ...(
-      await Promise.all(
-        user_maintainers.map(async (id) => {
-          const user = await getUser(id)
-          // User may have deleted their account
-          return user?.login?.toLowerCase()
-        }),
-      )
-    ).filter(Boolean),
-    ...owners
-      .filter((handle) => handle && !handle.includes('/'))
-      .map((handle) => handle.toLowerCase()),
-  ])
-    // We can't request a review from the author.
-    .difference(new Set([pull_request.user?.login.toLowerCase()]))
-
-  // Filter users to repository collaborators. If they're not, they can't be requested
-  // for review. In that case, they probably missed their invite to the maintainers team.
-  users_to_reach = new Set(
-    (
-      await Promise.all(
-        Array.from(users_to_reach, async (username) => {
-          // TODO: Restructure this file to only do the collaborator check for those users
-          // who were not already part of a team. Being a member of a team makes them
-          // collaborators by definition.
-          try {
-            await github.rest.repos.checkCollaborator({
-              ...context.repo,
-              username,
-            })
-            return username
-          } catch (e) {
-            if (e.status !== 404) throw e
-            core.warning(
-              `PR #${pull_number}: User ${username} cannot be requested for review because they don't exist or are not a repository collaborator, ignoring. They probably missed the automated invite to the maintainers team (see <https://github.com/NixOS/nixpkgs/issues/234293>).`,
-            )
-          }
-        }),
-      )
-    ).filter(Boolean),
-  )
-  log('reviewers - users_to_reach', Array.from(users_to_reach).join(', '))
-
-  // Similar for teams
-  var teams_to_reach = new Set([
-    ...(
-      await Promise.all(
-        team_maintainers.map(async (id) => {
-          const team = await getTeam(id)
-          // Team may have been deleted
-          return team?.slug?.toLowerCase()
-        }),
-      )
-    ).filter(Boolean),
-    ...owners
-      .map((handle) => handle.split('/'))
-      .filter(
-        ([org, slug]) =>
-          org.toLowerCase() === context.repo.owner.toLowerCase() && slug,
-      )
-      .map(([, slug]) => slug.toLowerCase()),
-  ])
-  teams_to_reach = new Set(
-    (
-      await Promise.all(
-        Array.from(teams_to_reach, async (slug) => {
-          try {
-            await github.rest.teams.checkPermissionsForRepoInOrg({
-              org: context.repo.owner,
-              team_slug: slug,
-              owner: context.repo.owner,
-              repo: context.repo.repo,
-            })
-            return slug
-          } catch (e) {
-            if (e.status !== 404) throw e
-            core.warning(
-              `PR #${pull_number}: Team ${slug} cannot be requested for review because it doesn't exist or has no repository permissions, ignoring. Probably wasn't added to the nixpkgs-maintainers team (see https://github.com/NixOS/nixpkgs/tree/master/maintainers#maintainer-teams)`,
-            )
-          }
-        }),
-      )
-    ).filter(Boolean),
-  )
-  log('reviewers - teams_to_reach', Array.from(teams_to_reach).join(', '))
-
-  if (users_to_reach.size + teams_to_reach.size > 15) {
-    core.warning(
-      `Too many reviewers (users: ${Array.from(users_to_reach).join(', ')}, teams: ${Array.from(teams_to_reach).join(', ')}), skipping review requests.`,
-    )
-    // Return a boolean on whether the "needs: reviewers" label should be set.
-    return users_reached.size === 0 && teams_reached.size === 0
-  }
-
-  // We don't want to rerequest reviews from people who already reviewed or were requested
-  const users_not_yet_reached = Array.from(
-    users_to_reach.difference(users_reached),
-  )
-  log('reviewers - users_not_yet_reached', users_not_yet_reached.join(', '))
-  // We don't want to rerequest reviews from teams who already reviewed or were requested
-  const teams_not_yet_reached = Array.from(
-    teams_to_reach.difference(teams_reached),
-  )
-  log('reviewers - teams_not_yet_reached', teams_not_yet_reached.join(', '))
-
-  if (
-    users_not_yet_reached.length === 0 &&
-    teams_not_yet_reached.length === 0
-  ) {
-    log('Has reviewer changes', 'false (skipped)')
-  } else if (dry) {
-    core.info(
-      `Requesting user reviewers for #${pull_number}: ${users_not_yet_reached.join(', ')} (dry)`,
-    )
-    core.info(
-      `Requesting team reviewers for #${pull_number}: ${teams_not_yet_reached.join(', ')} (dry)`,
-    )
-  } else {
-    // We had tried the "request all reviewers at once" thing in the past, but it didn't work out:
-    //   https://github.com/NixOS/nixpkgs/commit/034613f860fcd339bd2c20c8f6bc259a2f9dc034
-    // If we're hitting API errors here again, we'll need to investigate - and possibly reverse
-    // course.
-    await github.rest.pulls.requestReviewers({
-      ...context.repo,
-      pull_number,
-      reviewers: users_not_yet_reached,
-      team_reviewers: teams_not_yet_reached,
-    })
-  }
-
-  // Return a boolean on whether the "needs: reviewers" label should be set.
-  return (
-    users_not_yet_reached.length === 0 &&
-    teams_not_yet_reached.length === 0 &&
-    users_reached.size === 0 &&
-    teams_reached.size === 0
-  )
-}
diff --git a/ci/github-script/reviewers.ts b/ci/github-script/reviewers.ts
new file mode 100644
index 000000000000..a1d97f7bf22c
--- /dev/null
+++ b/ci/github-script/reviewers.ts
@@ -0,0 +1,210 @@
+import type { MergeProps } from './merge.ts'
+
+type ReviewersProps = Pick<
+  MergeProps,
+  | 'github'
+  | 'context'
+  | 'core'
+  | 'log'
+  | 'dry'
+  | 'pull_request'
+  | 'reviews'
+  | 'getUser'
+> & {
+  user_maintainers: number[]
+  team_maintainers: number[]
+  owners: string[]
+  getTeam: (id: number) => Promise<{ slug: string } | null>
+}
+export async function handleReviewers({
+  github,
+  context,
+  core,
+  log,
+  dry,
+  pull_request,
+  reviews,
+  user_maintainers,
+  team_maintainers,
+  owners,
+  getUser,
+  getTeam,
+}: ReviewersProps) {
+  const pull_number = pull_request.number
+
+  // Users that the PR has already reached, e.g. they've left a review or have been requested for one
+  const users_reached = new Set([
+    ...(pull_request.requested_reviewers ?? []).map(({ login }) =>
+      login.toLowerCase(),
+    ),
+    ...reviews.map(({ user }) => user.login.toLowerCase()),
+  ])
+  log('reviewers - users_reached', Array.from(users_reached).join(', '))
+
+  // Same for teams
+  const teams_reached = new Set([
+    ...(pull_request.requested_teams ?? []).map(({ slug }) =>
+      slug.toLowerCase(),
+    ),
+    ...reviews.flatMap(({ onBehalfOf }) =>
+      onBehalfOf.nodes.map(({ slug }) => slug.toLowerCase()),
+    ),
+  ])
+  log('reviewers - teams_reached', Array.from(teams_reached).join(', '))
+
+  // Early sanity check, before we start making any API requests. The list of maintainers
+  // does not have duplicates so the only user to filter out from this list would be the
+  // PR author. Therefore, we check for a limit of 15+1, where 15 is the limit we check
+  // further down again.
+  // This is to protect against huge treewides consuming all our API requests for no
+  // reason.
+  if (user_maintainers.length + team_maintainers.length > 16) {
+    core.warning('Too many potential reviewers, skipping review requests.')
+    // Return a boolean on whether the "needs: reviewers" label should be set.
+    return users_reached.size === 0 && teams_reached.size === 0
+  }
+
+  // Users that should be reached
+  var users_to_reach = new Set([
+    ...(
+      await Promise.all(
+        user_maintainers.map(async (id) => {
+          const user = await getUser(id)
+          // User may have deleted their account
+          return user?.login?.toLowerCase()
+        }),
+      )
+    ).filter((value): value is string => !!value),
+    ...owners
+      .filter((handle) => handle && !handle.includes('/'))
+      .map((handle) => handle.toLowerCase()),
+  ])
+    // We can't request a review from the author.
+    .difference(new Set([pull_request.user?.login.toLowerCase()]))
+
+  // Filter users to repository collaborators. If they're not, they can't be requested
+  // for review. In that case, they probably missed their invite to the maintainers team.
+  users_to_reach = new Set(
+    (
+      await Promise.all(
+        Array.from(users_to_reach, async (username) => {
+          // TODO: Restructure this file to only do the collaborator check for those users
+          // who were not already part of a team. Being a member of a team makes them
+          // collaborators by definition.
+          try {
+            await github.rest.repos.checkCollaborator({
+              ...context.repo,
+              username,
+            })
+            return username
+          } catch (e) {
+            if (!(e instanceof Error && 'status' in e && e.status === 404)) {
+              throw e
+            }
+            core.warning(
+              `PR #${pull_number}: User ${username} cannot be requested for review because they don't exist or are not a repository collaborator, ignoring. They probably missed the automated invite to the maintainers team (see <https://github.com/NixOS/nixpkgs/issues/234293>).`,
+            )
+          }
+        }),
+      )
+    ).filter((value): value is string => !!value),
+  )
+  log('reviewers - users_to_reach', Array.from(users_to_reach).join(', '))
+
+  // Similar for teams
+  var teams_to_reach = new Set([
+    ...(
+      await Promise.all(
+        team_maintainers.map(async (id) => {
+          const team = await getTeam(id)
+          // Team may have been deleted
+          return team?.slug?.toLowerCase()
+        }),
+      )
+    ).filter((value): value is string => !!value),
+    ...owners
+      .map((handle) => handle.split('/'))
+      .filter(
+        ([org, slug]) =>
+          org.toLowerCase() === context.repo.owner.toLowerCase() && slug,
+      )
+      .map(([, slug]) => slug.toLowerCase()),
+  ])
+  teams_to_reach = new Set(
+    (
+      await Promise.all(
+        Array.from(teams_to_reach, async (slug) => {
+          try {
+            await github.rest.teams.checkPermissionsForRepoInOrg({
+              org: context.repo.owner,
+              team_slug: slug,
+              owner: context.repo.owner,
+              repo: context.repo.repo,
+            })
+            return slug
+          } catch (e) {
+            if (!(e instanceof Error && 'status' in e && e.status === 404)) {
+              throw e
+            }
+            core.warning(
+              `PR #${pull_number}: Team ${slug} cannot be requested for review because it doesn't exist or has no repository permissions, ignoring. Probably wasn't added to the nixpkgs-maintainers team (see https://github.com/NixOS/nixpkgs/tree/master/maintainers#maintainer-teams)`,
+            )
+          }
+        }),
+      )
+    ).filter((value): value is string => !!value),
+  )
+  log('reviewers - teams_to_reach', Array.from(teams_to_reach).join(', '))
+
+  if (users_to_reach.size + teams_to_reach.size > 15) {
+    core.warning(
+      `Too many reviewers (users: ${Array.from(users_to_reach).join(', ')}, teams: ${Array.from(teams_to_reach).join(', ')}), skipping review requests.`,
+    )
+    // Return a boolean on whether the "needs: reviewers" label should be set.
+    return users_reached.size === 0 && teams_reached.size === 0
+  }
+
+  // We don't want to rerequest reviews from people who already reviewed or were requested
+  const users_not_yet_reached = Array.from(
+    users_to_reach.difference(users_reached),
+  )
+  log('reviewers - users_not_yet_reached', users_not_yet_reached.join(', '))
+  // We don't want to rerequest reviews from teams who already reviewed or were requested
+  const teams_not_yet_reached = Array.from(
+    teams_to_reach.difference(teams_reached),
+  )
+  log('reviewers - teams_not_yet_reached', teams_not_yet_reached.join(', '))
+
+  if (
+    users_not_yet_reached.length === 0 &&
+    teams_not_yet_reached.length === 0
+  ) {
+    log('Has reviewer changes', 'false (skipped)')
+  } else if (dry) {
+    core.info(
+      `Requesting user reviewers for #${pull_number}: ${users_not_yet_reached.join(', ')} (dry)`,
+    )
+    core.info(
+      `Requesting team reviewers for #${pull_number}: ${teams_not_yet_reached.join(', ')} (dry)`,
+    )
+  } else {
+    // We had tried the "request all reviewers at once" thing in the past, but it didn't work out:
+    //   https://github.com/NixOS/nixpkgs/commit/034613f860fcd339bd2c20c8f6bc259a2f9dc034
+    // If we're hitting API errors here again, we'll need to investigate - and possibly reverse
+    // course.
+    await github.rest.pulls.requestReviewers({
+      ...context.repo,
+      pull_number,
+      reviewers: users_not_yet_reached,
+      team_reviewers: teams_not_yet_reached,
+    })
+  }
+
+  // Return a boolean on whether the "needs: reviewers" label should be set.
+  return (
+    users_not_yet_reached.length === 0 &&
+    teams_not_yet_reached.length === 0 &&
+    users_reached.size === 0 &&
+    teams_reached.size === 0
+  )
+}
diff --git a/ci/github-script/run b/ci/github-script/run
index 67af7cb1c676..5935d59d97f5 100755
--- a/ci/github-script/run
+++ b/ci/github-script/run
@@ -72,7 +72,7 @@ program
   .argument('[pr]', 'Number of the Pull Request to label')
   .option('--no-dry', 'Make actual modifications')
   .action(async (owner, repo, pr, options) => {
-    const bot = (await import('./bot.js')).default
+    const bot = (await import('./bot.ts')).default
     const tmp = mkdtempSync(join(tmpdir(), 'github-script-'))
     try {
       process.env.GITHUB_WORKSPACE = tmp
