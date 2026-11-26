From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stable-diffusion-cpp: master-1104-5dcfa79 -> 1141-e637c7b, make updater drop master- prefix in tag
Date: Thu, 26 Nov 2026 22:51:12 +0000
Message-ID: <593893.patch.2603541005ff@nixpkgs.nixlore.dev>
In-Reply-To: <593893@nixpkgs.nixlore.dev>
References: <593893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593893/commits/2603541005ff9140b4f74c72cc205c81ca8c0f57
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stable-diffusion-cpp/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stable-diffusion-cpp/package.nix b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
index 4973e95ea7f0..d0b56016e99d 100644
--- a/pkgs/by-name/st/stable-diffusion-cpp/package.nix
+++ b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
@@ -28,6 +28,8 @@
   metalSupport ? stdenv.hostPlatform.isDarwin,
   darwin,
   apple-sdk,
+
+  gitUpdater,
 }:
 
 let
@@ -41,7 +43,7 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "stable-diffusion-cpp";
-  version = "master-1104-5dcfa79";
+  version = "1141-e637c7b";
 
   outputs = [
     "out"
@@ -51,8 +53,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "leejet";
     repo = "stable-diffusion.cpp";
-    tag = finalAttrs.version;
-    hash = "sha256-8kHsl8tL+2VVApOC2Gs/zMVpInYUbAnnXhq/C+jSAWo=";
+    tag = "master-${finalAttrs.version}";
+    hash = "sha256-sOX5MOl7XvVL+PYuSM97azKtfZkthPJNuYQdt5nm72o=";
     fetchSubmodules = true;
   };
 
@@ -114,6 +116,11 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (cmakeFeature "CMAKE_HIP_ARCHITECTURES" (builtins.concatStringsSep ";" rocmGpuTargets))
   ];
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "master-";
+    ignoredVersions = "^[0-9a-f]+$";
+  };
+
   meta = {
     description = "Stable Diffusion inference in pure C/C++";
     homepage = "https://github.com/leejet/stable-diffusion.cpp";
