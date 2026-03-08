From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] aiter: fix composable kernel link
Date: Sun, 08 Mar 2026 21:35:36 +0000
Message-ID: <498040.patch.6dbbac53efe3@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040/commits/6dbbac53efe3570b96806493b1dc7a7c57d0e3cf
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/amd-aiter/default.nix  |  2 +-
 .../rocm-modules/composable_kernel/base.nix            | 10 +++++++---
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/amd-aiter/default.nix b/pkgs/development/python-modules/amd-aiter/default.nix
index fdd23f47e654..7f4a3251f483 100644
--- a/pkgs/development/python-modules/amd-aiter/default.nix
+++ b/pkgs/development/python-modules/amd-aiter/default.nix
@@ -55,7 +55,7 @@ buildPythonPackage (finalAttrs: {
 
   postPatch = ''
     rmdir 3rdparty/composable_kernel
-    ln -sf ${rocmPackages.composable_kernel.src} 3rdparty/composable_kernel
+    ln -sf ${rocmPackages.composable_kernel.composable_kernel_src} 3rdparty/composable_kernel
 
     substituteInPlace pyproject.toml \
       --replace-fail '"flydsl==0.0.1.dev95158637"' ""
diff --git a/pkgs/development/rocm-modules/composable_kernel/base.nix b/pkgs/development/rocm-modules/composable_kernel/base.nix
index 70b5a4cefe7c..49e2d58d0884 100644
--- a/pkgs/development/rocm-modules/composable_kernel/base.nix
+++ b/pkgs/development/rocm-modules/composable_kernel/base.nix
@@ -34,7 +34,9 @@
     ]
   ),
 }:
-
+let
+  projectRoot = "projects/composablekernel";
+in
 stdenv.mkDerivation (finalAttrs: {
   preBuild = ''
     echo "This derivation isn't intended to be built directly and only exists to be overridden and built in chunks";
@@ -59,12 +61,12 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "rocm-libraries";
     rev = "rocm-${finalAttrs.version}";
     sparseCheckout = [
-      "projects/composablekernel"
+      projectRoot
       "shared"
     ];
     hash = "sha256-Zs6wwPmys1kUlgDD4XzKKw273nH/Ur3HtuYxJjvjDs0=";
   };
-  sourceRoot = "${finalAttrs.src.name}/projects/composablekernel";
+  sourceRoot = "${finalAttrs.src.name}/${projectRoot}";
 
   nativeBuildInputs = [
     # Deliberately not using ninja
@@ -179,6 +181,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit gpuTargets miOpenReqLibsOnly;
+    composable_kernel_src = "${finalAttrs.src}/${projectRoot}";
+
     updateScript = rocmUpdateScript { inherit finalAttrs; };
     anyGfx9Target = lib.lists.any (lib.strings.hasPrefix "gfx9") gpuTargets;
     anyMfmaTarget =
