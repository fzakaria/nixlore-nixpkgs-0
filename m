From: "Jack Boykin" <jtboykin.jb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssimulacra2: build against current libhwy
Date: Mon, 26 Oct 2026 20:49:29 +0000
Message-ID: <579387.patch.807defb82a25@nixpkgs.nixlore.dev>
In-Reply-To: <579387@nixpkgs.nixlore.dev>
References: <579387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579387/commits/807defb82a259266cea8aa4e29913b9eca21e56d
X-GitHub-Login: jackboykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libhwy pin hid a version detection bug: without pkg-config, FindHWY
reads the version from hwy/highway.h, which hwy 1.x no longer has. Add
pkg-config, drop the pin and the aarch64 broken flag.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ss/ssimulacra2/package.nix | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ss/ssimulacra2/package.nix b/pkgs/by-name/ss/ssimulacra2/package.nix
index f8c575bb2194..aa8beb023661 100644
--- a/pkgs/by-name/ss/ssimulacra2/package.nix
+++ b/pkgs/by-name/ss/ssimulacra2/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   ninja,
   cmake,
+  pkg-config,
   libpng,
   libhwy,
   lcms2,
@@ -24,24 +25,12 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     ninja
     cmake
+    pkg-config
   ];
 
   buildInputs = [
     libpng
-    (libhwy.overrideAttrs rec {
-      version = "0.15.0";
-      src = fetchFromGitHub {
-        owner = "google";
-        repo = "highway";
-        rev = version;
-        hash = "sha256-v2HyyHtBydr7QiI83DW1yRv2kWjUOGxFT6mmdrN9XPo=";
-      };
-      outputs = [ "out" ];
-      patches = [ ];
-      postPatch = ''
-        substituteInPlace CMakeLists.txt --replace-fail "set(CMAKE_CXX_STANDARD 11)" "set(CMAKE_CXX_STANDARD 17)"
-      '';
-    })
+    libhwy
     lcms2
     giflib
   ];
@@ -59,6 +48,5 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.viraptor ];
     license = lib.licenses.bsd3;
     description = "Perceptual image comparison tool";
-    broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
   };
 })
