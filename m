From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] haskellPackages.cachix*: stop passing removed memory argument
Date: Sat, 21 Nov 2026 12:31:26 +0000
Message-ID: <591265.patch.427c8dac4f41@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/427c8dac4f41122e1f979467949cc4ace1ccef1f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 832b9bb2f9c9..cb1e628e4b1b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3641,7 +3641,6 @@ with haskellLib;
         inherit version;
         src = src + "/cachix-api";
       })
-      (drv: drv.override { memory = self.ram; })
       (appendPatches [ ./patches/cachix-api-crypton-1.1-and-ram.patch ])
     ];
 
@@ -3657,7 +3656,6 @@ with haskellLib;
           nix = self.hercules-ci-cnix-store.nixPackage;
           hnix-store-core = self.hnix-store-core_0_8_0_0;
           hnix-store-nar = self.hnix-store-nar;
-          memory = self.ram;
         }
       )
       (appendPatches [ ./patches/cachix-crypton-1.1-and-ram.patch ])
