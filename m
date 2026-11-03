From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] workflows/backport: move labeling into ci/github-script/backport.ts
Date: Tue, 03 Nov 2026 20:39:50 +0000
Message-ID: <582819.patch.e013fa61c039@nixpkgs.nixlore.dev>
In-Reply-To: <582819@nixpkgs.nixlore.dev>
References: <582819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582819/commits/e013fa61c039d189bed3deed15319044d8d24b7a
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in behavior.
---
 .github/workflows/backport.yml | 40 +++++++++++++++++-----------------
 ci/github-script/backport.ts   | 31 ++++++++++++++++++++++++++
 2 files changed, 51 insertions(+), 20 deletions(-)
 create mode 100644 ci/github-script/backport.ts

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
index eb6ef7738e22..8099f3557b3f 100644
--- a/.github/workflows/backport.yml
+++ b/.github/workflows/backport.yml
@@ -11,7 +11,7 @@ on:
 
 permissions:
   contents: read
-  issues: write # adding the 'has: port to stable' and 'has: backport failed' label
+  issues: write # setting the 'has: port to stable' and 'has: failed backport' labels
   pull-requests: write # creating backport pull requests
 
 defaults:
@@ -75,28 +75,28 @@ jobs:
           GH_TOKEN: ${{ steps.app-token.outputs.token }}
         run: gh api /rate_limit | jq
 
-      - name: "Add 'has: port to stable' label"
-        if: steps.backport.outputs.created_pull_numbers != ''
-        uses: actions/github-script@3a2844b7e9c422d3c10d287c895573f7108da1b3 # v9.0.0
+      # Checked out after the backport, because checking out to the workspace root above would delete it.
+      # This is the target branch of the pull request, so the script is trusted.
+      - uses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7.0.1
         with:
-          # Not using the app on purpose to avoid triggering another workflow run after adding this label.
-          script: |
-            await github.rest.issues.addLabels({
-              owner: context.repo.owner,
-              repo: context.repo.repo,
-              issue_number: context.payload.pull_request.number,
-              labels: [ '8.has: port to stable' ]
-            })
+          persist-credentials: false
+          path: trusted
+          sparse-checkout: |
+            ci/github-script
 
-      - name: "Add 'has: failed backport' label"
-        if: steps.backport.outputs.was_successful == 'false'
+      - name: Update backport labels
         uses: actions/github-script@3a2844b7e9c422d3c10d287c895573f7108da1b3 # v9.0.0
+        env:
+          WAS_SUCCESSFUL: ${{ steps.backport.outputs.was_successful }}
+          CREATED_PULL_NUMBERS: ${{ steps.backport.outputs.created_pull_numbers }}
         with:
-          # Not using the app on purpose to avoid triggering another workflow run after adding this label.
+          # Not using the app on purpose to avoid triggering another workflow run after changing labels.
           script: |
-            await github.rest.issues.addLabels({
-              owner: context.repo.owner,
-              repo: context.repo.repo,
-              issue_number: context.payload.pull_request.number,
-              labels: [ '8.has: failed backport' ]
+            const { default: labelBackport } = await import('${{ github.workspace }}/trusted/ci/github-script/backport.ts')
+            await labelBackport({
+              github,
+              context,
+              core,
+              wasSuccessful: process.env.WAS_SUCCESSFUL,
+              createdPullNumbers: process.env.CREATED_PULL_NUMBERS,
             })
diff --git a/ci/github-script/backport.ts b/ci/github-script/backport.ts
new file mode 100644
index 000000000000..8c4e34013f7c
--- /dev/null
+++ b/ci/github-script/backport.ts
@@ -0,0 +1,31 @@
+// Records the outcome of korthout/backport-action as labels on the source pull request.
+
+export default async function labelBackport({
+  github,
+  context,
+  wasSuccessful,
+  createdPullNumbers,
+}: {
+  github: InstanceType<typeof import('@actions/github/lib/utils').GitHub>
+  context: typeof import('@actions/github').context
+  core: typeof import('@actions/core')
+  // The `was_successful` output: 'true' or 'false'.
+  wasSuccessful: string
+  // The `created_pull_numbers` output: space-separated, empty if no pull request was created.
+  createdPullNumbers: string
+}) {
+  const issue_number = context.payload.pull_request?.number
+  if (!issue_number) throw new Error('This is not a pull request.')
+
+  const labels: string[] = []
+  if (createdPullNumbers.trim() !== '') labels.push('8.has: port to stable')
+  if (wasSuccessful === 'false') labels.push('8.has: failed backport')
+
+  if (labels.length > 0) {
+    await github.rest.issues.addLabels({
+      ...context.repo,
+      issue_number,
+      labels,
+    })
+  }
+}
