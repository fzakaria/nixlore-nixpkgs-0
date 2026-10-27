From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/61] rocmPackages_10.rocm-core: init at 10.1
Date: Tue, 27 Oct 2026 04:26:02 +0000
Message-ID: <579524.patch.f174967cf64f@nixpkgs.nixlore.dev>
In-Reply-To: <579524@nixpkgs.nixlore.dev>
References: <579524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579524/commits/f174967cf64fc2282bb0d3720d9b9736ae064afd
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocm-core copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope.

Revised during the split review:

Report the padded version (10.1.0) in the setup hook as well, the
three-part form 7.2.4 exported; ROCM_VERSION is only read from the
environment as a CPack fallback in comgr and hipcc. Keep the version
helper in the outer let.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix       |  2 ++
 .../rocm-modules/10/rocm-core/default.nix          | 14 ++++++++------
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 22be4a41f52e..03cf5ad7aa6d 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -37,6 +37,8 @@ let
       );
       inherit (self.llvm) rocm-toolchain clang openmp;
 
+      rocm-core = self.callPackage ./rocm-core { stdenv = origStdenv; };
+
       rocm-device-libs = self.callPackage ./rocm-device-libs { };
 
       rocm-docs-core = python3Packages.callPackage ../rocm-docs-core { };
diff --git a/pkgs/development/rocm-modules/10/rocm-core/default.nix b/pkgs/development/rocm-modules/10/rocm-core/default.nix
index 861c6107935e..d28c0668477b 100644
--- a/pkgs/development/rocm-modules/10/rocm-core/default.nix
+++ b/pkgs/development/rocm-modules/10/rocm-core/default.nix
@@ -14,20 +14,22 @@
 # only the last usage makes sense in nixpkgs
 let
   padIfSingle = s: if lib.stringLength s == 1 then "0${s}" else s;
+  # TheRock tags are two-component (therock-10.1); ROCm reports X.Y.Z.
+  rocmVersion = version: lib.versions.pad 3 version;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-core";
-  version = "7.2.4";
+  version = "10.1";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocm-core"
       "shared"
     ];
-    hash = "sha256-Y3WuDwruD5zKN2epwfUCZAGq5vgxCT27awJN8JxmOsY=";
+    hash = "sha256-3bEmFF4jivCslDINOTA5nIu1/nreGWZuIMYMxaUgd18=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocm-core";
 
@@ -37,13 +39,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
   env = {
-    ROCM_LIBPATCH_VERSION = "${lib.versions.major finalAttrs.version}${padIfSingle (lib.versions.minor finalAttrs.version)}${padIfSingle (lib.versions.patch finalAttrs.version)}";
+    ROCM_LIBPATCH_VERSION = "${lib.versions.major (rocmVersion finalAttrs.version)}${padIfSingle (lib.versions.minor (rocmVersion finalAttrs.version))}${padIfSingle (lib.versions.patch (rocmVersion finalAttrs.version))}";
     BUILD_ID = "nixpkgs-${finalAttrs.env.ROCM_LIBPATCH_VERSION}";
     ROCM_BUILD_ID = "${finalAttrs.env.BUILD_ID}";
   };
   cmakeFlags = [
     "-DROCM_LIBPATCH_VERSION=${finalAttrs.env.ROCM_LIBPATCH_VERSION}"
-    "-DROCM_VERSION=${finalAttrs.version}"
+    "-DROCM_VERSION=${rocmVersion finalAttrs.version}"
     "-DBUILD_ID=${finalAttrs.env.BUILD_ID}"
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DCMAKE_INSTALL_LIBEXECDIR=libexec"
@@ -52,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   setupHook = writeText "setupHook.sh" ''
-    export ROCM_VERSION="${finalAttrs.version}"
+    export ROCM_VERSION="${rocmVersion finalAttrs.version}"
     export ROCM_LIBPATCH_VERSION="${finalAttrs.env.ROCM_LIBPATCH_VERSION}"
     export ROCM_BUILD_ID="${finalAttrs.env.ROCM_BUILD_ID}"
   '';
