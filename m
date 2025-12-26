From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/29] haskellPackages: mark transitively broken
Date: Fri, 26 Dec 2025 11:09:48 +0000
Message-ID: <474305.patch.e2040d694fe9@nixpkgs.nixlore.dev>
In-Reply-To: <474305@nixpkgs.nixlore.dev>
References: <474305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474305/commits/e2040d694fe9145ff2ddc78ec918f9b9f04c8b16
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run regenerate-hackage-packages.sh again.
---
 .../configuration-hackage2nix/transitive-broken.yaml   | 10 ++++++++--
 pkgs/development/haskell-modules/hackage-packages.nix  |  7 ++++++-
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 7f5885450b65..69c679665e9f 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -774,7 +774,7 @@ dont-distribute-packages:
  - distribution-plot
  - dixi
  - dl-fedora
- - dl-fedora_2_1_1
+ - dl-fedora_2_2
  - dmenu-pkill
  - dmenu-pmount
  - dmenu-search
@@ -903,6 +903,12 @@ dont-distribute-packages:
  - eventful-sql-common
  - eventful-sqlite
  - eventful-test-helpers
+ - eventium-core
+ - eventium-memory
+ - eventium-postgresql
+ - eventium-sql-common
+ - eventium-sqlite
+ - eventium-test-helpers
  - eventlog-live-otelcol
  - EventSocket
  - eventsource-geteventstore-store
@@ -1840,7 +1846,6 @@ dont-distribute-packages:
  - instrument-cloudwatch
  - integreat
  - intel-aes
- - intelli-monad
  - interpolatedstring-qq
  - interpolatedstring-qq-mwotton
  - intro-prelude
@@ -1987,6 +1992,7 @@ dont-distribute-packages:
  - knit-haskell
  - koji-install
  - koji-tool
+ - koji-tool_1_3_1
  - korfu
  - ks-test
  - kubernetes-client
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 3bf5e6969d6e..0227248a1e09 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -223330,6 +223330,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Core module for eventium";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -223373,6 +223374,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "In-memory implementations for eventium";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -223426,6 +223428,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Postgres implementations for eventium";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -223459,6 +223462,7 @@ self: {
       ];
       description = "Common library for SQL event stores";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -223513,6 +223517,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "SQLite implementations for eventium";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -223544,6 +223549,7 @@ self: {
       ];
       description = "Common module used for eventium tests";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -384819,7 +384825,6 @@ self: {
       ];
       description = "Type level prompt with LLMs via louter";
       license = lib.licensesSpdx."MIT";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
