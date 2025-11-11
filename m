From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/51] haskellPackages.duckdb-ffi: mark as broken
Date: Tue, 11 Nov 2025 09:59:47 +0000
Message-ID: <460624.patch.0ecf9024b78c@nixpkgs.nixlore.dev>
In-Reply-To: <460624@nixpkgs.nixlore.dev>
References: <460624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460624/commits/0ecf9024b78cea449e2a2ada83fc10b919d3eb02
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've decided to wait on upstream feedback on
https://github.com/Tritlo/duckdb-haskell/issues/2 before trying to get
it to build again.

(cherry picked from commit 3c9a1a34c8e0229fc542c43497cb4423778b3c56)
---
 .../haskell-modules/configuration-hackage2nix/broken.yaml      | 1 +
 .../configuration-hackage2nix/transitive-broken.yaml           | 1 +
 pkgs/development/haskell-modules/hackage-packages.nix          | 3 +++
 3 files changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 9ce84609b518..1bab28281090 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -1508,6 +1508,7 @@ broken-packages:
   - dtw # failure in job https://hydra.nixos.org/build/233198932 at 2023-09-02
   - dual # failure in job https://hydra.nixos.org/build/252724683 at 2024-03-16
   - dualizer # failure in job https://hydra.nixos.org/build/233237592 at 2023-09-02
+  - duckdb-ffi # failure in job https://hydra.nixos.org/build/311300709, https://github.com/Tritlo/duckdb-haskell/issues/2
   - duckling # failure in job https://hydra.nixos.org/build/233247880 at 2023-09-02
   - duet # failure in job https://hydra.nixos.org/build/233219004 at 2023-09-02
   - dump-core # failure in job https://hydra.nixos.org/build/233244428 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 291a82523ce9..b03d66e0fbe4 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -810,6 +810,7 @@ dont-distribute-packages:
  - dsmc-tools
  - DSTM
  - dtd
+ - duckdb-simple
  - Dust
  - Dust-crypto
  - Dust-tools
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index b3b5f4c230c2..85cb7460a388 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -205093,6 +205093,8 @@ self: {
       ];
       description = "Haskell FFI bindings for DuckDB";
       license = lib.licensesSpdx."MPL-2.0";
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { inherit (pkgs) duckdb; };
 
@@ -205176,6 +205178,7 @@ self: {
       ];
       description = "Haskell FFI bindings for DuckDB";
       license = lib.licensesSpdx."MPL-2.0";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
