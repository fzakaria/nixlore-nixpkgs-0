From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] workflows: make cachix optional
Date: Mon, 01 Dec 2025 13:44:28 +0000
Message-ID: <466816.patch.82c4a1c7e740@nixpkgs.nixlore.dev>
In-Reply-To: <466816@nixpkgs.nixlore.dev>
References: <466816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466816/commits/82c4a1c7e740a97110e7bfa39854abad5f594a8b
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If cachix fails to install, we don't actually need to error out - we can
still continue at the cost of building stuff more than required. That's
better than erroring out, just because cachix has another hiccup,
especially for the Merge Queue.

(cherry picked from commit 807d304380dc092aed388996c8a69c61eb1adb1c)
---
 .github/workflows/build.yml | 1 +
 .github/workflows/check.yml | 1 +
 .github/workflows/eval.yml  | 1 +
 .github/workflows/lint.yml  | 2 ++
 4 files changed, 5 insertions(+)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 2050789b6718..1d3e035bfdc1 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -68,6 +68,7 @@ jobs:
           extra_nix_config: sandbox = true
 
       - uses: cachix/cachix-action@0fc020193b5a1fa3ac4575aa3a7d3aa6a35435ad # v16
+        continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
           name: ${{ vars.CACHIX_NAME || 'nixpkgs-gha' }}
diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
index 6d26cb9ed229..05cb9fca03f4 100644
--- a/.github/workflows/check.yml
+++ b/.github/workflows/check.yml
@@ -88,6 +88,7 @@ jobs:
       - uses: cachix/install-nix-action@7ec16f2c061ab07b235a7245e06ed46fe9a1cab6 # v31
 
       - uses: cachix/cachix-action@0fc020193b5a1fa3ac4575aa3a7d3aa6a35435ad # v16
+        continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
           name: ${{ vars.CACHIX_NAME || 'nixpkgs-gha' }}
diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 088ff13f4008..63144133467c 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -103,6 +103,7 @@ jobs:
         uses: cachix/install-nix-action@7ec16f2c061ab07b235a7245e06ed46fe9a1cab6 # v31
 
       - uses: cachix/cachix-action@0fc020193b5a1fa3ac4575aa3a7d3aa6a35435ad # v16
+        continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
           name: ${{ vars.CACHIX_NAME || 'nixpkgs-gha' }}
diff --git a/.github/workflows/lint.yml b/.github/workflows/lint.yml
index 29154eea1dba..d9de58a5f028 100644
--- a/.github/workflows/lint.yml
+++ b/.github/workflows/lint.yml
@@ -73,6 +73,7 @@ jobs:
       - uses: cachix/install-nix-action@7ec16f2c061ab07b235a7245e06ed46fe9a1cab6 # v31
 
       - uses: cachix/cachix-action@0fc020193b5a1fa3ac4575aa3a7d3aa6a35435ad # v16
+        continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
           name: ${{ vars.CACHIX_NAME || 'nixpkgs-gha' }}
@@ -102,6 +103,7 @@ jobs:
       - uses: cachix/install-nix-action@7ec16f2c061ab07b235a7245e06ed46fe9a1cab6 # v31
 
       - uses: cachix/cachix-action@0fc020193b5a1fa3ac4575aa3a7d3aa6a35435ad # v16
+        continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
           name: ${{ vars.CACHIX_NAME || 'nixpkgs-gha' }}
