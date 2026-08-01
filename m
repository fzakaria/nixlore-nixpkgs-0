From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] Revert "qt6.qtmultimedia: work around `ld64` hardening issue"
Date: Sat, 01 Aug 2026 11:11:21 +0000
Message-ID: <548043.patch.9a9c68153820@nixpkgs.nixlore.dev>
In-Reply-To: <548043@nixpkgs.nixlore.dev>
References: <548043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548043/commits/9a9c68153820826b77744fa337b6de099246776e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ca8fd57b703868486e559dad418e9160d1fba32f.
---
 .../libraries/qt-6/modules/qtmultimedia/default.nix  | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
index b8151df0358d..50829d0b0ef7 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
@@ -24,19 +24,11 @@
   libunwind,
   orc,
   pkgsBuildBuild,
-  # TODO: Clean up on `staging`.
-  llvmPackages,
 }:
 
 qtModule {
   pname = "qtmultimedia";
-  nativeBuildInputs = [
-    pkg-config
-  ]
-  # TODO: Clean up on `staging`.
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    llvmPackages.lld
-  ];
+  nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     ffmpeg
   ]
@@ -80,8 +72,6 @@ qtModule {
 
   env = {
     NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-include AudioToolbox/AudioToolbox.h";
-    # TODO: Clean up on `staging`.
-    NIX_CFLAGS_LINK = lib.optionalString stdenv.hostPlatform.isDarwin "-fuse-ld=lld";
     NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-framework AudioToolbox";
   };
 }
