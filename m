From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/61] darwin.dyld: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:45:03 +0000
Message-ID: <447364.patch.55f32f567c1e@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/55f32f567c1e8e9e1ac3adb56467cce6687756ce
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apple-source-releases/dyld/package.nix      | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/dyld/package.nix b/pkgs/os-specific/darwin/apple-source-releases/dyld/package.nix
index b034abb7d01f..c2e50c4f8a2d 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/dyld/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/dyld/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  apple-sdk_12,
+  apple-sdk,
   ld64,
   mkAppleDerivation,
   cmake,
-  llvmPackages,
+  llvm,
   openssl,
   pkgsBuildHost,
   pkg-config,
@@ -20,11 +20,11 @@ let
     hash = "sha256-0ybVcwHuGEdThv0PPjYQc3SW0YVOyrM3/L9zG/l1Vtk=";
   };
 
-  launchd = apple-sdk_12.sourceRelease "launchd";
-  Libc = apple-sdk_12.sourceRelease "Libc";
-  libplatform = apple-sdk_12.sourceRelease "libplatform";
-  libpthread = apple-sdk_12.sourceRelease "libpthread";
-  xnu = apple-sdk_12.sourceRelease "xnu";
+  launchd = apple-sdk.sourceRelease "launchd";
+  Libc = apple-sdk.sourceRelease "Libc";
+  libplatform = apple-sdk.sourceRelease "libplatform";
+  libpthread = apple-sdk.sourceRelease "libpthread";
+  xnu = apple-sdk.sourceRelease "xnu";
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "dyld-deps-private-headers";
@@ -156,8 +156,7 @@ mkAppleDerivation {
   env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include";
 
   buildInputs = [
-    apple-sdk_12 # Needed for `PLATFORM_FIRMWARE` and `PLATFORM_SEPOS` defines in `mach-o/loader.h`.
-    llvmPackages.llvm
+    llvm
     openssl
   ];
 
