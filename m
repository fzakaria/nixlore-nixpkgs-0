From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/61] rocmPackages_10.hipsparse: init at 10.1
Date: Tue, 27 Oct 2026 04:26:43 +0000
Message-ID: <579524.patch.89277f3e008c@nixpkgs.nixlore.dev>
In-Reply-To: <579524@nixpkgs.nixlore.dev>
References: <579524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579524/commits/89277f3e008c26ab33421d100e5ed8feb163914c
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.hipsparse copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope.

From the mass bump:
- hipblas, hipsparse: new find_package(Python3 REQUIRED) -> add python3.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix           | 2 ++
 pkgs/development/rocm-modules/10/hipsparse/default.nix | 9 ++++++---
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 568f502b69f2..62e738541711 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -123,6 +123,8 @@ let
 
       hipcub = self.callPackage ./hipcub { };
 
+      hipsparse = self.callPackage ./hipsparse { };
+
       hipfft = self.callPackage ./hipfft { };
 
       tensile = pyPackages.callPackage ./tensile {
diff --git a/pkgs/development/rocm-modules/10/hipsparse/default.nix b/pkgs/development/rocm-modules/10/hipsparse/default.nix
index 7057fb8ceb5b..c26c9b742c8d 100644
--- a/pkgs/development/rocm-modules/10/hipsparse/default.nix
+++ b/pkgs/development/rocm-modules/10/hipsparse/default.nix
@@ -5,6 +5,7 @@
   rocmUpdateScript,
   cmake,
   rocm-cmake,
+  python3,
   rocsparse,
   clr,
   gfortran,
@@ -19,7 +20,7 @@
 # This can also use cuSPARSE as a backend instead of rocSPARSE
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipsparse";
-  version = "7.2.4";
+  version = "10.1";
 
   outputs = [
     "out"
@@ -34,18 +35,20 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/hipsparse"
       "shared"
     ];
-    hash = "sha256-E1chG+giFtf02fjutoV4yM2XvrQKjgXRSvxs0NBBkvI=";
+    hash = "sha256-kvDzX1SnvumRgj+Va+zFPbU93dZttIE/ovL4BPG2Xi0=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipsparse";
 
   nativeBuildInputs = [
     cmake
     rocm-cmake
+    # CMakeLists.txt does find_package(Python3 REQUIRED)
+    python3
     clr
     gfortran
   ];
