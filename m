From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] haskellPackages.HFuse: mark broken due to fuse2 removal
Date: Sun, 25 Oct 2026 14:53:27 +0000
Message-ID: <578828.patch.8606cfe94190@nixpkgs.nixlore.dev>
In-Reply-To: <578828@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828/commits/8606cfe94190dbbae9032e437033db701df7e3dc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/broken.yaml        | 1 +
 pkgs/development/haskell-modules/hackage-packages.nix            | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index a0e6893938f2..0d9646e8727c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2759,6 +2759,7 @@ broken-packages:
   - hF2 # failure in job https://hydra.nixos.org/build/233208978 at 2023-09-02
   - hfann # failure in job https://hydra.nixos.org/build/233198657 at 2023-09-02
   - HFitUI # failure in job https://hydra.nixos.org/build/233218009 at 2023-09-02
+  - HFuse # fuse2 removal https://github.com/NixOS/nixpkgs/issues/526161
   - hfmt # failure in job https://hydra.nixos.org/build/233246648 at 2023-09-02
   - hfoil # failure in job https://hydra.nixos.org/build/234467169 at 2023-09-13
   - hfov # failure in job https://hydra.nixos.org/build/233227082 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 7464813ddf49..28ea578a2049 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -18023,6 +18023,7 @@ self: {
       description = "HFuse is a binding for the Linux FUSE library";
       license = lib.licenses.bsd3;
       platforms = lib.platforms.linux;
+      broken = true;
     }
   ) { inherit (pkgs) fuse; };
 
