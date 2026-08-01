From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] Revert "qt5.qtmultimedia: work around `ld64` hardening issue"
Date: Sat, 01 Aug 2026 11:11:20 +0000
Message-ID: <548043.patch.c11900eff6cd@nixpkgs.nixlore.dev>
In-Reply-To: <548043@nixpkgs.nixlore.dev>
References: <548043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548043/commits/c11900eff6cde8c37c971bab012a648896a4f28b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit dd698b325b7eb0a8e68fe84d8c2b37da6848db74.
---
 .../libraries/qt-5/modules/qtmultimedia.nix          | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
index b26a201bb38f..f10ef301ebef 100644
--- a/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
@@ -9,8 +9,6 @@
   gst_all_1,
   libpulseaudio,
   wayland,
-  # TODO: Clean up on `staging`.
-  llvmPackages,
 }:
 
 qtModule {
@@ -19,13 +17,7 @@ qtModule {
     qtbase
     qtdeclarative
   ];
-  nativeBuildInputs = [
-    pkg-config
-  ]
-  # TODO: Clean up on `staging`.
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    llvmPackages.lld
-  ];
+  nativeBuildInputs = [ pkg-config ];
   buildInputs =
     with gst_all_1;
     [
@@ -46,7 +38,5 @@ qtModule {
   qmakeFlags = [ "GST_VERSION=1.0" ];
   env = lib.optionalAttrs (stdenv.hostPlatform.isDarwin) {
     NIX_LDFLAGS = "-lobjc";
-    # TODO: Clean up on `staging`.
-    NIX_CFLAGS_LINK = "-fuse-ld=lld";
   };
 }
