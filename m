From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fex: skip checkPhase on non-4K pagesize systems
Date: Sat, 06 Dec 2025 07:26:02 +0000
Message-ID: <468350.patch.14c8db99b232@nixpkgs.nixlore.dev>
In-Reply-To: <468350@nixpkgs.nixlore.dev>
References: <468350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468350/commits/14c8db99b232ffdcf946b082056d455506381668
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fex/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index dad3eda0cc6e..22c2f199c903 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -192,7 +192,6 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeFeature "USE_LINKER" "lld")
     (lib.cmakeFeature "OVERRIDE_VERSION" finalAttrs.version)
-    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
     (lib.cmakeBool "BUILD_THUNKS" true)
     (lib.cmakeBool "BUILD_FEXCONFIG" withQt)
     (lib.cmakeFeature "X86_32_TOOLCHAIN_FILE" "${toolchain32}")
@@ -202,8 +201,21 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  # Unsupported on non-4K page size kernels (e.g. Apple Silicon)
+  # Running the tests isn't supported on non-4K pagesize systems, but the build
+  # itself doesn't require 4K pagesize. So, to avoid breaking the build, enable
+  # checkPhase by default (so that the check inputs are included) and then
+  # manually disable it if we're running on a non-4K pagesize system.
   doCheck = true;
+  preConfigure = ''
+    if [ "$(getconf PAGESIZE)" != "4096" ]; then
+      echo "Disabling checkPhase due to non-4K pagesize environment"
+      unset doCheck
+      cmakeFlagsArray+=("-DBUILD_TESTING:BOOL=FALSE")
+    else
+      echo "Keeping checkPhase as-is"
+      cmakeFlagsArray+=("${lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck}")
+    fi
+  '';
 
   nativeCheckInputs = [ nasm ];
   checkInputs = [ catch2_3 ];
