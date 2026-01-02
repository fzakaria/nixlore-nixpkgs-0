From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] haskellPackages.hcoord: vendor patch from opened upstream
Date: Fri, 02 Jan 2026 22:16:03 +0000
Message-ID: <476389.patch.ec77d23d083f@nixpkgs.nixlore.dev>
In-Reply-To: <476389@nixpkgs.nixlore.dev>
References: <476389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476389/commits/ec77d23d083f88ecf0beea4e4c7ce0df436da812
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix    | 5 +----
 .../patches/permit-hunit-dependency-in-vresion-1-6.patch     | 0
 2 files changed, 1 insertion(+), 4 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/permit-hunit-dependency-in-vresion-1-6.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d3b012f0f3a2..03bb0c0e9b63 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1768,10 +1768,7 @@ with haskellLib;
   hcoord = overrideCabal (drv: {
     # Remove when https://github.com/danfran/hcoord/pull/8 is merged.
     patches = [
-      (fetchpatch {
-        url = "https://github.com/danfran/hcoord/pull/8/commits/762738b9e4284139f5c21f553667a9975bad688e.patch";
-        sha256 = "03r4jg9a6xh7w3jz3g4bs7ff35wa4rrmjgcggq51y0jc1sjqvhyz";
-      })
+      ./patches/permit-hunit-dependency-in-vresion-1-6.patch
     ];
     # Remove when https://github.com/danfran/hcoord/issues/9 is closed.
     doCheck = false;
diff --git a/pkgs/development/haskell-modules/patches/permit-hunit-dependency-in-vresion-1-6.patch b/pkgs/development/haskell-modules/patches/permit-hunit-dependency-in-vresion-1-6.patch
new file mode 100644
index 000000000000..e69de29bb2d1
