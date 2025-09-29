From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "haskellPackages.kmonad: mark as broken on darwin"
Date: Mon, 29 Sep 2025 10:33:38 +0000
Message-ID: <447134.patch.09c0832e17b8@nixpkgs.nixlore.dev>
In-Reply-To: <447134@nixpkgs.nixlore.dev>
References: <447134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447134/commits/09c0832e17b8d4f972452857f0e328354c6fb4cb
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit bee4fcb001334bf98cfe158e7a9b91e3adb78cf1.

Reason for revert: Seems like the build failures have been resolved in
the meantime (thanks ivy for the report).
---
 .../haskell-modules/configuration-hackage2nix/main.yaml      | 1 -
 .../configuration-hackage2nix/transitive-broken.yaml         | 5 -----
 pkgs/development/haskell-modules/hackage-packages.nix        | 2 --
 3 files changed, 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index bebe29afabe4..0f06aa577172 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -711,7 +711,6 @@ unsupported-platforms:
   iwlib:                                        [ platforms.darwin ]
   Jazzkell:                                     [ platforms.darwin ] # depends on Euterpea
   jsaddle-webkit2gtk:                           [ platforms.darwin ]
-  kmonad:                                       [ platforms.darwin ]
   Kulitta:                                      [ platforms.darwin ] # depends on Euterpea
   LambdaHack:                                   [ platforms.darwin ]
   libmodbus:                                    [ platforms.darwin ]
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 6c2b389503a2..41803d6cd10e 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -35,7 +35,6 @@ dont-distribute-packages:
  - AERN-RnToRm
  - AERN-RnToRm-Plot
  - aeson-native
- - aeson_1_5_6_0
  - affine
  - afis
  - afv
@@ -313,7 +312,6 @@ dont-distribute-packages:
  - boots-cloud
  - boots-web
  - borel
- - botan-low
  - both
  - bound-gen
  - BPS
@@ -1649,9 +1647,6 @@ dont-distribute-packages:
  - hsql-odbc
  - hsql-postgresql
  - hsql-sqlite3
- - hsqml-datamodel-vinyl
- - hsqml-demo-morris
- - hsqml-morris
  - hsreadability
  - hssourceinfo
  - hssqlppp-th
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 27b38ff129d6..06b7b99e5cd7 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -114355,7 +114355,6 @@ self: {
       ];
       description = "Low-level Botan bindings";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       maintainers = [ lib.maintainers.mikatammi ];
     }
   ) { };
@@ -401807,7 +401806,6 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Advanced keyboard remapping utility";
       license = lib.licenses.mit;
-      badPlatforms = lib.platforms.darwin;
       mainProgram = "kmonad";
       maintainers = [ lib.maintainers.slotThe ];
     }
