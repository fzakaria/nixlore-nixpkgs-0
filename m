From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/59] rocmPackages_10.hipsparselt: init at 10.1
Date: Tue, 27 Oct 2026 04:26:47 +0000
Message-ID: <579523.patch.648e24ce9c39@nixpkgs.nixlore.dev>
In-Reply-To: <579523@nixpkgs.nixlore.dev>
References: <579523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579523/commits/648e24ce9c39ed96ed5e432e74b497c5809f7eaf
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.hipsparselt copy from the previous commit to
ROCm 10.1 and add it to the rocmPackages_10 scope.

From "rocmPackages.hipsparselt: add hipblaslt device-library/stinkytofu
sources":

ROCm 10 hipsparselt configures hipBLASLt's CMakeLists (for rocisa),
which needs library/include/hipblaslt-version.h.in and
add_subdirectory's shared/stinkytofu. Extend the sparse checkout.

Revised during the split review:

Drop the stinkytofu clang-tidy workaround: therock-10.1 guards its
include(ClangTidy) with ENABLE_CLANG_TIDY. Drop the HOME override;
disabling the helper cache is enough, as hipBLASLt shows.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix        |  2 ++
 .../rocm-modules/10/hipsparselt/default.nix         | 13 ++++++++++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 0cbb030a9d7a..709e07e947f7 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -156,6 +156,8 @@ let
 
       hipblaslt = self.callPackage ./hipblaslt { };
 
+      hipsparselt = self.callPackage ./hipsparselt { };
+
       half = self.callPackage ./half { };
 
       # Even if config.rocmSupport is false we need rocmSupport true
diff --git a/pkgs/development/rocm-modules/10/hipsparselt/default.nix b/pkgs/development/rocm-modules/10/hipsparselt/default.nix
index 9cd7c710a6d6..297f261ce955 100644
--- a/pkgs/development/rocm-modules/10/hipsparselt/default.nix
+++ b/pkgs/development/rocm-modules/10/hipsparselt/default.nix
@@ -43,19 +43,23 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipsparselt${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  version = "10.1";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-Al/0yZPn/wqtBFQU1FcGoSquDMObk6HQ3D5sSh5biHg=";
+    tag = "therock-${finalAttrs.version}";
+    hash = "sha256-pJvsJv007YCXR4YiOq3qFWlcDFoGxwKovNSk0Mjxnes=";
     sparseCheckout = [
       "projects/hipsparselt"
       "projects/hipblaslt/tensilelite"
       "projects/hipblaslt/cmake"
       "projects/hipblaslt/device-library"
+      # hipBLASLt's CMakeLists, configured for rocisa, needs hipblaslt-version.h.in.
+      "projects/hipblaslt/library/include"
       "shared/origami"
+      # rocisa (tensilelite/rocisa/CMakeLists.txt) add_subdirectory's stinkytofu
+      "shared/stinkytofu"
     ];
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipsparselt";
@@ -64,6 +68,9 @@ stdenv.mkDerivation (finalAttrs: {
   env.ROCM_PATH = "${clr}";
   env.TENSILE_ROCM_ASSEMBLER_PATH = lib.getExe' clr "amdclang++";
   env.TENSILE_GEN_ASSEMBLY_TOOLCHAIN = lib.getExe' clr "amdclang++";
+  # The tensilelite helper cache defaults to the unwritable $HOME/.tensile.
+  env.TENSILE_DISABLE_HELPER_CACHE = "1";
+
   requiredSystemFeatures = [ "big-parallel" ];
 
   __structuredAttrs = true;
