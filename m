From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/22] darwin.dyld: migrate to use darwin.sourceRelease
Date: Fri, 10 Apr 2026 00:12:49 +0000
Message-ID: <508474.patch.7ad69515599c@nixpkgs.nixlore.dev>
In-Reply-To: <508474@nixpkgs.nixlore.dev>
References: <508474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508474/commits/7ad69515599cdf1ff41ba93965a24718eafe7d31
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/by-name/dy/dyld/package.nix        | 28 ++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix b/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix
index 8cc3eaa2071a..06c4aaedc5af 100644
--- a/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix
+++ b/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix
@@ -1,15 +1,15 @@
 {
   lib,
-  apple-sdk,
-  ld64,
-  mkAppleDerivation,
   cmake,
+  fetchurl,
+  ld64,
   llvm,
+  mkAppleDerivation,
   openssl,
-  pkgsBuildHost,
   pkg-config,
+  pkgsBuildHost,
+  pkgs,
   stdenvNoCC,
-  fetchurl,
 }:
 
 let
@@ -20,11 +20,19 @@ let
     hash = "sha256-0ybVcwHuGEdThv0PPjYQc3SW0YVOyrM3/L9zG/l1Vtk=";
   };
 
-  launchd = apple-sdk.sourceRelease "launchd";
-  Libc = apple-sdk.sourceRelease "Libc";
-  libplatform = apple-sdk.sourceRelease "libplatform";
-  libpthread = apple-sdk.sourceRelease "libpthread";
-  xnu = apple-sdk.sourceRelease "xnu";
+  f =
+    pkgs: prev:
+    if !pkgs.stdenv.hostPlatform.isDarwin || pkgs.stdenv.name == "bootstrap-stage0-stdenv-darwin" then
+      prev.darwin.sourceRelease
+    else
+      f pkgs.stdenv.__bootPackages pkgs;
+  bootstrapSourceRelease = f pkgs pkgs;
+  # TODO(reckenrode): Use `sourceRelease` after migration has been merged and all releases updated to the same version.
+  launchd = bootstrapSourceRelease "launchd";
+  Libc = bootstrapSourceRelease "Libc";
+  libplatform = bootstrapSourceRelease "libplatform";
+  libpthread = bootstrapSourceRelease "libpthread";
+  xnu = bootstrapSourceRelease "xnu";
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "dyld-deps-private-headers";
