From: "Daniel Barlow" <dan@telent.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] execline: prepend target triple to pkg-config calls when cross
Date: Fri, 04 Sep 2026 22:28:31 +0000
Message-ID: <560025.patch.c81b22d732dd@nixpkgs.nixlore.dev>
In-Reply-To: <560025@nixpkgs.nixlore.dev>
References: <560025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560025/commits/c81b22d732dd6d1e5f80491d8ac7b674ef4b86e0
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/skaware-packages/build-skaware-package.nix | 2 +-
 pkgs/development/skaware-packages/execline/default.nix      | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/skaware-packages/build-skaware-package.nix b/pkgs/development/skaware-packages/build-skaware-package.nix
index 76ec796c5f7b..93535b60d5ee 100644
--- a/pkgs/development/skaware-packages/build-skaware-package.nix
+++ b/pkgs/development/skaware-packages/build-skaware-package.nix
@@ -90,7 +90,7 @@ lib.extendMkDerivation {
           "--with-sysdep-devurandom=yes"
           (if stdenv.hostPlatform.isDarwin then "--disable-shared" else "--enable-shared")
           # Use pkg-config
-          "--with-pkgconfig=pkg-config"
+          "--with-pkgconfig=${stdenv.cc.targetPrefix}pkg-config"
           "--enable-pkgconfig"
         ]
         # On Darwin, the target triplet from -dumpmachine includes version number,
diff --git a/pkgs/development/skaware-packages/execline/default.nix b/pkgs/development/skaware-packages/execline/default.nix
index 52a2902a3e2e..9eca1ae0c79f 100644
--- a/pkgs/development/skaware-packages/execline/default.nix
+++ b/pkgs/development/skaware-packages/execline/default.nix
@@ -4,6 +4,7 @@
   skalibs,
   execline,
   writeTextFile,
+  stdenv,
 }:
 
 let
@@ -70,10 +71,10 @@ skawarePackages.buildPackage {
       -Wall -Wpedantic \
       -D "EXECLINEB_PATH()=\"$bin/bin/.execlineb-wrapped\"" \
       -D "EXECLINE_BIN_PATH()=\"$bin/bin\"" \
-      $(pkg-config --cflags libskarnet) \
+      $(${stdenv.cc.targetPrefix}pkg-config --cflags libskarnet) \
       -o "$bin/bin/execlineb" \
       ${./execlineb-wrapper.c} \
-      $(pkg-config --libs libskarnet)
+      $(${stdenv.cc.targetPrefix}pkg-config --libs libskarnet)
   '';
 
   # Write an execline script.
