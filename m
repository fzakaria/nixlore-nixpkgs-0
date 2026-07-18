From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] R: move default withRecommendedPackages value into package file
Date: Sat, 18 Jul 2026 07:10:51 +0000
Message-ID: <543145.patch.cb246a649cfd@nixpkgs.nixlore.dev>
In-Reply-To: <543145@nixpkgs.nixlore.dev>
References: <543145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543145/commits/cb246a649cfd8187a3413dd878b71c2b5305d65c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/R/default.nix | 2 +-
 pkgs/top-level/all-packages.nix              | 5 +----
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
index ae24685dc1ee..64099defb95b 100644
--- a/pkgs/applications/science/math/R/default.nix
+++ b/pkgs/applications/science/math/R/default.nix
@@ -33,7 +33,7 @@
   lapack,
   curl,
   tzdata,
-  withRecommendedPackages ? true,
+  withRecommendedPackages ? false,
   enableStrictBarrier ? false,
   enableMemoryProfiling ? false,
   # R as of writing does not support outputting both .so and .a files; it outputs:
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9cdb5c6198cf..e6a328326105 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7129,10 +7129,7 @@ with pkgs;
 
   ### DEVELOPMENT / R MODULES
 
-  R = callPackage ../applications/science/math/R {
-    # TODO: split docs into a separate output
-    withRecommendedPackages = false;
-  };
+  R = callPackage ../applications/science/math/R { };
 
   rWrapper = callPackage ../development/r-modules/wrapper.nix {
     recommendedPackages = with rPackages; [
