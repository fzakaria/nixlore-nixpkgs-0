From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] workflows: move nix/cachix installation to composite action
Date: Mon, 10 Nov 2025 14:19:33 +0000
Message-ID: <460358.patch.594d5427b167@nixpkgs.nixlore.dev>
In-Reply-To: <460358@nixpkgs.nixlore.dev>
References: <460358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460358/commits/594d5427b1676299c9ebd0957065a1b309bb600a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-using the same code across every nix installation helps consistency -
especially when dealing with security relevant aspects in the following
commits.
---
 .github/actions/install-nix/action.yml | 27 +++++++++++++++++++
 .github/workflows/build.yml            | 16 ++++-------
 .github/workflows/check.yml            | 13 ++++-----
 .github/workflows/eval.yml             | 30 +++++++++++++--------
 .github/workflows/lint.yml             | 37 +++++++++++++-------------
 5 files changed, 74 insertions(+), 49 deletions(-)
 create mode 100644 .github/actions/install-nix/action.yml

diff --git a/.github/actions/install-nix/action.yml b/.github/actions/install-nix/action.yml
new file mode 100644
index 000000000000..ce1edbf1654e
--- /dev/null
+++ b/.github/actions/install-nix/action.yml
@@ -0,0 +1,27 @@
+name: Install Nix
+
+description: 'Install and configure Nix and setup Cachix.'
+
+inputs:
+  cachix-name:
+    description: "Name of the cache on cachix to use. Defaults to nixpkgs-ci. Can be set in forks to allow pushing."
+    required: true
+  cachix-token:
+    description: "Cachix Auth Token to allow pushing."
+    required: true
+
+runs:
+  using: composite
+  steps:
+    - uses: cachix/install-nix-action@456688f15bc354bef6d396e4a35f4f89d40bf2b7 # v31
+      with:
+        # Sandbox is disabled on MacOS by default.
+        extra_nix_config: sandbox = true
+
+    - uses: cachix/cachix-action@0fc020193b5a1fa3ac4575aa3a7d3aa6a35435ad # v16
+      with:
+        # The nixpkgs-ci cache should not be trusted or used outside of Nixpkgs and its forks' CI.
+        name: ${{ inputs.cachix-name || 'nixpkgs-ci' }}
+        extraPullNames: nixpkgs-ci
+        authToken: ${{ inputs.cachix-token }}
+        pushFilter: '(-source$|-nixpkgs-tarball-|-single-chunk)'
diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 701ac0b80b92..51fd47179801 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -51,23 +51,17 @@ jobs:
         with:
           persist-credentials: false
           sparse-checkout: .github/actions
+
       - name: Checkout the merge commit
         uses: ./.github/actions/checkout
         with:
           merged-as-untrusted-at: ${{ inputs.mergedSha }}
 
-      - uses: cachix/install-nix-action@456688f15bc354bef6d396e4a35f4f89d40bf2b7 # v31
-        with:
-          # Sandbox is disabled on MacOS by default.
-          extra_nix_config: sandbox = true
-
-      - uses: cachix/cachix-action@0fc020193b5a1fa3ac4575aa3a7d3aa6a35435ad # v16
+      - name: Install Nix
+        uses: ./.github/actions/install-nix
         with:
-          # The nixpkgs-ci cache should not be trusted or used outside of Nixpkgs and its forks' CI.
-          name: ${{ vars.CACHIX_NAME || 'nixpkgs-ci' }}
-          extraPullNames: nixpkgs-ci
-          authToken: ${{ secrets.CACHIX_AUTH_TOKEN }}
-          pushFilter: '(-source$|-nixpkgs-tarball-)'
+          cachix-name: ${{ vars.CACHIX_NAME }}
+          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN }}
 
       - run: nix-env --install -f nixpkgs/untrusted-pinned -A nix-build-uncached
 
diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
index e317903c2f8d..deec96b1d1e6 100644
--- a/.github/workflows/check.yml
+++ b/.github/workflows/check.yml
@@ -76,21 +76,18 @@ jobs:
         with:
           persist-credentials: false
           sparse-checkout: .github/actions
+
       - name: Checkout merge and target commits
         uses: ./.github/actions/checkout
         with:
           merged-as-untrusted-at: ${{ inputs.mergedSha }}
           target-as-trusted-at: ${{ inputs.targetSha }}
 
-      - uses: cachix/install-nix-action@456688f15bc354bef6d396e4a35f4f89d40bf2b7 # v31
-
-      - uses: cachix/cachix-action@0fc020193b5a1fa3ac4575aa3a7d3aa6a35435ad # v16
+      - name: Install Nix
+        uses: ./.github/actions/install-nix
         with:
-          # The nixpkgs-ci cache should not be trusted or used outside of Nixpkgs and its forks' CI.
-          name: ${{ vars.CACHIX_NAME || 'nixpkgs-ci' }}
-          extraPullNames: nixpkgs-ci
-          authToken: ${{ secrets.CACHIX_AUTH_TOKEN }}
-          pushFilter: -source$
+          cachix-name: ${{ vars.CACHIX_NAME }}
+          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN }}
 
       - name: Build codeowners validator
         run: nix-build nixpkgs/trusted/ci --arg nixpkgs ./nixpkgs/trusted-pinned -A codeownersValidator
diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index ccd58fe1e9a9..c12dfcfd1aae 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -40,6 +40,7 @@ jobs:
           persist-credentials: false
           path: trusted
           sparse-checkout: |
+            .github/actions
             ci/supportedVersions.nix
 
       - name: Check out the PR at the test merge commit
@@ -52,7 +53,10 @@ jobs:
             ci/pinned.json
 
       - name: Install Nix
-        uses: cachix/install-nix-action@456688f15bc354bef6d396e4a35f4f89d40bf2b7 # v31
+        uses: ./.github/actions/install-nix
+        with:
+          cachix-name: ${{ vars.CACHIX_NAME }}
+          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN }}
 
       - name: Load supported versions
         id: versions
@@ -91,6 +95,7 @@ jobs:
         with:
           persist-credentials: false
           sparse-checkout: .github/actions
+
       - name: Check out the PR at merged and target commits
         uses: ./.github/actions/checkout
         with:
@@ -98,15 +103,10 @@ jobs:
           target-as-trusted-at: ${{ inputs.targetSha }}
 
       - name: Install Nix
-        uses: cachix/install-nix-action@456688f15bc354bef6d396e4a35f4f89d40bf2b7 # v31
-
-      - uses: cachix/cachix-action@0fc020193b5a1fa3ac4575aa3a7d3aa6a35435ad # v16
+        uses: ./.github/actions/install-nix
         with:
-          # The nixpkgs-ci cache should not be trusted or used outside of Nixpkgs and its forks' CI.
-          name: ${{ vars.CACHIX_NAME || 'nixpkgs-ci' }}
-          extraPullNames: nixpkgs-ci
-          authToken: ${{ secrets.CACHIX_AUTH_TOKEN }}
-          pushFilter: '(-source|-single-chunk)$'
+          cachix-name: ${{ vars.CACHIX_NAME }}
+          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN }}
 
       - name: Evaluate the ${{ matrix.system }} output paths at the merge commit
         env:
@@ -172,6 +172,7 @@ jobs:
         with:
           persist-credentials: false
           sparse-checkout: .github/actions
+
       - name: Check out the PR at the target commit
         uses: ./.github/actions/checkout
         with:
@@ -186,7 +187,10 @@ jobs:
           merge-multiple: true
 
       - name: Install Nix
-        uses: cachix/install-nix-action@456688f15bc354bef6d396e4a35f4f89d40bf2b7 # v31
+        uses: ./.github/actions/install-nix
+        with:
+          cachix-name: ${{ vars.CACHIX_NAME }}
+          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN }}
 
       - name: Combine all output paths and eval stats
         run: |
@@ -343,13 +347,17 @@ jobs:
         with:
           persist-credentials: false
           sparse-checkout: .github/actions
+
       - name: Checkout the merge commit
         uses: ./.github/actions/checkout
         with:
           merged-as-untrusted-at: ${{ inputs.mergedSha }}
 
       - name: Install Nix
-        uses: cachix/install-nix-action@456688f15bc354bef6d396e4a35f4f89d40bf2b7 # v31
+        uses: ./.github/actions/install-nix
+        with:
+          cachix-name: ${{ vars.CACHIX_NAME }}
+          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN }}
 
       - name: Run misc eval tasks in parallel
         run: |
diff --git a/.github/workflows/lint.yml b/.github/workflows/lint.yml
index 486dac20207c..eeb7bf68514b 100644
--- a/.github/workflows/lint.yml
+++ b/.github/workflows/lint.yml
@@ -28,15 +28,20 @@ jobs:
         with:
           persist-credentials: false
           sparse-checkout: .github/actions
+
       - name: Checkout the merge commit
         uses: ./.github/actions/checkout
         with:
           merged-as-untrusted-at: ${{ inputs.mergedSha }}
 
-      - uses: cachix/install-nix-action@456688f15bc354bef6d396e4a35f4f89d40bf2b7 # v31
+      - name: Install Nix
+        uses: ./.github/actions/install-nix
+        with:
+          cachix-name: ${{ vars.CACHIX_NAME }}
+          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN }}
 
-      # TODO: Figure out how to best enable caching for the treefmt job. Cachix won't work well,
-      # because the cache would be invalidated on every commit - treefmt checks every file.
+      # TODO: Figure out how to best enable caching for the treefmt job. Cachix doesn't work well,
+      # because the cache is invalidated on every commit - treefmt checks every file.
       # Maybe we can cache treefmt's eval-cache somehow.
 
       - name: Check that files are formatted
@@ -63,20 +68,17 @@ jobs:
         with:
           persist-credentials: false
           sparse-checkout: .github/actions
+
       - name: Checkout the merge commit
         uses: ./.github/actions/checkout
         with:
           merged-as-untrusted-at: ${{ inputs.mergedSha }}
 
-      - uses: cachix/install-nix-action@456688f15bc354bef6d396e4a35f4f89d40bf2b7 # v31
-
-      - uses: cachix/cachix-action@0fc020193b5a1fa3ac4575aa3a7d3aa6a35435ad # v16
+      - name: Install Nix
+        uses: ./.github/actions/install-nix
         with:
-          # The nixpkgs-ci cache should not be trusted or used outside of Nixpkgs and its forks' CI.
-          name: ${{ vars.CACHIX_NAME || 'nixpkgs-ci' }}
-          extraPullNames: nixpkgs-ci
-          authToken: ${{ secrets.CACHIX_AUTH_TOKEN }}
-          pushFilter: -source$
+          cachix-name: ${{ vars.CACHIX_NAME }}
+          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN }}
 
       - name: Parse all nix files
         run: |
@@ -91,21 +93,18 @@ jobs:
         with:
           persist-credentials: false
           sparse-checkout: .github/actions
+
       - name: Checkout merge and target commits
         uses: ./.github/actions/checkout
         with:
           merged-as-untrusted-at: ${{ inputs.mergedSha }}
           target-as-trusted-at: ${{ inputs.targetSha }}
 
-      - uses: cachix/install-nix-action@456688f15bc354bef6d396e4a35f4f89d40bf2b7 # v31
-
-      - uses: cachix/cachix-action@0fc020193b5a1fa3ac4575aa3a7d3aa6a35435ad # v16
+      - name: Install Nix
+        uses: ./.github/actions/install-nix
         with:
-          # The nixpkgs-ci cache should not be trusted or used outside of Nixpkgs and its forks' CI.
-          name: ${{ vars.CACHIX_NAME || 'nixpkgs-ci' }}
-          extraPullNames: nixpkgs-ci
-          authToken: ${{ secrets.CACHIX_AUTH_TOKEN }}
-          pushFilter: -source$
+          cachix-name: ${{ vars.CACHIX_NAME }}
+          cachix-token: ${{ secrets.CACHIX_AUTH_TOKEN }}
 
       - name: Running nixpkgs-vet
         env:
