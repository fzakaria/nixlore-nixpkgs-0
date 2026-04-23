From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] urweb: fix build with gcc15
Date: Thu, 23 Apr 2026 08:19:34 +0000
Message-ID: <512673.patch.664596378ab7@nixpkgs.nixlore.dev>
In-Reply-To: <512673@nixpkgs.nixlore.dev>
References: <512673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512673/commits/664596378ab7a3f5e339cd715f8349d805b8bc8b
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/urweb/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/compilers/urweb/default.nix b/pkgs/development/compilers/urweb/default.nix
index ac258d26eae7..9b7274bb326a 100644
--- a/pkgs/development/compilers/urweb/default.nix
+++ b/pkgs/development/compilers/urweb/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   file,
   openssl,
   mlton,
@@ -21,6 +22,13 @@ stdenv.mkDerivation rec {
     sha256 = "0qh6wcxfk5kf735i5gqwnkdirnnmqhnnpkfz96gz144dgz2i0c5c";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/urweb/urweb/commit/f7a38a95bee9d1aaf7ed83a651cfbce8da96ed44.patch";
+      sha256 = "TQFD9Y8OEOSFv6cqpHQ4WSNAPzl82MmVCAxLR4F4Uxc=";
+    })
+  ];
+
   buildInputs = [
     openssl
     mlton
@@ -47,6 +55,10 @@ stdenv.mkDerivation rec {
                    -L${libmysqlclient}/lib \
                    -L${libpq}/lib \
                    -L${sqlite.out}/lib";
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # unresolved reference when linking liburweb.1.dylib
+    export LDFLAGS="-Wl,-undefined,dynamic_lookup";
   '';
 
   env.NIX_CFLAGS_COMPILE = toString [
