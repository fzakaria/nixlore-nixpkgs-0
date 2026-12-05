From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.nix-serve-ng: add libcpuid to pkg-configDepends
Date: Sat, 05 Dec 2026 10:12:44 +0000
Message-ID: <597872.patch.9bc0f2d97cc1@nixpkgs.nixlore.dev>
In-Reply-To: <597872@nixpkgs.nixlore.dev>
References: <597872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597872/commits/9bc0f2d97cc1c8e138551d91cf2ef69e8bc61a39
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the switch to Lix the package fails to build on aarch64-linux due
to missing libcpuid dependency.

Hydra failure: https://hydra.nixos.org/build/355487989

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/development/haskell-modules/configuration-nix.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index b606179c1604..3321efb471a3 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -573,7 +573,10 @@ builtins.intersectAttrs super {
 
     (overrideCabal (old: {
       # Doesn't declare boost dependency
-      pkg-configDepends = (old.pkg-configDepends or [ ]) ++ [ pkgs.boost.dev ];
+      pkg-configDepends = (old.pkg-configDepends or [ ]) ++ [
+        pkgs.boost.dev
+        pkgs.libcpuid.dev
+      ];
 
       passthru = old.passthru or { } // {
         tests.lix = pkgs.lixPackageSets.stable.nix-serve-ng;
