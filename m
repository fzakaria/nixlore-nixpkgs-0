From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] todds: fix cuda build, cleanup
Date: Fri, 07 Nov 2025 13:09:10 +0000
Message-ID: <459450.patch.42369a0ad056@nixpkgs.nixlore.dev>
In-Reply-To: <459450@nixpkgs.nixlore.dev>
References: <459450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459450/commits/42369a0ad0568bb496ba2598054cdc870d720e03
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/todds/package.nix | 40 ++++++++++++++++++++++++++-----
 1 file changed, 34 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/to/todds/package.nix b/pkgs/by-name/to/todds/package.nix
index e77fec6f4e25..edf79a484893 100644
--- a/pkgs/by-name/to/todds/package.nix
+++ b/pkgs/by-name/to/todds/package.nix
@@ -1,16 +1,30 @@
 {
   lib,
+  config,
   stdenv,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
   cmake,
+  ispc,
   ninja,
   pkg-config,
-  ispc,
+  cudaPackages,
+
+  # buildInputs
   boost,
   fmt,
   hyperscan,
-  opencv,
   onetbb,
-  fetchFromGitHub,
+  opencv,
+
+  # tests
+  versionCheckHook,
+
+  # passthru
+  nix-update-script,
+
+  cudaSupport ? config.cudaSupport,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "todds";
@@ -22,30 +36,44 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "todds-encoder";
     repo = "todds";
     tag = finalAttrs.version;
-    hash = "sha256-nyYFYym9ZZskkaTPV30+QavdqpvVopnIXXZC6zkeu7c=";
     fetchSubmodules = true;
+    hash = "sha256-nyYFYym9ZZskkaTPV30+QavdqpvVopnIXXZC6zkeu7c=";
   };
 
   nativeBuildInputs = [
     cmake
+    ispc
     ninja
     pkg-config
-    ispc
+  ]
+  ++ lib.optionals cudaSupport [
+    (lib.getBin cudaPackages.cuda_nvcc)
   ];
 
   buildInputs = [
     boost
     fmt
     hyperscan
-    opencv
     onetbb
+    opencv
+  ]
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_cudart
   ];
 
   strictDeps = true;
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "CPU-based DDS encoder optimized for fast batch conversions with high encoding quality";
     homepage = "https://github.com/todds-encoder/todds";
+    changelog = "https://github.com/todds-encoder/todds/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ weirdrock ];
     mainProgram = "todds";
