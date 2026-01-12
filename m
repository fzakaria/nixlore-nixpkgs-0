From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] haskellPackages: regenerate package set based on current config
Date: Mon, 12 Jan 2026 08:28:16 +0000
Message-ID: <479279.patch.209665020d65@nixpkgs.nixlore.dev>
In-Reply-To: <479279@nixpkgs.nixlore.dev>
References: <479279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479279/commits/209665020d657856190e505722713f117bb8ec42
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../transitive-broken.yaml                    |  2 +-
 .../haskell-modules/hackage-packages.nix      | 32 +------------------
 2 files changed, 2 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 69c679665e9f..0bbef5aef745 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -1992,7 +1992,6 @@ dont-distribute-packages:
  - knit-haskell
  - koji-install
  - koji-tool
- - koji-tool_1_3_1
  - korfu
  - ks-test
  - kubernetes-client
@@ -3411,6 +3410,7 @@ dont-distribute-packages:
  - sydtest-amqp
  - sydtest-webdriver-screenshot
  - sydtest-webdriver-yesod
+ - sydtest-webdriver-yesod_0_0_1_0
  - sylvia
  - symantic-atom
  - symantic-http-demo
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index acefa9063747..e02a3be2bf69 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -55027,7 +55027,6 @@ self: {
       description = "Derivation of Aeson instances for GADTs";
       license = lib.licenses.bsd3;
       mainProgram = "readme";
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -76110,7 +76109,6 @@ self: {
       description = "Turn regular Haskell programs into Android Activities";
       license = lib.licenses.bsd3;
       hydraPlatforms = lib.platforms.none;
-      maintainers = [ lib.maintainers.alexfmpe ];
       broken = true;
     }
   ) { log = null; };
@@ -121905,7 +121903,6 @@ self: {
       ];
       description = "Aeson instances for ByteString, using base 64 encoding";
       license = lib.licensesSpdx."BSD-3-Clause";
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -145121,7 +145118,6 @@ self: {
       ];
       description = "Miscellaneous utilities for building and working with command line interfaces";
       license = lib.licenses.bsd3;
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -145159,7 +145155,6 @@ self: {
       ];
       description = "Bindings to the git command-line interface";
       license = lib.licenses.bsd3;
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -145193,7 +145188,6 @@ self: {
       ];
       description = "Bindings to the nix command-line interface";
       license = lib.licenses.bsd3;
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -161019,7 +161013,6 @@ self: {
       description = "Utility package for constraints";
       license = lib.licenses.bsd3;
       mainProgram = "readme";
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -188580,7 +188573,6 @@ self: {
       ];
       description = "Dependent finite maps (partial dependent products)";
       license = lib.licensesSpdx."BSD-3-Clause";
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -188610,7 +188602,6 @@ self: {
       ];
       description = "Dependent map that uses semigroup mappend";
       license = lib.licenses.bsd3;
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -188658,7 +188649,6 @@ self: {
       ];
       description = "Dependent sum type";
       license = lib.licenses.publicDomain;
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -188688,7 +188678,6 @@ self: {
       ];
       description = "JSON instances for DSum, DMap, and Some";
       license = lib.licenses.bsd3;
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -188724,7 +188713,6 @@ self: {
       ];
       description = "Template Haskell code to generate instances of classes in some package";
       license = lib.licenses.publicDomain;
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -252983,7 +252971,6 @@ self: {
       ];
       description = "Automatically spin up and spin down local daemons";
       license = lib.licenses.bsd3;
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -253027,7 +253014,6 @@ self: {
       ];
       description = "Manage PostgreSQL servers with gargoyle";
       license = lib.licenses.bsd3;
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -253059,7 +253045,6 @@ self: {
       ];
       description = "Connect to gargoyle-managed postgresql instances";
       license = lib.licenses.bsd3;
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -253095,7 +253080,6 @@ self: {
       ];
       description = "Manage PostgreSQL servers with gargoyle and nix";
       license = lib.licenses.bsd3;
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { inherit (pkgs) libpq; };
 
@@ -316942,7 +316926,6 @@ self: {
       description = "Library for checking for weak/compromised passwords";
       license = lib.licensesSpdx."BSD-3-Clause";
       mainProgram = "readme";
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -462460,7 +462443,6 @@ self: {
       ];
       description = "A monoidal map with the right group instance";
       license = lib.licensesSpdx."BSD-3-Clause";
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -484507,7 +484489,6 @@ self: {
       description = "Lightweight dependency management with Nix";
       license = lib.licenses.bsd3;
       mainProgram = "nix-thunk";
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -512917,7 +512898,6 @@ self: {
       ];
       description = "Data structures for describing changes to other data structures";
       license = lib.licenses.bsd3;
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -569901,7 +569881,6 @@ self: {
       ];
       description = "Higher-order Functional Reactive Programming";
       license = lib.licenses.bsd3;
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -570101,10 +570080,7 @@ self: {
       ];
       description = "Functional Reactive Web Apps with Reflex";
       license = lib.licenses.bsd3;
-      maintainers = [
-        lib.maintainers.alexfmpe
-        lib.maintainers.maralorn
-      ];
+      maintainers = [ lib.maintainers.maralorn ];
     }
   ) { };
 
@@ -570382,7 +570358,6 @@ self: {
       description = "Functional Reactive Web Apps with Reflex";
       license = lib.licenses.bsd3;
       hydraPlatforms = lib.platforms.none;
-      maintainers = [ lib.maintainers.alexfmpe ];
       broken = true;
     }
   ) { chrome-test-utils = null; };
@@ -570764,7 +570739,6 @@ self: {
       ];
       description = "Reflex FRP interface for watching files";
       license = lib.licenses.bsd3;
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -570820,7 +570794,6 @@ self: {
       description = "Interact with a GADT API in your reflex-dom application";
       license = lib.licenses.bsd3;
       mainProgram = "readme";
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -570875,7 +570848,6 @@ self: {
       license = lib.licensesSpdx."BSD-3-Clause";
       hydraPlatforms = lib.platforms.none;
       mainProgram = "readme";
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -721725,7 +721697,6 @@ self: {
       doHaddock = false;
       description = "Functor-parametric containers";
       license = lib.licenses.bsd3;
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
@@ -737181,7 +737152,6 @@ self: {
       ];
       description = "Determine the full path to an executable";
       license = lib.licenses.bsd3;
-      maintainers = [ lib.maintainers.alexfmpe ];
     }
   ) { };
 
