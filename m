From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release.nix: move lib-tests into regular nixpkgs tests attrs set
Date: Mon, 15 Dec 2025 20:05:47 +0000
Message-ID: <471130.patch.a58d4838e780@nixpkgs.nixlore.dev>
In-Reply-To: <471130@nixpkgs.nixlore.dev>
References: <471130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471130/commits/a58d4838e780c54507f3dac096a07959cdf2b2b0
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this makes it get tested on all of our supported platforms
---
 pkgs/test/default.nix      | 2 ++
 pkgs/top-level/release.nix | 6 ++----
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 4c613135e977..23aa904649d5 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -219,6 +219,8 @@ in
     };
   };
 
+  lib-tests = import ../../lib/tests/release.nix { inherit pkgs; };
+
   pkgs-lib = recurseIntoAttrs (callPackage ../pkgs-lib/tests { });
 
   buildFHSEnv = recurseIntoAttrs (callPackages ./buildFHSEnv { });
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 0dbfa8b80938..2ff584588835 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -95,11 +95,10 @@ let
     "aarch64"
   ] (arch: elem "${arch}-darwin" supportedSystems);
 
-  nonPackageJobs = rec {
+  nonPackageJobs = {
     tarball = import ./make-tarball.nix {
       inherit
         pkgs
-        lib-tests
         nixpkgs
         officialRelease
         ;
@@ -111,7 +110,6 @@ let
 
     manual = pkgs.nixpkgs-manual.override { inherit nixpkgs; };
     metrics = import ./metrics.nix { inherit pkgs nixpkgs; };
-    lib-tests = import ../../lib/tests/release.nix { inherit pkgs; };
 
     darwin-tested =
       if supportDarwin.x86_64 || supportDarwin.aarch64 then
@@ -220,7 +218,7 @@ let
         jobs.release-checks
         jobs.metrics
         jobs.manual
-        jobs.lib-tests
+        jobs.tests.lib-tests.x86_64-linux
         jobs.tests.pkgs-lib.formats-tests.x86_64-linux
         jobs.stdenv.x86_64-linux
         jobs.cargo.x86_64-linux
