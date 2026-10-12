From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.exllamav3: 1.5.4 -> 1.6.2
Date: Mon, 12 Oct 2026 10:13:21 +0000
Message-ID: <573140.patch.c7f66158e3a3@nixpkgs.nixlore.dev>
In-Reply-To: <573140@nixpkgs.nixlore.dev>
References: <573140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573140/commits/c7f66158e3a39f64c155264aa90d7b8332b98d65
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/exllamav3/default.nix      | 38 ++++++++++++++-----
 1 file changed, 28 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/exllamav3/default.nix b/pkgs/development/python-modules/exllamav3/default.nix
index 09c46b21784b..6d2f7fca74eb 100644
--- a/pkgs/development/python-modules/exllamav3/default.nix
+++ b/pkgs/development/python-modules/exllamav3/default.nix
@@ -12,6 +12,7 @@
   ninja,
   numpy,
   pillow,
+  pybind11,
   pydantic,
   pyyaml,
   rich,
@@ -33,17 +34,25 @@ let
     "10.0"
     "12.0"
   ];
+
+  # https://github.com/turboderp-org/exllamav3/blob/master/.github/workflows/build.yml#L77
+  # Only consumer RDNA cards are supported
+  rocmGpuTargets = lib.filter (lib.hasPrefix "gfx1") (lib.splitString ";" torch.gpuTargetString);
+
+  inherit (torch) rocmPackages;
+
+  stdenv = if torch.rocmSupport then rocmPackages.stdenv else torch.stdenv;
 in
-buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
+buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   pname = "exllamav3";
-  version = "1.5.4";
+  version = "1.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "turboderp-org";
     repo = "exllamav3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0oHiNJkMhWPM0+FQIGJ5SBiiqtJkn9okRlmyjtaL3t0=";
+    hash = "sha256-Q13szUdWsvXagzsqFwbzTIJa0ulsNsZV78UIoPdVH9k=";
   };
 
   pythonRelaxDeps = [
@@ -56,6 +65,9 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
 
   nativeBuildInputs = [
     ninja
+  ]
+  ++ lib.optionals torch.rocmSupport [
+    rocmPackages.clr
   ];
 
   buildInputs = lib.optionals torch.cudaSupport [
@@ -81,12 +93,18 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     typing-extensions
   ];
 
-  env = lib.optionalAttrs torch.cudaSupport {
-    CUDA_HOME = lib.getDev cudaPackages.cuda_nvcc;
-    TORCH_CUDA_ARCH_LIST = lib.concatStringsSep ";" (
-      cudaCapabilities ++ [ "${lib.last cudaCapabilities}+PTX" ]
-    );
-  };
+  env =
+    lib.optionalAttrs torch.cudaSupport {
+      CUDA_HOME = lib.getDev cudaPackages.cuda_nvcc;
+      TORCH_CUDA_ARCH_LIST = lib.concatStringsSep ";" (
+        cudaCapabilities ++ [ "${lib.last cudaCapabilities}+PTX" ]
+      );
+    }
+    // lib.optionalAttrs torch.rocmSupport {
+      ROCM_HOME = torch.rocmtoolkit_joined;
+      PYTORCH_ROCM_ARCH = lib.concatStringsSep ";" rocmGpuTargets;
+      CPLUS_INCLUDE_PATH = lib.makeIncludePath [ pybind11 ];
+    };
 
   pythonImportsCheck = [ "exllamav3" ];
 
@@ -104,7 +122,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
       "x86_64-windows"
       "x86_64-linux"
     ];
-    broken = !torch.cudaSupport; # Package requires CUDA for functionality
+    broken = !(torch.cudaSupport || torch.rocmSupport); # Requires CUDA or ROCM for functionality
     maintainers = with lib.maintainers; [ BatteredBunny ];
   };
 })
