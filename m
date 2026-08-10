From: "E26D48B308C7C1C39CD3C3E686B35D9789EBE4A5" <thetoddluci0@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wcc: 0.0.11 -> 0.0.13
Date: Mon, 10 Aug 2026 03:32:48 +0000
Message-ID: <550996.patch.530df8a433dc@nixpkgs.nixlore.dev>
In-Reply-To: <550996@nixpkgs.nixlore.dev>
References: <550996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550996/commits/530df8a433dc4365c53e4081018789d1401229b6
X-GitHub-Login: TheToddLuci0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New release from DefCon 34.
https://github.com/endrazine/wcc/compare/v0.0.11...v0.0.13
---
 pkgs/by-name/wc/wcc/package.nix | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/wc/wcc/package.nix b/pkgs/by-name/wc/wcc/package.nix
index 7f81b18f57a0..88aa03aaa111 100644
--- a/pkgs/by-name/wc/wcc/package.nix
+++ b/pkgs/by-name/wc/wcc/package.nix
@@ -11,17 +11,19 @@
   libiberty,
   readline,
   versionCheckHook,
+  zlib,
+  zstd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wcc";
-  version = "0.0.11";
+  version = "0.0.13";
 
   src = fetchFromGitHub {
     owner = "endrazine";
     repo = "wcc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cg8rf8R3xYNJTJhrDfIdVAUR/OOd6JjB0NYHRosUzvU=";
+    hash = "sha256-hwmMj4K21xcFOmJNo96KXdG0xFeMqN9iCCkjmxGXfLs=";
     fetchSubmodules = true;
   };
 
@@ -38,18 +40,16 @@ stdenv.mkDerivation (finalAttrs: {
     libelf
     libiberty
     readline
+    zstd
+    zlib
   ];
 
   patches = [
     # The upstream forgot to bump WVERSION in header before tagging `v0.0.11`.
+    # Did it again in `v0.0.13` :)
     (fetchpatch2 {
-      url = "https://github.com/endrazine/wcc/commit/4bea2dac8b49d82e4f72e42027d74fc654380f7b.patch?full_index=1";
-      hash = "sha256-RK0ue8hdK/G+njwGmWpaewclRHprO8aBdZ9vBGQIQOc=";
-    })
-    # Fix build with gcc 15: function pointer requires explicit arguments
-    (fetchpatch2 {
-      url = "https://github.com/endrazine/wcc/commit/3dfd28cb53b4766032e1113cf508bf2f5dce87d5.patch?full_index=1";
-      hash = "sha256-7RsU3XJvJ2gvNsB1O/pvOrmd+3/wNfoOZj0JVlgJA8o=";
+      url = "https://github.com/endrazine/wcc/commit/0db1624a96e4b838bf2b0206f0b54d60c545eb7d.patch?full_index=1";
+      hash = "sha256-M5urrE43b0V3jTbPUpoUU1iiPOj4mC7IMzMhoDrCfBI=";
     })
   ];
 
@@ -58,9 +58,11 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i src/wsh/include/libwitch/wsh.h src/wsh/scripts/INDEX \
       -e "s#/usr/share/wcc#$out/share/wcc#"
 
-    sed -i -e '/stropts.h>/d' src/wsh/include/libwitch/wsh.h
-
     sed -i '/wsh-static/d' src/wsh/Makefile
+
+    sed -i src/wcc/Makefile src/wld/Makefile \
+      -e 's/:libbfd.a/bfd/' \
+      -e 's/:libsframe.a/sframe/'
   '';
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
