From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdi: fix cmake 4 compatibility
Date: Mon, 10 Nov 2025 14:49:00 +0000
Message-ID: <460368.patch.aa6234688049@nixpkgs.nixlore.dev>
In-Reply-To: <460368@nixpkgs.nixlore.dev>
References: <460368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460368/commits/aa62346880493afc282ec661a42ae294a68f5af2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/445447
---
 pkgs/by-name/pd/pdi/package.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pd/pdi/package.nix b/pkgs/by-name/pd/pdi/package.nix
index 359fed4846ef..56752e5486ae 100644
--- a/pkgs/by-name/pd/pdi/package.nix
+++ b/pkgs/by-name/pd/pdi/package.nix
@@ -41,12 +41,22 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-bbhsMbTVvG19vtkZyOiCRH168kCFk2ahSFc7davfXzo=";
   };
 
-  # Current hdf5 version in nixpkgs is 1.14.4.3 which is 4 numbers long and doesn't match the 3 number regex. :')
-  # Patch it to make it match a 4 number-long version.
-  postPatch = ''
-    substituteInPlace plugins/decl_hdf5/cmake/FindHDF5.cmake \
-      --replace-fail '"H5_VERSION[ \t]+\"([0-9]+\\.[0-9]+\\.[0-9]+)' '"H5_VERSION[ \t]+\"([0-9]+\\.[0-9]+\\.[0-9]+(\\.[0-9]+)*)'
-  '';
+  postPatch =
+    # Current hdf5 version in nixpkgs is 1.14.4.3 which is 4 numbers long and doesn't match the 3 number regex. :')
+    # Patch it to make it match a 4 number-long version.
+    ''
+      substituteInPlace plugins/decl_hdf5/cmake/FindHDF5.cmake \
+        --replace-fail '"H5_VERSION[ \t]+\"([0-9]+\\.[0-9]+\\.[0-9]+)' '"H5_VERSION[ \t]+\"([0-9]+\\.[0-9]+\\.[0-9]+(\\.[0-9]+)*)'
+    ''
+    # CMake 4 dropped support of versions lower than 3.5,
+    # versions lower than 3.10 are deprecated.
+    # "https://github.com/NixOS/nixpkgs/issues/445447"
+    + ''
+      substituteInPlace vendor/zpp-1.0.16/zpp/cmake/Zpp.cmake \
+        --replace-fail \
+          "cmake_minimum_required(VERSION 3.0)" \
+          "cmake_minimum_required(VERSION 3.10)"
+    '';
 
   nativeBuildInputs = [
     cmake
