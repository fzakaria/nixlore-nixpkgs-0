From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openjpeg: make test-data overridable as passthru.test-data
Date: Sun, 27 Jul 2025 21:43:11 +0000
Message-ID: <428932.patch.c5181dda75f4@nixpkgs.nixlore.dev>
In-Reply-To: <428932@nixpkgs.nixlore.dev>
References: <428932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428932/commits/c5181dda75f476af07547a51168a8d05674d359b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjpeg/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/op/openjpeg/package.nix b/pkgs/by-name/op/openjpeg/package.nix
index a8e484a3f039..73c52fc03ce3 100644
--- a/pkgs/by-name/op/openjpeg/package.nix
+++ b/pkgs/by-name/op/openjpeg/package.nix
@@ -28,16 +28,6 @@
   vips,
 }:
 
-let
-  # may need to get updated with package
-  # https://github.com/uclouvain/openjpeg-data
-  test-data = fetchFromGitHub {
-    owner = "uclouvain";
-    repo = "openjpeg-data";
-    rev = "39524bd3a601d90ed8e0177559400d23945f96a9";
-    hash = "sha256-ckZHCZV5UJicVUoi/mZDwvCJneXC3X+NA8Byp6GLE0w=";
-  };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openjpeg";
   version = "2.5.4";
@@ -64,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DBUILD_JAVA=OFF"
     (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
   ]
-  ++ lib.optional finalAttrs.doCheck "-DOPJ_DATA_ROOT=${test-data}";
+  ++ lib.optional finalAttrs.doCheck "-DOPJ_DATA_ROOT=${finalAttrs.passthru.test-data}";
 
   nativeBuildInputs = [
     cmake
@@ -95,6 +85,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     incDir = "openjpeg-${lib.versions.majorMinor finalAttrs.version}";
+
+    # may need to get updated with package
+    # https://github.com/uclouvain/openjpeg-data
+    test-data = fetchFromGitHub {
+      owner = "uclouvain";
+      repo = "openjpeg-data";
+      rev = "39524bd3a601d90ed8e0177559400d23945f96a9";
+      hash = "sha256-ckZHCZV5UJicVUoi/mZDwvCJneXC3X+NA8Byp6GLE0w=";
+    };
+
     tests = {
       ffmpeg = ffmpeg.override { withOpenjpeg = true; };
       imagemagick = imagemagick.override { openjpegSupport = true; };
