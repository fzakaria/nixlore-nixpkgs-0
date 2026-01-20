From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci: Don't run non-reproducible doc urls check
Date: Tue, 20 Jan 2026 20:03:27 +0000
Message-ID: <482056.patch.dafe09ac828e@nixpkgs.nixlore.dev>
In-Reply-To: <482056@nixpkgs.nixlore.dev>
References: <482056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482056/commits/dafe09ac828e2989c5726854c9258bf32d6baaf7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Causes non-reproducible CI failures: https://github.com/NixOS/nixpkgs/actions/runs/21102527291/job/60688698991?pr=480436

(cherry picked from commit 91ff1ffa45841cc2c6a9f942593a03844f45531d)
---
 .github/workflows/build.yml | 8 ++------
 ci/default.nix              | 1 -
 doc/doc-support/package.nix | 1 +
 3 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 5720aff8e36c..f199d849ac01 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -41,7 +41,7 @@ jobs:
           - runner: ubuntu-24.04-arm
             name: aarch64-linux
             systems: aarch64-linux
-            builds: [shell, manual-nixos, manual-nixpkgs, manual-nixpkgs-tests]
+            builds: [shell, manual-nixos, manual-nixpkgs]
             desc: shell, docs
           - runner: macos-14
             name: darwin
@@ -90,11 +90,7 @@ jobs:
 
       - name: Build Nixpkgs manual
         if: contains(matrix.builds, 'manual-nixpkgs') && !cancelled()
-        run: nix-build-uncached nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A manual-nixpkgs -A manual-nixpkgs-tests
-
-      - name: Build Nixpkgs manual tests
-        if: contains(matrix.builds, 'manual-nixpkgs-tests') && !cancelled()
-        run: nix-build-uncached nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A manual-nixpkgs-tests
+        run: nix-build-uncached nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A manual-nixpkgs
 
       - name: Build lib tests
         if: contains(matrix.builds, 'lib-tests') && !cancelled()
diff --git a/ci/default.nix b/ci/default.nix
index 73c05a3529f5..5c4b5034b8f8 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -172,7 +172,6 @@ rec {
   lib-tests = import ../lib/tests/release.nix { inherit pkgs; };
   manual-nixos = (import ../nixos/release.nix { }).manual.${system} or null;
   manual-nixpkgs = (import ../doc { inherit pkgs; });
-  manual-nixpkgs-tests = (import ../doc { inherit pkgs; }).tests;
   nixpkgs-vet = pkgs.callPackage ./nixpkgs-vet.nix {
     nix = pkgs.nixVersions.latest;
   };
diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index 18830462b870..0b4f20156793 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -168,6 +168,7 @@ stdenvNoCC.mkDerivation (
         };
 
       tests = {
+        # Don't run this in CI because it's not reproducible
         manpage-urls = callPackage ../tests/manpage-urls.nix { };
       };
     };
