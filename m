From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hap-py: cleanup, fix cmake 4 compatibility
Date: Mon, 08 Dec 2025 09:48:49 +0000
Message-ID: <468927.patch.1488e1ab9fad@nixpkgs.nixlore.dev>
In-Reply-To: <468927@nixpkgs.nixlore.dev>
References: <468927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468927/commits/1488e1ab9faded2dda8a01e15cfc5c358951646e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dab389b79a4631ed054522b7143d558ec08c6416)
---
 pkgs/by-name/ha/hap-py/package.nix | 40 ++++++++++++++++++++----------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ha/hap-py/package.nix b/pkgs/by-name/ha/hap-py/package.nix
index e86245297da3..b242f3ebd014 100644
--- a/pkgs/by-name/ha/hap-py/package.nix
+++ b/pkgs/by-name/ha/hap-py/package.nix
@@ -37,22 +37,26 @@ let
     ];
   my-python = python3.withPackages my-python-packages;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "hap.py";
   version = "0.3.15";
 
   src = fetchFromGitHub {
     owner = "Illumina";
     repo = "hap.py";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-K8XXhioMGMHw56MKvp0Eo8S6R36JczBzGRaBz035zRQ=";
   };
-  # For illumina script
-  BOOST_ROOT = "${boost.out}";
-  ZLIBSTATIC = "${zlib.static}";
-  # For cmake : boost lib and includedir are in different location
-  BOOST_LIBRARYDIR = "${boost.out}/lib";
-  BOOST_INCLUDEDIR = "${boost.dev}/include";
+
+  # CMake 4 dropped support of versions lower than 3.5,
+  # versions lower than 3.10 are deprecated.
+  # https://github.com/NixOS/nixpkgs/issues/445447
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        "cmake_minimum_required (VERSION 2.8)" \
+        "cmake_minimum_required (VERSION 3.10)"
+  '';
 
   patches = [
     # Compatibility with nix for boost and library flags : zlib, bzip2, curl, crypto, lzma
@@ -76,17 +80,27 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
+  env = {
+    # For illumina script
+    BOOST_ROOT = "${boost.out}";
+    ZLIBSTATIC = "${zlib.static}";
+
+    # For cmake : boost lib and includedir are in different location
+    BOOST_LIBRARYDIR = "${boost.out}/lib";
+    BOOST_INCLUDEDIR = "${boost.dev}/include";
+  };
+
   postFixup = ''
     wrapProgram $out/bin/hap.py \
        --set PATH ${lib.makeBinPath runtime} \
-       --add-flags "--engine-vcfeval-path=${rtg-tools}/bin/rtg"
+       --add-flags "--engine-vcfeval-path=${lib.getExe rtg-tools}"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Compare genetics variants against a gold dataset";
     homepage = "https://github.com/Illumina/hap.py";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ apraga ];
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ apraga ];
     mainProgram = "hap.py";
   };
-}
+})
