From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] workflows: invalidate cachix cache
Date: Mon, 10 Nov 2025 14:19:36 +0000
Message-ID: <460358.patch.3f7dfd5ec10b@nixpkgs.nixlore.dev>
In-Reply-To: <460358@nixpkgs.nixlore.dev>
References: <460358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460358/commits/3f7dfd5ec10b23fff8b5bb8c0f2b605173332c1a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it was previously possible, in theory, to extract the
CACHIX_AUTH_TOKEN via Nix eval on untrusted inputs, this rotates the
token and clears the cache - and while on it moves to a new cache, that
is owned by a newly created nixpkgs-ci org instead of an individual.
---
 .github/actions/install-nix/action.yml    |  8 ++++----
 .github/workflows/build.yml               |  4 ++--
 .github/workflows/check.yml               |  4 ++--
 .github/workflows/eval.yml                | 10 +++++-----
 .github/workflows/lint.yml                |  8 ++++----
 .github/workflows/merge-group.yml         |  6 +++---
 .github/workflows/pull-request-target.yml | 10 +++++-----
 .github/workflows/test.yml                |  4 ++--
 8 files changed, 27 insertions(+), 27 deletions(-)

diff --git a/.github/actions/install-nix/action.yml b/.github/actions/install-nix/action.yml
index 77b286483527..8f144b4ea3f3 100644
--- a/.github/actions/install-nix/action.yml
+++ b/.github/actions/install-nix/action.yml
@@ -4,7 +4,7 @@ description: 'Install and configure Nix and setup Cachix.'
 
 inputs:
   cachix-name:
-    description: "Name of the cache on cachix to use. Defaults to nixpkgs-ci. Can be set in forks to allow pushing."
+    description: "Name of the cache on cachix to use. Defaults to nixpkgs-gha. Can be set in forks to allow pushing."
     required: true
   cachix-token:
     description: "Cachix Auth Token to allow pushing."
@@ -25,8 +25,8 @@ runs:
 
     - uses: cachix/cachix-action@0fc020193b5a1fa3ac4575aa3a7d3aa6a35435ad # v16
       with:
-        # The nixpkgs-ci cache should not be trusted or used outside of Nixpkgs and its forks' CI.
-        name: ${{ inputs.cachix-name || 'nixpkgs-ci' }}
-        extraPullNames: nixpkgs-ci
+        # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
+        name: ${{ inputs.cachix-name || 'nixpkgs-gha' }}
+        extraPullNames: nixpkgs-gha
         authToken: ${{ inputs.cachix-token }}
         pushFilter: '(-source$|-nixpkgs-tarball-|-single-chunk)'
diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 5c102b36ff19..4c2a8d5b67bb 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -16,7 +16,7 @@ on:
         required: true
         type: string
     secrets:
-      CACHIX_AUTH_TOKEN:
+      CACHIX_AUTH_TOKEN_GHA:
         required: true
 
 permissions: {}
@@ -65,7 +65,7 @@ jobs:
         uses: ./.github/actions/install-nix
         with:
           cachix-name: ${{ vars.CACHIX_NAME }}
-          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN }}
+          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN_GHA }}
 
       - run: nix-env --option restrict-eval false --install -f nixpkgs/trusted-pinned -A nix-build-uncached
 
diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
index deec96b1d1e6..d23bf364abbb 100644
--- a/.github/workflows/check.yml
+++ b/.github/workflows/check.yml
@@ -16,7 +16,7 @@ on:
         required: true
         type: string
     secrets:
-      CACHIX_AUTH_TOKEN:
+      CACHIX_AUTH_TOKEN_GHA:
         required: true
 
 permissions: {}
@@ -87,7 +87,7 @@ jobs:
         uses: ./.github/actions/install-nix
         with:
           cachix-name: ${{ vars.CACHIX_NAME }}
-          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN }}
+          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN_GHA }}
 
       - name: Build codeowners validator
         run: nix-build nixpkgs/trusted/ci --arg nixpkgs ./nixpkgs/trusted-pinned -A codeownersValidator
diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index c12dfcfd1aae..8ed96f14d59f 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -19,7 +19,7 @@ on:
         default: false
         type: boolean
     secrets:
-      CACHIX_AUTH_TOKEN:
+      CACHIX_AUTH_TOKEN_GHA:
         required: true
 
 permissions: {}
@@ -56,7 +56,7 @@ jobs:
         uses: ./.github/actions/install-nix
         with:
           cachix-name: ${{ vars.CACHIX_NAME }}
-          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN }}
+          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN_GHA }}
 
       - name: Load supported versions
         id: versions
@@ -106,7 +106,7 @@ jobs:
         uses: ./.github/actions/install-nix
         with:
           cachix-name: ${{ vars.CACHIX_NAME }}
-          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN }}
+          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN_GHA }}
 
       - name: Evaluate the ${{ matrix.system }} output paths at the merge commit
         env:
@@ -190,7 +190,7 @@ jobs:
         uses: ./.github/actions/install-nix
         with:
           cachix-name: ${{ vars.CACHIX_NAME }}
-          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN }}
+          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN_GHA }}
 
       - name: Combine all output paths and eval stats
         run: |
@@ -357,7 +357,7 @@ jobs:
         uses: ./.github/actions/install-nix
         with:
           cachix-name: ${{ vars.CACHIX_NAME }}
-          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN }}
+          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN_GHA }}
 
       - name: Run misc eval tasks in parallel
         run: |
diff --git a/.github/workflows/lint.yml b/.github/workflows/lint.yml
index eeb7bf68514b..5ec57cd71ae9 100644
--- a/.github/workflows/lint.yml
+++ b/.github/workflows/lint.yml
@@ -10,7 +10,7 @@ on:
         required: true
         type: string
     secrets:
-      CACHIX_AUTH_TOKEN:
+      CACHIX_AUTH_TOKEN_GHA:
         required: true
 
 permissions: {}
@@ -38,7 +38,7 @@ jobs:
         uses: ./.github/actions/install-nix
         with:
           cachix-name: ${{ vars.CACHIX_NAME }}
-          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN }}
+          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN_GHA }}
 
       # TODO: Figure out how to best enable caching for the treefmt job. Cachix doesn't work well,
       # because the cache is invalidated on every commit - treefmt checks every file.
@@ -78,7 +78,7 @@ jobs:
         uses: ./.github/actions/install-nix
         with:
           cachix-name: ${{ vars.CACHIX_NAME }}
-          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN }}
+          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN_GHA }}
 
       - name: Parse all nix files
         run: |
@@ -104,7 +104,7 @@ jobs:
         uses: ./.github/actions/install-nix
         with:
           cachix-name: ${{ vars.CACHIX_NAME }}
-          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN }}
+          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN_GHA }}
 
       - name: Running nixpkgs-vet
         env:
diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
index fe3d8fcc27d0..64c98eeafc3c 100644
--- a/.github/workflows/merge-group.yml
+++ b/.github/workflows/merge-group.yml
@@ -14,7 +14,7 @@ on:
         required: true
         type: string
     secrets:
-      CACHIX_AUTH_TOKEN:
+      CACHIX_AUTH_TOKEN_GHA:
         required: true
 
 permissions: {}
@@ -40,7 +40,7 @@ jobs:
     name: Lint
     uses: ./.github/workflows/lint.yml
     secrets:
-      CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}
+      CACHIX_AUTH_TOKEN_GHA: ${{ secrets.CACHIX_AUTH_TOKEN_GHA }}
     with:
       mergedSha: ${{ inputs.mergedSha || github.event.merge_group.head_sha }}
       targetSha: ${{ inputs.targetSha || github.event.merge_group.base_sha }}
@@ -55,7 +55,7 @@ jobs:
       # compare
       statuses: write
     secrets:
-      CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}
+      CACHIX_AUTH_TOKEN_GHA: ${{ secrets.CACHIX_AUTH_TOKEN_GHA }}
     with:
       artifact-prefix: ${{ inputs.artifact-prefix }}
       mergedSha: ${{ inputs.mergedSha || github.event.merge_group.head_sha }}
diff --git a/.github/workflows/pull-request-target.yml b/.github/workflows/pull-request-target.yml
index 2ae4d47925a9..2aa3d0071a96 100644
--- a/.github/workflows/pull-request-target.yml
+++ b/.github/workflows/pull-request-target.yml
@@ -8,7 +8,7 @@ on:
         required: true
         type: string
     secrets:
-      CACHIX_AUTH_TOKEN:
+      CACHIX_AUTH_TOKEN_GHA:
         required: true
       NIXPKGS_CI_APP_PRIVATE_KEY:
         required: true
@@ -64,7 +64,7 @@ jobs:
       # cherry-picks
       pull-requests: write
     secrets:
-      CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}
+      CACHIX_AUTH_TOKEN_GHA: ${{ secrets.CACHIX_AUTH_TOKEN_GHA }}
     with:
       baseBranch: ${{ needs.prepare.outputs.baseBranch }}
       headBranch: ${{ needs.prepare.outputs.headBranch }}
@@ -76,7 +76,7 @@ jobs:
     needs: [prepare]
     uses: ./.github/workflows/lint.yml
     secrets:
-      CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}
+      CACHIX_AUTH_TOKEN_GHA: ${{ secrets.CACHIX_AUTH_TOKEN_GHA }}
     with:
       mergedSha: ${{ needs.prepare.outputs.mergedSha }}
       targetSha: ${{ needs.prepare.outputs.targetSha }}
@@ -89,7 +89,7 @@ jobs:
       # compare
       statuses: write
     secrets:
-      CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}
+      CACHIX_AUTH_TOKEN_GHA: ${{ secrets.CACHIX_AUTH_TOKEN_GHA }}
     with:
       artifact-prefix: ${{ inputs.artifact-prefix }}
       mergedSha: ${{ needs.prepare.outputs.mergedSha }}
@@ -114,7 +114,7 @@ jobs:
     needs: [prepare]
     uses: ./.github/workflows/build.yml
     secrets:
-      CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}
+      CACHIX_AUTH_TOKEN_GHA: ${{ secrets.CACHIX_AUTH_TOKEN_GHA }}
     with:
       artifact-prefix: ${{ inputs.artifact-prefix }}
       baseBranch: ${{ needs.prepare.outputs.baseBranch }}
diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
index 727a9f965845..27f3510ea0f3 100644
--- a/.github/workflows/test.yml
+++ b/.github/workflows/test.yml
@@ -84,7 +84,7 @@ jobs:
     permissions:
       statuses: write
     secrets:
-      CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}
+      CACHIX_AUTH_TOKEN_GHA: ${{ secrets.CACHIX_AUTH_TOKEN_GHA }}
     with:
       artifact-prefix: mg-
       mergedSha: ${{ needs.prepare.outputs.mergedSha }}
@@ -101,7 +101,7 @@ jobs:
       pull-requests: write
       statuses: write
     secrets:
-      CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}
+      CACHIX_AUTH_TOKEN_GHA: ${{ secrets.CACHIX_AUTH_TOKEN_GHA }}
       NIXPKGS_CI_APP_PRIVATE_KEY: ${{ secrets.NIXPKGS_CI_APP_PRIVATE_KEY }}
     with:
       artifact-prefix: pr-
