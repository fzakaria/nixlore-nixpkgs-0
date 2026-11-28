From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openimagedenoise: modernize
Date: Sat, 28 Nov 2026 23:24:25 +0000
Message-ID: <594783.patch.4b61dd60785f@nixpkgs.nixlore.dev>
In-Reply-To: <594783@nixpkgs.nixlore.dev>
References: <594783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594783/commits/4b61dd60785f7143fa2e951bc56481c38eddeeb8
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/op/openimagedenoise/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/op/openimagedenoise/package.nix b/pkgs/by-name/op/openimagedenoise/package.nix
index e6b1a921e519..3bc65519c959 100644
--- a/pkgs/by-name/op/openimagedenoise/package.nix
+++ b/pkgs/by-name/op/openimagedenoise/package.nix
@@ -9,6 +9,7 @@
   python3,
   stdenv,
   onetbb,
+  testers,
   xcodebuild,
 }:
 
@@ -23,6 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   patches = lib.optionals cudaSupport [
     ./cuda.patch
@@ -57,6 +59,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "TBB_ROOT" "${onetbb}")
   ];
 
+  passthru.tests.cmake-config = testers.hasCmakeConfigModules {
+    moduleNames = [ "OpenImageDenoise" ];
+    package = finalAttrs.finalPackage;
+  };
+
   meta = {
     homepage = "https://www.openimagedenoise.org";
     description = "High-Performance Denoising Library for Ray Tracing";
