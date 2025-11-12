From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] workflows/pull-request-target: never write to cachix from PRs
Date: Wed, 12 Nov 2025 14:15:14 +0000
Message-ID: <460943.patch.320931357bc7@nixpkgs.nixlore.dev>
In-Reply-To: <460943@nixpkgs.nixlore.dev>
References: <460943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460943/commits/320931357bc78d854162c5105188331ec42d97c8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluating untrusted code in the presence of secrets is unsafe in
general, thus we only provide the cachix auth token when these jobs run
in the merge queue. This is enough for all practical purposes, PRs will
be able to pull stuff from cachix that was built in the Merge Queue
previously.

(cherry picked from commit 5d6dd23117f8873675cef55166ca2e2f8b2c00ac)
---
 .github/workflows/build.yml               |  4 +++-
 .github/workflows/check.yml               |  4 +++-
 .github/workflows/eval.yml                |  4 +++-
 .github/workflows/lint.yml                |  4 +++-
 .github/workflows/merge-group.yml         |  3 ---
 .github/workflows/pull-request-target.yml | 10 ----------
 .github/workflows/test.yml                |  3 ---
 7 files changed, 12 insertions(+), 20 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 0e416dc2b64a..39be81b616c0 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -16,8 +16,10 @@ on:
         required: true
         type: string
     secrets:
+      # Should only be provided in the merge queue, not in pull requests,
+      # where we're evaluating untrusted code.
       CACHIX_AUTH_TOKEN:
-        required: true
+        required: false
 
 permissions: {}
 
diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
index 54360b2dd6f8..432f6e837f3e 100644
--- a/.github/workflows/check.yml
+++ b/.github/workflows/check.yml
@@ -16,8 +16,10 @@ on:
         required: true
         type: string
     secrets:
+      # Should only be provided in the merge queue, not in pull requests,
+      # where we're evaluating untrusted code.
       CACHIX_AUTH_TOKEN:
-        required: true
+        required: false
 
 permissions: {}
 
diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index ccd58fe1e9a9..74e69a7fde3e 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -19,8 +19,10 @@ on:
         default: false
         type: boolean
     secrets:
+      # Should only be provided in the merge queue, not in pull requests,
+      # where we're evaluating untrusted code.
       CACHIX_AUTH_TOKEN:
-        required: true
+        required: false
 
 permissions: {}
 
diff --git a/.github/workflows/lint.yml b/.github/workflows/lint.yml
index 486dac20207c..2f8f2357c972 100644
--- a/.github/workflows/lint.yml
+++ b/.github/workflows/lint.yml
@@ -10,8 +10,10 @@ on:
         required: true
         type: string
     secrets:
+      # Should only be provided in the merge queue, not in pull requests,
+      # where we're evaluating untrusted code.
       CACHIX_AUTH_TOKEN:
-        required: true
+        required: false
 
 permissions: {}
 
diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
index 3661f4c32429..e8705aaaba1c 100644
--- a/.github/workflows/merge-group.yml
+++ b/.github/workflows/merge-group.yml
@@ -13,9 +13,6 @@ on:
       targetSha:
         required: true
         type: string
-    secrets:
-      CACHIX_AUTH_TOKEN:
-        required: true
 
 permissions: {}
 
diff --git a/.github/workflows/pull-request-target.yml b/.github/workflows/pull-request-target.yml
index 2ae4d47925a9..1f6424cbc527 100644
--- a/.github/workflows/pull-request-target.yml
+++ b/.github/workflows/pull-request-target.yml
@@ -8,8 +8,6 @@ on:
         required: true
         type: string
     secrets:
-      CACHIX_AUTH_TOKEN:
-        required: true
       NIXPKGS_CI_APP_PRIVATE_KEY:
         required: true
 
@@ -63,8 +61,6 @@ jobs:
     permissions:
       # cherry-picks
       pull-requests: write
-    secrets:
-      CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}
     with:
       baseBranch: ${{ needs.prepare.outputs.baseBranch }}
       headBranch: ${{ needs.prepare.outputs.headBranch }}
@@ -75,8 +71,6 @@ jobs:
     name: Lint
     needs: [prepare]
     uses: ./.github/workflows/lint.yml
-    secrets:
-      CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}
     with:
       mergedSha: ${{ needs.prepare.outputs.mergedSha }}
       targetSha: ${{ needs.prepare.outputs.targetSha }}
@@ -88,8 +82,6 @@ jobs:
     permissions:
       # compare
       statuses: write
-    secrets:
-      CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}
     with:
       artifact-prefix: ${{ inputs.artifact-prefix }}
       mergedSha: ${{ needs.prepare.outputs.mergedSha }}
@@ -113,8 +105,6 @@ jobs:
     name: Build
     needs: [prepare]
     uses: ./.github/workflows/build.yml
-    secrets:
-      CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}
     with:
       artifact-prefix: ${{ inputs.artifact-prefix }}
       baseBranch: ${{ needs.prepare.outputs.baseBranch }}
diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
index a48cc57b44e0..cb8956ae71dc 100644
--- a/.github/workflows/test.yml
+++ b/.github/workflows/test.yml
@@ -84,8 +84,6 @@ jobs:
     permissions:
       pull-requests: write
       statuses: write
-    secrets:
-      CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}
     with:
       artifact-prefix: mg-
       mergedSha: ${{ needs.prepare.outputs.mergedSha }}
@@ -102,7 +100,6 @@ jobs:
       pull-requests: write
       statuses: write
     secrets:
-      CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}
       NIXPKGS_CI_APP_PRIVATE_KEY: ${{ secrets.NIXPKGS_CI_APP_PRIVATE_KEY }}
     with:
       artifact-prefix: pr-
