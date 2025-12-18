From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] puredata: cherry-pick patch to fix build with GCC 15
Date: Thu, 18 Dec 2025 07:13:22 +0000
Message-ID: <471911.patch.87ae4385b0ed@nixpkgs.nixlore.dev>
In-Reply-To: <471911@nixpkgs.nixlore.dev>
References: <471911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471911/commits/87ae4385b0ed862d297eca4d008054e8bb5ad145
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/puredata/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pu/puredata/package.nix b/pkgs/by-name/pu/puredata/package.nix
index 461da99484a9..54e04bba7ebb 100644
--- a/pkgs/by-name/pu/puredata/package.nix
+++ b/pkgs/by-name/pu/puredata/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   autoreconfHook,
   gettext,
   makeWrapper,
@@ -25,6 +26,12 @@ stdenv.mkDerivation rec {
   patches = [
     # expose error function used by dependents
     ./expose-error.patch
+
+    # Fix build with GCC 15
+    (fetchpatch {
+      url = "https://github.com/pure-data/pure-data/commit/95e4105bc1044cbbcbbbcc369480a77c298d7475.patch";
+      hash = "sha256-zFB9m8Nw80X9+a64Uft4tNRA4BHsVr8zxLqAof0jJEI=";
+    })
   ];
 
   nativeBuildInputs = [
