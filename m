From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] workflows/test: switch order of merge-group / pr jobs
Date: Thu, 23 Oct 2025 19:18:31 +0000
Message-ID: <455003.patch.61376b6e9c5b@nixpkgs.nixlore.dev>
In-Reply-To: <455003@nixpkgs.nixlore.dev>
References: <455003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455003/commits/61376b6e9c5bf66b6020b3938c9b2ef6f1800753
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last commit made the PR workflow a dependency of the Merge Group
workflow, because the latter started to depend on artifacts of the
former to be available. This makes sense to do for the Test workflow,
because the PR workflow will always run before the Merge Queue in a real
setting.

This commit just adjusts the order in the test.yml file accordingly.
Separate commit to improve the diff.
---
 .github/workflows/test.yml | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
index 7721ec086a35..5841bbdfd2e1 100644
--- a/.github/workflows/test.yml
+++ b/.github/workflows/test.yml
@@ -68,21 +68,6 @@ jobs:
               '.github/workflows/test.yml',
             ].includes(file))) core.setOutput('pr', true)
 
-  merge-group:
-    if: needs.prepare.outputs.merge-group
-    name: Merge Group
-    needs: [prepare, pr]
-    uses: ./.github/workflows/merge-group.yml
-    # Those are actually only used on the merge_group event, but will throw an error if not set.
-    permissions:
-      statuses: write
-    secrets:
-      CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}
-    with:
-      artifact-prefix: mg-
-      mergedSha: ${{ needs.prepare.outputs.mergedSha }}
-      targetSha: ${{ needs.prepare.outputs.targetSha }}
-
   pr:
     if: needs.prepare.outputs.pr
     name: PR
@@ -98,3 +83,18 @@ jobs:
       NIXPKGS_CI_APP_PRIVATE_KEY: ${{ secrets.NIXPKGS_CI_APP_PRIVATE_KEY }}
     with:
       artifact-prefix: pr-
+
+  merge-group:
+    if: needs.prepare.outputs.merge-group
+    name: Merge Group
+    needs: [prepare, pr]
+    uses: ./.github/workflows/merge-group.yml
+    # Those are actually only used on the merge_group event, but will throw an error if not set.
+    permissions:
+      statuses: write
+    secrets:
+      CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}
+    with:
+      artifact-prefix: mg-
+      mergedSha: ${{ needs.prepare.outputs.mergedSha }}
+      targetSha: ${{ needs.prepare.outputs.targetSha }}
