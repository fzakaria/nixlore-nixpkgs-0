From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ilmbase: drop
Date: Fri, 28 Aug 2026 18:01:27 +0000
Message-ID: <557460.patch.9c031c5fe3a0@nixpkgs.nixlore.dev>
In-Reply-To: <557460@nixpkgs.nixlore.dev>
References: <557460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557460/commits/9c031c5fe3a05ba3513b2d7f3781b21d40f2e199
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is associated with the long deprecated openexr 2.x, and has been
marked with knownVulnerabilties for a *long* time.
---
 pkgs/by-name/il/ilmbase/package.nix | 43 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/il/ilmbase/package.nix

diff --git a/pkgs/by-name/il/ilmbase/package.nix b/pkgs/by-name/il/ilmbase/package.nix
deleted file mode 100644
index 82f387fb0ec1..000000000000
--- a/pkgs/by-name/il/ilmbase/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildPackages,
-  cmake,
-  # explicitly depending on openexr_2 because ilmbase doesn't exist for v3
-  openexr_2,
-}:
-
-stdenv.mkDerivation {
-  pname = "ilmbase";
-  version = lib.getVersion openexr_2;
-
-  # the project no longer provides separate tarballs. We may even want to merge
-  # the ilmbase package into openexr in the future.
-  inherit (openexr_2) src patches;
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [ cmake ];
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-
-  # fails 1 out of 1 tests with
-  # "lt-ImathTest: testBoxAlgo.cpp:892: void {anonymous}::boxMatrixTransform(): Assertion `b21 == b2' failed"
-  # at least on i686. spooky!
-  doCheck = stdenv.hostPlatform.isx86_64;
-
-  preConfigure = ''
-    # Need to cd after patches for openexr patches to apply.
-    cd IlmBase
-  '';
-
-  meta = {
-    description = "Library for 2D/3D vectors and matrices and other mathematical objects, functions and data types for computer graphics";
-    homepage = "https://www.openexr.com/";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.all;
-    inherit (openexr_2.meta) knownVulnerabilities;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b6c48a68a69d..e1ebd074d89e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1147,6 +1147,7 @@ mapAliases {
   icu69 = throw "ICU 69 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2026-04-20
   igvm-tooling = throw "'igvm-tooling' has been removed as it is poorly maintained upstream and a dependency has been marked insecure."; # Added 2025-09-03
   ikos = throw "ikos has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
+  ilmbase = throw "'ilmbase' has been removed as it was unmaintained upstream and has several known vulnerabilities"; # Added 2026-08-28
   imagemagick6 = throw "'imagemagick6' was removed because it is outdated. Use 'imagemagick' instead."; # added 2026-02-27
   imagemagick6_light = throw "'imagemagick6_light' was removed because it is outdated. Use 'imagemagick_light' instead."; # added 2026-02-27
   imagemagick6Big = throw "'imagemagick6Big' was removed because it is outdated. Use 'imagemagickBig' instead."; # added 2026-02-27
