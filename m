From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.xmobar: fix for znver3
Date: Mon, 22 Sep 2025 13:56:30 +0000
Message-ID: <445229.patch.f3ef84a6798d@nixpkgs.nixlore.dev>
In-Reply-To: <445229@nixpkgs.nixlore.dev>
References: <445229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445229/commits/f3ef84a6798d815b13a4011e08d701e1a62d93e5
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 +-
 pkgs/top-level/all-packages.nix                        | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 88fe314bdffc..f83f623dafbc 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1805,7 +1805,7 @@ builtins.intersectAttrs super {
     }))
   ];
 
-  xmobar = enableSeparateBinOutput super.xmobar;
+  xmobar = super.xmobar;
 
   # These test cases access the network
   hpack_0_38_1 = doDistribute (
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0aa6e787e188..833d6ff0bbf4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13411,7 +13411,7 @@ with pkgs;
 
   xpdf = libsForQt5.callPackage ../applications/misc/xpdf { };
 
-  xmobar = haskellPackages.xmobar.bin;
+  xmobar = haskellPackages.xmobar;
 
   xmonad-with-packages = callPackage ../applications/window-managers/xmonad/wrapper.nix {
     inherit (haskellPackages) ghcWithPackages;
