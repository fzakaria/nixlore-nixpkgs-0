From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dlib: modernize
Date: Sun, 04 Oct 2026 06:25:33 +0000
Message-ID: <570076.patch.d0344ebfe389@nixpkgs.nixlore.dev>
In-Reply-To: <570076@nixpkgs.nixlore.dev>
References: <570076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570076/commits/d0344ebfe38972e90d3762ce8083ea903e855ea3
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/dl/dlib/package.nix | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/dl/dlib/package.nix b/pkgs/by-name/dl/dlib/package.nix
index 9372713c7ae0..44ecb5311233 100644
--- a/pkgs/by-name/dl/dlib/package.nix
+++ b/pkgs/by-name/dl/dlib/package.nix
@@ -9,6 +9,7 @@
   libwebp,
   blas,
   lapack,
+  testers,
   config,
   guiSupport ? false,
   libx11,
@@ -19,15 +20,18 @@
   cudaPackages,
   python3Packages,
 }@inputs:
-(if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv).mkDerivation rec {
+(if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv).mkDerivation (finalAttrs: {
   pname = "dlib";
   version = "20.0.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "davisking";
     repo = "dlib";
-    tag = "v${version}";
-    sha256 = "sha256-Obu8054M28yoC800+p+O5sYQzm7dd2VfcRtHmitdDIk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Obu8054M28yoC800+p+O5sYQzm7dd2VfcRtHmitdDIk=";
   };
 
   postPatch = ''
@@ -53,12 +57,9 @@
     cmake
     pkg-config
   ]
-  ++ lib.optionals cudaSupport (
-    with cudaPackages;
-    [
-      cuda_nvcc
-    ]
-  );
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_nvcc
+  ];
 
   buildInputs = [
     libpng
@@ -84,6 +85,11 @@
   passthru = {
     tests = {
       python-dlib = python3Packages.dlib;
+      pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+      cmake-config = testers.hasCmakeConfigModules {
+        moduleNames = [ "dlib" ];
+        package = finalAttrs.finalPackage;
+      };
     };
     inherit
       cudaSupport
@@ -96,8 +102,10 @@
   meta = {
     description = "General purpose cross-platform C++ machine learning library";
     homepage = "http://www.dlib.net";
+    changelog = "https://github.com/davisking/dlib/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.boost;
     maintainers = with lib.maintainers; [ christopherpoole ];
+    pkgConfigModules = [ "dlib-1" ];
     platforms = lib.platforms.unix;
   };
-}
+})
