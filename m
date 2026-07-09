From: "Dev" <dev@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.V8: fixed build
Date: Thu, 09 Jul 2026 07:47:58 +0000
Message-ID: <539849.patch.b996ce1f1e60@nixpkgs.nixlore.dev>
In-Reply-To: <539849@nixpkgs.nixlore.dev>
References: <539849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539849/commits/b996ce1f1e6063f71d231cc0b7f5b3a295ee3823
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5dc056588198..d8fef1f524a9 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -999,7 +999,7 @@ let
       rustc
     ];
     vdiffr = [ pkgs.libpng.dev ];
-    V8 = [ pkgs.nodejs-slim_22.libv8 ]; # when unpinning the version, don't forget about the other usages later
+    V8 = [ pkgs.pkg-config ];
     xactonomial = with pkgs; [
       cargo
       rustc
@@ -1150,6 +1150,10 @@ let
     svKomodo = [ pkgs.which ];
     transmogR = [ pkgs.zlib.dev ];
     ulid = [ pkgs.zlib.dev ];
+    V8 = with pkgs; [
+      nodejs-slim_22.libv8
+      icu78 # use same icu version as in pkgs/development/web/nodejs/nodejs.nix
+    ];
     unrtf = with pkgs; [
       bzip2.dev
       icu.dev
@@ -2643,18 +2647,9 @@ let
     });
 
     V8 = old.V8.overrideAttrs (attrs: {
-      postPatch = ''
-        substituteInPlace configure \
-          --replace-fail " -lv8_libplatform" ""
-        # Bypass the test checking if pointer compression is needed
-        substituteInPlace configure \
-          --replace-fail "./pctest1" "true"
-      '';
-
       preConfigure = ''
-        # when unpinning the version, don't forget about the other usage earlier
-        export INCLUDE_DIR=${pkgs.nodejs-slim_22.libv8}/include
-        export LIB_DIR=${pkgs.nodejs-slim_22.libv8}/lib
+        export V8_PKG_CFLAGS="$(pkg-config --cflags v8)";
+        export V8_PKG_LIBS="$(pkg-config --libs v8)";
         patchShebangs configure
       '';
 
