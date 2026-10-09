From: "Akshay Mankar" <axeman@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-packages.ede: disable tests
Date: Fri, 09 Oct 2026 10:41:52 +0000
Message-ID: <572089.patch.39034cc15bd4@nixpkgs.nixlore.dev>
In-Reply-To: <572089@nixpkgs.nixlore.dev>
References: <572089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572089/commits/39034cc15bd4baa7a82901d86a73d53583c2d134
X-GitHub-Login: akshaymankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix     | 3 +++
 .../haskell-modules/configuration-hackage2nix/broken.yaml     | 1 -
 .../configuration-hackage2nix/transitive-broken.yaml          | 2 --
 pkgs/development/haskell-modules/hackage-packages.nix         | 4 ----
 4 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 32830fb76635..6f836de99772 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1755,6 +1755,9 @@ with haskellLib;
   # Avoids infinite recursion
   hspec-core = dontCheck super.hspec-core;
 
+  # https://github.com/brendanhay/ede/pull/61
+  ede = dontCheck super.ede;
+
   update-nix-fetchgit =
     let
       # Deps are required during the build for testing and also during execution,
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 5f6278b83fc2..c33bb7bdf31b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -1540,7 +1540,6 @@ broken-packages:
   - ecta-plugin # failure in job https://hydra.nixos.org/build/233224764 at 2023-09-02
   - ecu # failure in job https://hydra.nixos.org/build/233230797 at 2023-09-02
   - eddie # failure in job https://hydra.nixos.org/build/233254499 at 2023-09-02
-  - ede # failure in job https://hydra.nixos.org/build/233207345 at 2023-09-02
   - edenmodules # failure in job https://hydra.nixos.org/build/233255833 at 2023-09-02
   - edf # failure in job https://hydra.nixos.org/build/233257484 at 2023-09-02
   - edis # failure in job https://hydra.nixos.org/build/233258962 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index eca745a228f9..db9c27e49bd5 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -3133,7 +3133,6 @@ dont-distribute-packages:
  - servant-client-namedargs
  - servant-csharp
  - servant-db-postgresql
- - servant-ede
  - servant-examples
  - servant-js
  - servant-matrix-param
@@ -3325,7 +3324,6 @@ dont-distribute-packages:
  - sql-simple-pool
  - sql-simple-postgresql
  - sql-simple-sqlite
- - sqlc-hs
  - sqlcli-odbc
  - sqlite-simple-interpolate
  - sqlite-simple-typed
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 5999772bc763..696564d556ef 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -215950,9 +215950,7 @@ self: {
       ];
       description = "Templating language with similar syntax and features to Liquid or Jinja2";
       license = lib.meta.getLicenseFromSpdxId "MPL-2.0";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "ede";
-      broken = true;
     }
   ) { };
 
@@ -625517,7 +625515,6 @@ self: {
       ];
       description = "Combinators for rendering EDE templates in servant web applications";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -659544,7 +659541,6 @@ self: {
       doHaddock = false;
       description = "Generate type-safe Haskell code from SQL via https://github.com/sqlc-dev/sqlc.";
       license = lib.meta.getLicenseFromSpdxId "Apache-2.0";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "sqlc-hs";
     }
   ) { };
