From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] vigra: move args out of top-level
Date: Wed, 22 Jul 2026 18:47:48 +0000
Message-ID: <544639.patch.bfdfcd493c95@nixpkgs.nixlore.dev>
In-Reply-To: <544639@nixpkgs.nixlore.dev>
References: <544639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544639/commits/bfdfcd493c95e86298b11b7ba32a4d054ba0b63c
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d0fd6f83bbd6b5f23899dbfd3ab9226741d3965b)
---
 pkgs/development/libraries/vigra/default.nix | 5 ++++-
 pkgs/top-level/all-packages.nix              | 4 +---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/vigra/default.nix b/pkgs/development/libraries/vigra/default.nix
index 14760defa896..0ecdf55075c5 100644
--- a/pkgs/development/libraries/vigra/default.nix
+++ b/pkgs/development/libraries/vigra/default.nix
@@ -32,11 +32,14 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ cmake ];
+
   buildInputs = [
     boost
     fftw
     fftwSinglePrec
-    hdf5
+    (hdf5.override {
+      apiVersion = "v110";
+    })
     libjpeg
     libpng
     libtiff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3eb0e538a622..7d91d1df9a8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7145,9 +7145,7 @@ with pkgs;
     inherit (llvmPackages) openmp;
   };
 
-  vigra = callPackage ../development/libraries/vigra {
-    hdf5 = hdf5.override { apiVersion = "v110"; };
-  };
+  vigra = callPackage ../development/libraries/vigra { };
 
   vte-gtk4 = vte.override {
     gtkVersion = "4";
