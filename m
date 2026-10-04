From: =?utf-8?q?=E1=B4=84=CA=9C=CA=80=C9=AAs=E1=B4=9B=E1=B4=8F=E1=B4=98=CA=9C?= =?utf-8?q?=E1=B4=87=CA=80_=E1=B4=8D=E1=B4=87=C9=B4=C9=A2?= <i@cicku.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsync: 3.5.0 -> 3.5.1
Date: Sun, 04 Oct 2026 15:27:06 +0000
Message-ID: <570192.patch.0b89a0ccd5c7@nixpkgs.nixlore.dev>
In-Reply-To: <570192@nixpkgs.nixlore.dev>
References: <570192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570192/commits/0b89a0ccd5c732c748999a6bbb4bbff3d7d7efce
X-GitHub-Login: cicku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://download.samba.org/pub/rsync/NEWS#3.5.1
---
 pkgs/by-name/rs/rsync/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
index 9f94ca51fcc8..81581d1e9cf0 100644
--- a/pkgs/by-name/rs/rsync/package.nix
+++ b/pkgs/by-name/rs/rsync/package.nix
@@ -15,6 +15,9 @@
 
   enableACLs ? config.rsync.enableACLs or (lib.meta.availableOn stdenv.hostPlatform acl),
   acl,
+  enableIDN ? config.rsync.enableIDN or true,
+  libidn2,
+  libunistring,
   enableLZ4 ? config.rsync.enableLZ4 or true,
   lz4,
   enableOpenSSL ? config.rsync.enableOpenSSL or true,
@@ -29,12 +32,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rsync";
-  version = "3.5.0";
+  version = "3.5.1";
 
   src = fetchurl {
     # signed with key 9FEF 112D CE19 A0DC 7E88  2CB8 1BB2 4997 A853 5F6F
     url = "mirror://samba/rsync/src/rsync-${finalAttrs.version}.tar.gz";
-    hash = "sha256-x//R72U+mVQPZh5HywC3+crR7muXI5mxb5PWcmVuDTM=";
+    hash = "sha256-xV+cncEPuL7Dl7OZoP3e1TzJotjjCJG7DWNyTSXDe+8=";
   };
 
   patches = [ ];
@@ -54,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '#!/usr/bin/env python3' '#!${python3}/bin/python3'
 
     substituteInPlace \
-      testsuite/rsync-ssl-stunnel-{ca-required,hostname-check}_test.py \
+      testsuite/rsync-ssl-{stunnel-{ca-required,hostname-check},type-option}_test.py \
       --replace-fail '#!/usr/bin/env bash' '#!${stdenv.shell}'
   '';
 
@@ -70,12 +73,14 @@ stdenv.mkDerivation (finalAttrs: {
     popt
   ]
   ++ lib.optional enableACLs acl
+  ++ lib.optionals enableIDN ([ libidn2 ] ++ lib.optional stdenv.hostPlatform.isStatic libunistring)
   ++ lib.optional enableZstd zstd
   ++ lib.optional enableLZ4 lz4
   ++ lib.optional enableOpenSSL openssl
   ++ lib.optional enableXXHash xxhash;
 
   configureFlags = [
+    (lib.enableFeature enableIDN "idn")
     (lib.enableFeature enableLZ4 "lz4")
     (lib.enableFeature enableOpenSSL "openssl")
     (lib.enableFeature enableXXHash "xxhash")
@@ -93,6 +98,11 @@ stdenv.mkDerivation (finalAttrs: {
     # fix `multiversioning needs 'ifunc' which is not supported on this target` error
     "--disable-roll-simd"
   ]
+  # configure probes idn2_lookup_ul with only -lidn2, which cannot resolve
+  # libidn2.a's libunistring symbols when linking statically.
+  ++ lib.optionals (enableIDN && stdenv.hostPlatform.isStatic) [
+    "LIBS=-lunistring"
+  ]
   # Linux can hard-link symlinks; configure defaults this check to "no" when
   # cross-compiling (e.g. pkgsStatic) because it cannot run the probe.
   # That leaves hardlink_symlinks false while itemize still reports identical
