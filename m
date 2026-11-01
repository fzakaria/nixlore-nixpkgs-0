From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fasm: use regular callPackage
Date: Sun, 01 Nov 2026 20:08:01 +0000
Message-ID: <581905.patch.d15228dee579@nixpkgs.nixlore.dev>
In-Reply-To: <581905@nixpkgs.nixlore.dev>
References: <581905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581905/commits/d15228dee579e5c83bca2e7ea350b366438b1287
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/fasm/default.nix | 11 +++++++----
 pkgs/top-level/all-packages.nix             |  4 +---
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/fasm/default.nix b/pkgs/development/compilers/fasm/default.nix
index 02776217b25a..e51392b0ca3e 100644
--- a/pkgs/development/compilers/fasm/default.nix
+++ b/pkgs/development/compilers/fasm/default.nix
@@ -1,11 +1,14 @@
 {
-  stdenv,
   lib,
-  fasm-bin,
-  isx86_64,
+  stdenv,
+  pkgsi686Linux,
+  isx86_64 ? stdenv.hostPlatform.isx86_64,
 }:
 
-stdenv.mkDerivation {
+let
+  inherit (pkgsi686Linux) fasm-bin;
+in
+pkgsi686Linux.stdenv.mkDerivation {
   inherit (fasm-bin) version src meta;
 
   pname = "fasm";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df1c057e89cb..f403a52e7acb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3029,9 +3029,7 @@ with pkgs;
 
   elmPackages = recurseIntoAttrs (callPackage ../development/compilers/elm { });
 
-  fasm = pkgsi686Linux.callPackage ../development/compilers/fasm {
-    inherit (stdenv.hostPlatform) isx86_64;
-  };
+  fasm = callPackage ../development/compilers/fasm { };
   filecheck = with python3Packages; toPythonApplication filecheck;
 
   flutterPackages-bin = recurseIntoAttrs (callPackage ../development/compilers/flutter { });
