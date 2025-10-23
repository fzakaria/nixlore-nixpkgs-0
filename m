From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] workflows/merge-group: prevent rebuild drift
Date: Thu, 23 Oct 2025 19:18:30 +0000
Message-ID: <455003.patch.d0b6055eba03@nixpkgs.nixlore.dev>
In-Reply-To: <455003@nixpkgs.nixlore.dev>
References: <455003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455003/commits/d0b6055eba0363067bf11fd7846d45b9d8f508ca
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a package becomes more load-bearing between running a PR's Eval and
merging it, this can cause unexpected mass rebuilds. We call this a
"drift" in rebuilds and add a job to prevent this.

Small drift is OK, packages gain new dependencies all the time. For now,
we implement a simple check that tests whether a package caused fewer
than 1000 rebuilds when Eval last ran and then causes more than 1000
rebuilds once it hits the merge queue.

Certain improvements can and need to be made for this to work reliable
in various other scenarios, but these are considered out of scope for
now. Otherwise, I will never make it out of the deep rabbit hole I am
currently in.
---
 .github/workflows/eval.yml        |  5 +-
 .github/workflows/merge-group.yml | 90 +++++++++++++++++++++++++++++++
 .github/workflows/reviewers.yml   |  4 +-
 .github/workflows/test.yml        |  2 +-
 4 files changed, 95 insertions(+), 6 deletions(-)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 4f950b5dffd3..1104b9c67a69 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -122,7 +122,6 @@ jobs:
           # Note: Keep the same further down in sync!
 
       - name: Evaluate the ${{ matrix.system }} output paths at the target commit
-        if: inputs.targetSha
         env:
           MATRIX_SYSTEM: ${{ matrix.system }}
         # This is very quick, because it pulls the eval results from Cachix.
@@ -134,7 +133,6 @@ jobs:
             --out-link target
 
       - name: Compare outpaths against the target branch
-        if: inputs.targetSha
         env:
           MATRIX_SYSTEM: ${{ matrix.system }}
         run: |
@@ -145,7 +143,6 @@ jobs:
             --out-link diff
 
       - name: Upload outpaths diff and stats
-        if: inputs.targetSha
         uses: actions/upload-artifact@330a01c490aca151604b8cf639adc76d48f6c5d4 # v5.0.0
         with:
           name: ${{ inputs.artifact-prefix }}${{ matrix.version && format('{0}-', matrix.version) || '' }}diff-${{ matrix.system }}
@@ -154,7 +151,7 @@ jobs:
   compare:
     runs-on: ubuntu-24.04-arm
     needs: [eval]
-    if: inputs.targetSha && !cancelled() && !failure()
+    if: "!cancelled() && !failure()"
     permissions:
       statuses: write
     timeout-minutes: 5
diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
index ed18f7f0085b..7899d27d0327 100644
--- a/.github/workflows/merge-group.yml
+++ b/.github/workflows/merge-group.yml
@@ -23,14 +23,17 @@ jobs:
   prepare:
     runs-on: ubuntu-24.04-arm
     outputs:
+      baseBranch: ${{ steps.prepare.outputs.base }}
       mergedSha: ${{ steps.prepare.outputs.mergedSha }}
       targetSha: ${{ steps.prepare.outputs.targetSha }}
       systems: ${{ steps.prepare.outputs.systems }}
+      workflowRun: ${{ steps.prepare.outputs.workflowRun }}
     steps:
       - uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
         with:
           persist-credentials: false
           sparse-checkout: |
+            ci/supportedBranches.js
             ci/supportedSystems.json
 
       - id: prepare
@@ -40,6 +43,39 @@ jobs:
           TARGET_SHA: ${{ inputs.targetSha }}
         with:
           script: |
+            const { classify } = require('./ci/supportedBranches.js')
+            const baseBranch = (
+              context.payload.merge_group?.base_ref ??
+              context.payload.pull_request.base.ref
+            ).replace(/^refs\/heads\//, '')
+            const baseClassification = classify(baseBranch)
+            core.setOutput('base', baseClassification)
+            console.log('base classification:', baseClassification)
+
+            const merged = (
+              await github.rest.repos.getCommit({
+                ...context.repo,
+                ref:
+                  context.payload.merge_group?.head_sha ??
+                  process.env.MERGED_SHA,
+              })
+            ).data
+
+            const workflow_run = (
+              await github.rest.actions.listWorkflowRuns({
+                ...context.repo,
+                workflow_id: 'pr.yml',
+                event: 'pull_request_target',
+                exclude_pull_requests: true,
+                // Second parent is the HEAD of the PR.
+                // This works both in a pull request context and in the merge queue.
+                head_sha: merged.parents[1].sha,
+              })
+            ).data.workflow_runs[0]
+
+            core.setOutput('workflowRun', workflow_run.id)
+            core.info(`workflowRun: ${workflow_run.id}`)
+
             core.setOutput('mergedSha', context.payload.merge_group?.head_sha ?? process.env.MERGED_SHA)
             core.info(`mergedSha: ${context.payload.merge_group?.head_sha ?? process.env.MERGED_SHA}`)
             core.setOutput('targetSha', context.payload.merge_group?.base_sha ?? process.env.TARGET_SHA)
@@ -70,8 +106,62 @@ jobs:
     with:
       artifact-prefix: ${{ inputs.artifact-prefix }}
       mergedSha: ${{ needs.prepare.outputs.mergedSha }}
+      targetSha: ${{ needs.prepare.outputs.targetSha }}
       systems: ${{ needs.prepare.outputs.systems }}
 
+  # Prevent eval drift from causing mass rebuilds on master
+  # TODO: This will only reliably prevent mass rebuilds from hitting master with the
+  # following additions:
+  # - Switch from HEADGREEN to ALLGREEN for the merge queue or implement something
+  #   similar in GHA.
+  # - Add a PR check to guard against auto-merging PRs with unknown mass rebuild
+  #   labels.
+  drift:
+    name: no drift
+    if: contains(fromJSON(needs.prepare.outputs.baseBranch).type, 'primary')
+    runs-on: ubuntu-24.04-arm
+    needs: [prepare, eval]
+    steps:
+      - name: Download comparison for PR
+        uses: actions/download-artifact@634f93cb2916e3fdff6788551b99b062d0335ce0 # v5.0.0
+        with:
+          # pr-comparison for Test workflows, just comparison otherwise.
+          pattern: '{pr-,}comparison'
+          path: pr
+          run-id: ${{ needs.prepare.outputs.workflowRun }}
+
+      - name: Download comparison for queue
+        uses: actions/download-artifact@634f93cb2916e3fdff6788551b99b062d0335ce0 # v5.0.0
+        with:
+          pattern: ${{ inputs.artifact-prefix }}comparison
+          path: queue
+
+      - name: Prevent accidental mass rebuilds on master
+        uses: actions/github-script@ed597411d8f924073f98dfc5c65a23a2325f34cd # v8.0.0
+        with:
+          script: |
+            const pr = require('./pr/changed-paths.json').rebuildCountByKernel
+            console.log('pr', pr)
+            const queue = require('./queue/changed-paths.json').rebuildCountByKernel
+            console.log('queue', queue)
+
+            const mass_rebuild = 1000
+
+            const darwin =
+              pr.darwin < mass_rebuild &&
+              queue.darwin >= mass_rebuild
+            console.log('darwin', darwin)
+
+            const linux =
+              pr.linux < mass_rebuild &&
+              queue.linux >= mass_rebuild
+            console.log('linux', linux)
+
+            if (darwin || linux)
+              core.setFailed(
+                'This PR was merged with few rebuilds, but has turned into a mass rebuild on the target branch.',
+              )
+
   # This job's only purpose is to create the target for the "Required Status Checks" branch ruleset.
   # It "needs" all the jobs that should block the Merge Queue.
   unlock:
diff --git a/.github/workflows/reviewers.yml b/.github/workflows/reviewers.yml
index 5b48770e7541..b5d0ada43b9d 100644
--- a/.github/workflows/reviewers.yml
+++ b/.github/workflows/reviewers.yml
@@ -95,6 +95,8 @@ jobs:
       - name: Wait for comparison to be done
         uses: actions/github-script@ed597411d8f924073f98dfc5c65a23a2325f34cd # v8.0.0
         id: eval
+        env:
+          ARTIFACT: ${{ inputs.artifact-prefix }}comparison
         with:
           script: |
             const run_id = (await github.rest.actions.listWorkflowRuns({
@@ -115,7 +117,7 @@ jobs:
                 owner: context.repo.owner,
                 repo: context.repo.repo,
                 run_id,
-                name: 'comparison'
+                name: process.env.ARTIFACT,
               })
               if (result.data.total_count > 0) return
               await new Promise(resolve => setTimeout(resolve, 5000))
diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
index 4cac4b3f0bb6..7721ec086a35 100644
--- a/.github/workflows/test.yml
+++ b/.github/workflows/test.yml
@@ -71,7 +71,7 @@ jobs:
   merge-group:
     if: needs.prepare.outputs.merge-group
     name: Merge Group
-    needs: [prepare]
+    needs: [prepare, pr]
     uses: ./.github/workflows/merge-group.yml
     # Those are actually only used on the merge_group event, but will throw an error if not set.
     permissions:
