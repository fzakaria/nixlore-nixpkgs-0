From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.large-hashable: re-enable on aarch64-linux
Date: Mon, 22 Sep 2025 00:36:18 +0000
Message-ID: <445101.patch.5dc692bae6ce@nixpkgs.nixlore.dev>
In-Reply-To: <445101@nixpkgs.nixlore.dev>
References: <445101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445101/commits/5dc692bae6ce969428ab08be62f0403bb27ac07f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix            | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 29abaea91b2f..bebe29afabe4 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -714,7 +714,6 @@ unsupported-platforms:
   kmonad:                                       [ platforms.darwin ]
   Kulitta:                                      [ platforms.darwin ] # depends on Euterpea
   LambdaHack:                                   [ platforms.darwin ]
-  large-hashable:                               [ aarch64-linux ] # https://github.com/factisresearch/large-hashable/issues/17
   libmodbus:                                    [ platforms.darwin ]
   libsystemd-journal:                           [ platforms.darwin ]
   libtelnet:                                    [ platforms.darwin ]
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index e14151c0e37f..27b38ff129d6 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -410306,7 +410306,6 @@ self: {
       benchmarkToolDepends = [ cpphs ];
       description = "Efficiently hash (large) Haskell values";
       license = lib.licenses.bsd3;
-      badPlatforms = [ "aarch64-linux" ];
       maintainers = [ lib.maintainers.sternenseemann ];
     }
   ) { };
