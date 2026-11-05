From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci: build release-checks during ci
Date: Thu, 05 Nov 2026 18:10:37 +0000
Message-ID: <583710.patch.9a8e15eea3ab@nixpkgs.nixlore.dev>
In-Reply-To: <583710@nixpkgs.nixlore.dev>
References: <583710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583710/commits/9a8e15eea3ab38599697820659fc971324c09362
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml |  8 ++++++--
 ci/default.nix              | 10 ++++++++++
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 07625428d553..ce15eb39fe8d 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -35,8 +35,8 @@ jobs:
         include:
           - runner: ubuntu-24.04
             system: x86_64-linux
-            builds: [shell, manual-nixos, lib-tests, lib-tests-lix, tarball]
-            desc: shell, docs, lib, lib-lix, tarball
+            builds: [shell, manual-nixos, lib-tests, lib-tests-lix, tarball, release-checks]
+            desc: shell, docs, lib, lib-lix, tarball, release-checks
           - runner: ubuntu-24.04-arm
             system: aarch64-linux
             builds: [shell, manual-nixos, manual-nixpkgs]
@@ -101,6 +101,10 @@ jobs:
         if: contains(matrix.builds, 'tarball') && !cancelled()
         run: nix-build-uncached nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A tarball
 
+      - name: Build release checks
+        if: contains(matrix.builds, 'release-checks') && !cancelled()
+        run: nix-build-uncached nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A release-checks
+
       - name: Upload NixOS manual
         if: |
           contains(matrix.builds, 'manual-nixos') && !cancelled() &&
diff --git a/ci/default.nix b/ci/default.nix
index cb5dee81b465..64c69c0d19bd 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -94,4 +94,14 @@ rec {
     inherit pkgs lib-tests;
     nix = pkgs.nixVersions.latest;
   };
+  release-checks = import ../pkgs/top-level/nixpkgs-basic-release-checks.nix {
+    inherit pkgs;
+    nixpkgs = {
+      outPath = pkgs.lib.cleanSource ../.;
+      revCount = 1234;
+      shortRev = "abcdef";
+      revision = "0000000000000000000000000000000000000000";
+    };
+    supportedSystems = [ system ];
+  };
 }
