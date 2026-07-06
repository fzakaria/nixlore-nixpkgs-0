From: "Biswapriyo Nath" <nathbappai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-tools: 35.0.2 -> 36.0.1
Date: Mon, 06 Jul 2026 20:34:25 +0000
Message-ID: <539068.patch.40395f15c7a4@nixpkgs.nixlore.dev>
In-Reply-To: <539068@nixpkgs.nixlore.dev>
References: <539068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539068/commits/40395f15c7a4f32bc1cbaf159135b59d32257e95
X-GitHub-Login: Biswa96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Revert some changes from 576fde128ae73b212c038e10b590148761d0ba82 commit.
  This update now uses system provided libusb instead of bundled one.

* Also, revert changes from 37a1895466014e1ed2589e7ad1add0a7e589e8e8 commit.
  udev is not required directly which is used with libusb.
---
 pkgs/tools/misc/android-tools/default.nix | 27 +++++------------------
 1 file changed, 5 insertions(+), 22 deletions(-)

diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
index 80fff7f02859..f5678be64de7 100644
--- a/pkgs/tools/misc/android-tools/default.nix
+++ b/pkgs/tools/misc/android-tools/default.nix
@@ -14,10 +14,9 @@
   brotli,
   lz4,
   zstd,
+  libusb1,
   pcre2,
-  fetchpatch2,
   fmt,
-  udev,
 }:
 
 let
@@ -26,22 +25,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "android-tools";
-  version = "35.0.2";
+  version = "36.0.1";
 
   src = fetchurl {
     url = "https://github.com/nmeum/android-tools/releases/download/${version}/android-tools-${version}.tar.xz";
-    hash = "sha256-0sMiIoAxXzbYv6XALXYytH42W/4ud+maNWT7ZXbwQJc=";
+    hash = "sha256-OOioS3OUgBQd4INr9tWBszOax9U9D3zowESjNoyML48=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      url = "https://raw.githubusercontent.com/nmeum/android-tools/0c4d79943e23785589ce1881cbb5a9bc76d64d9b/patches/extras/0003-extras-libjsonpb-Fix-incompatibility-with-protobuf-v.patch";
-      stripLen = 1;
-      extraPrefix = "vendor/extras/";
-      hash = "sha256-PO6ZKP54ri2ujVa/uFXgMy/zMQjjIo4e/EPW2Cu6a1Q=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja
@@ -56,23 +46,16 @@ stdenv.mkDerivation rec {
     brotli
     lz4
     zstd
+    libusb1
     pcre2
     fmt
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ udev ];
+  ];
   propagatedBuildInputs = [ pythonEnv ];
 
   preConfigure = ''
     export GOCACHE=$TMPDIR/go-cache
   '';
 
-  cmakeFlags = [
-    (lib.cmakeBool "CMAKE_FIND_PACKAGE_PREFER_CONFIG" true)
-    (lib.cmakeBool "protobuf_MODULE_COMPATIBLE" true)
-    (lib.cmakeBool "ANDROID_TOOLS_LIBUSB_ENABLE_UDEV" stdenv.hostPlatform.isLinux)
-    (lib.cmakeBool "ANDROID_TOOLS_USE_BUNDLED_LIBUSB" true)
-  ];
-
   meta = {
     description = "Android SDK platform tools";
     longDescription = ''
