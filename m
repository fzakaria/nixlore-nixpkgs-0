From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.{smtlib-backends-tests,smtlib-backends-process,liquid-fixpoint}: unbreak
Date: Sun, 28 Sep 2025 21:38:16 +0000
Message-ID: <447010.patch.a03efeabd33a@nixpkgs.nixlore.dev>
In-Reply-To: <447010@nixpkgs.nixlore.dev>
References: <447010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447010/commits/a03efeabd33a086946dfa7e5cd7d8fb37e37bd17
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unbreak these three packages: one by updating to an unstable version,
and two by other overrides.
---
 .../haskell-modules/configuration-common.nix  | 35 +++++++++++++++++++
 .../configuration-hackage2nix/broken.yaml     |  3 --
 .../transitive-broken.yaml                    |  2 --
 .../haskell-modules/hackage-packages.nix      |  8 -----
 4 files changed, 35 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 0886a68deaa4..afca1e9e4934 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1487,6 +1487,41 @@ with haskellLib;
 
   gargoyle-postgresql-nix = addBuildTool [ pkgs.postgresql ] super.gargoyle-postgresql-nix;
 
+  # Fix build with tasty >= 1.5
+  smtlib-backends-tests = overrideSrc {
+    version = "0.3-unstable-2025-08-13";
+    src = pkgs.fetchFromGitHub {
+      owner = "tweag";
+      repo = "smtlib-backends";
+      rev = "5191edfdf496140751ae969f0b56912563016237";
+      hash = "sha256-EuUh8O2KDJR3C9cW5GdivKt8c1qLeHV9y0MCkoWdJBI=";
+      rootDir = "smtlib-backends-tests";
+    };
+  } super.smtlib-backends-tests;
+
+  # Fix build: z3 is used in tests.
+  smtlib-backends-process = addTestToolDepends [ pkgs.z3 ] super.smtlib-backends-process;
+
+  # Fix build
+  liquid-fixpoint = overrideCabal (drv: {
+    # Fix "/bin/sh: fixpoint: not found" during tests
+    preCheck = (drv.preCheck or "") + ''
+      export PATH="$PWD/dist/build/fixpoint:$PATH"
+    '';
+    testFlags = (drv.testFlags or [ ]) ++ [
+      # Both tests cause  'crash: SMTLIB2 respSat = Error "Logic restricted in
+      # safe mode. Cannot handle assertion with term of kind STORE_ALL in this
+      # configuration. Try --arrays-exp."'
+      "-p"
+      "!/cvc5-pos.maps.fq/ && !/cvc5-pos.maps02.fq/"
+    ];
+    # Both used in tests
+    testToolDepends = drv.testToolDepends or [ ] ++ [
+      pkgs.cvc5
+      pkgs.z3
+    ];
+  }) super.liquid-fixpoint;
+
   # PortMidi needs an environment variable to have ALSA find its plugins:
   # https://github.com/NixOS/nixpkgs/issues/6860
   PortMidi = overrideCabal (drv: {
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 596ba0796b47..58387be7942d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -3630,7 +3630,6 @@ broken-packages:
   - lio-simple # failure in job https://hydra.nixos.org/build/233200711 at 2023-09-02
   - lipsum-gen # failure in job https://hydra.nixos.org/build/233233734 at 2023-09-02
   - liquid # failure in job https://hydra.nixos.org/build/233255883 at 2023-09-02
-  - liquid-fixpoint # failure in job https://hydra.nixos.org/build/233213637 at 2023-09-02
   - liquidhaskell-cabal # failure in job https://hydra.nixos.org/build/233249946 at 2023-09-02
   - Liquorice # failure in job https://hydra.nixos.org/build/233193923 at 2023-09-02
   - list-mux # failure in job https://hydra.nixos.org/build/233206407 at 2023-09-02
@@ -5626,8 +5625,6 @@ broken-packages:
   - smsaero # failure in job https://hydra.nixos.org/build/233215880 at 2023-09-02
   - smt-lib # failure in job https://hydra.nixos.org/build/233208443 at 2023-09-02
   - SmtLib # failure in job https://hydra.nixos.org/build/233213271 at 2023-09-02
-  - smtlib-backends-process # failure in job https://hydra.nixos.org/build/233209223 at 2023-09-02
-  - smtlib-backends-tests # failure in job https://hydra.nixos.org/build/295097081 at 2025-04-22
   - smtlib2 # failure in job https://hydra.nixos.org/build/233251831 at 2023-09-02
   - smtp-mail-ng # failure in job https://hydra.nixos.org/build/233220094 at 2023-09-02
   - SMTPClient # failure in job https://hydra.nixos.org/build/233247599 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 41803d6cd10e..f4fc836acb2e 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -1384,7 +1384,6 @@ dont-distribute-packages:
  - haskus-web
  - haslo
  - hasloGUI
- - hasmtlib
  - hasql-postgres
  - hasql-postgres-options
  - hasql-queue
@@ -3183,7 +3182,6 @@ dont-distribute-packages:
  - smith-client
  - Smooth
  - smt
- - smtlib-backends-z3
  - smtlib2-debug
  - smtlib2-pipe
  - smtlib2-quickcheck
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 06b7b99e5cd7..aacd89fae9c9 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -311265,7 +311265,6 @@ self: {
       ];
       description = "A monad for interfacing with external SMT solvers";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -422692,9 +422691,7 @@ self: {
       ];
       description = "Predicate Abstraction-based Horn-Clause/Implication Constraint Solver";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "fixpoint";
-      broken = true;
     }
   ) { };
 
@@ -618739,8 +618736,6 @@ self: {
       ];
       description = "An SMT-LIB backend running solvers as external processes";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -618766,8 +618761,6 @@ self: {
       ];
       description = "Testing SMT-LIB backends";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -618810,7 +618803,6 @@ self: {
           ];
           description = "An SMT-LIB backend implemented using Z3's C API";
           license = lib.licenses.mit;
-          hydraPlatforms = lib.platforms.none;
         }
       )
       {
