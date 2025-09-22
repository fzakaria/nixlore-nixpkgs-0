From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] haskellPackages.haxl: work around broken Setup.hs
Date: Mon, 22 Sep 2025 12:34:02 +0000
Message-ID: <445213.patch.17e7702cea25@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213/commits/17e7702cea255a2c218a6c8359fad293877dd467
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs.codd depends on this package which wasn't previously apparent since
it is not part of our haskell-updates jobset.
---
 .../haskell-modules/configuration-common.nix        | 13 ++++++++++++-
 .../configuration-hackage2nix/broken.yaml           |  1 -
 .../transitive-broken.yaml                          |  6 ------
 .../haskell-modules/hackage-packages.nix            |  8 --------
 pkgs/top-level/release-haskell.nix                  |  3 ++-
 5 files changed, 14 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index dc8b2773dcfe..d5ef796e5983 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -911,6 +911,18 @@ with haskellLib;
   # https://github.com/ekmett/structures/issues/3
   structures = dontCheck super.structures;
 
+  # ships broken Setup.hs https://github.com/facebook/Haxl/issues/165
+  # https://github.com/facebook/Haxl/pull/164
+  haxl = overrideCabal (drv: {
+    postPatch = ''
+      ${drv.postPatch or ""}
+      rm Setup.hs
+    '';
+    # non-deterministic failure https://github.com/facebook/Haxl/issues/85
+    # doesn't compile with text-2.1.2 in <2.5.1.2
+    doCheck = false;
+  }) super.haxl;
+
   # Disable test suites to fix the build.
   acme-year = dontCheck super.acme-year; # http://hydra.cryp.to/build/497858/log/raw
   aeson-lens = dontCheck super.aeson-lens; # http://hydra.cryp.to/build/496769/log/raw
@@ -953,7 +965,6 @@ with haskellLib;
   hadoop-formats = dontCheck super.hadoop-formats;
   hashed-storage = dontCheck super.hashed-storage;
   hashring = dontCheck super.hashring;
-  haxl = dontCheck super.haxl; # non-deterministic failure https://github.com/facebook/Haxl/issues/85
   haxl-facebook = dontCheck super.haxl-facebook; # needs facebook credentials for testing
   hdbi-postgresql = dontCheck super.hdbi-postgresql;
   hedis = dontCheck super.hedis;
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 2f1bff24722b..310a9ceec6c0 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2629,7 +2629,6 @@ broken-packages:
   - haven # failure in job https://hydra.nixos.org/build/233216806 at 2023-09-02
   - haverer # failure in job https://hydra.nixos.org/build/233210491 at 2023-09-02
   - hax # failure in job https://hydra.nixos.org/build/233212147 at 2023-09-02
-  - haxl # failure in job https://hydra.nixos.org/build/233243740 at 2023-09-02
   - haxparse # failure in job https://hydra.nixos.org/build/233205900 at 2023-09-02
   - haxr-th # failure in job https://hydra.nixos.org/build/233250109 at 2023-09-02
   - hayland # failure in job https://hydra.nixos.org/build/233201482 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index e5bdcb6107cd..0eee4e13c48c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -480,7 +480,6 @@ dont-distribute-packages:
  - cless
  - cleveland
  - click-clack
- - clickhouse-haskell
  - clifford
  - clippings
  - cloud-haskell
@@ -1441,8 +1440,6 @@ dont-distribute-packages:
  - HaVSA
  - hawitter
  - Hawk
- - haxl-amazonka
- - haxl-facebook
  - haxy
  - Hayoo
  - hback
@@ -2887,7 +2884,6 @@ dont-distribute-packages:
  - reddit
  - redHandlers
  - redis-io
- - rediscaching-haxl
  - refh
  - reflex-animation
  - reflex-backend-wai
@@ -3080,7 +3076,6 @@ dont-distribute-packages:
  - scotty-fay
  - scotty-form
  - scotty-hastache
- - scotty-haxl
  - scotty-params-parser
  - scp-streams
  - scrabble-bot
@@ -3139,7 +3134,6 @@ dont-distribute-packages:
  - servant-db-postgresql
  - servant-ede
  - servant-examples
- - servant-haxl-client
  - servant-js
  - servant-matrix-param
  - servant-oauth2
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 687a0e3d4547..adf59bd7f522 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -144020,7 +144020,6 @@ self: {
       ];
       description = "A Haskell library as database client for Clickhouse";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -313248,8 +313247,6 @@ self: {
       ];
       description = "A Haskell library for efficient, concurrent, and concise data access";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -313281,7 +313278,6 @@ self: {
       ];
       description = "Haxl data source for accessing AWS services through amazonka";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -313345,7 +313341,6 @@ self: {
       ];
       description = "An example Haxl data source for accessing the Facebook Graph API";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -562482,7 +562477,6 @@ self: {
       ];
       description = "Combine redis caching and haxl";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -589719,7 +589713,6 @@ self: {
       ];
       description = "Combine scotty and haxl";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -598790,7 +598783,6 @@ self: {
       ];
       description = "automatical derivation of querying functions for servant webservices";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 1f3d4be32d0c..4e9b3558d5f6 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -256,9 +256,10 @@ let
         cachix
         # carp broken on 2024-04-09
         changelog-d
-        cornelis
         cedille
         client-ip-echo
+        cornelis
+        codd
         darcs
         dconf2nix
         dhall
