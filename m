From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/61] darwin.text_cmds: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:45:10 +0000
Message-ID: <447364.patch.ea758132a153@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/ea758132a153f61df781c98ef0929fd5370a86a0
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apple-source-releases/text_cmds/package.nix  | 16 +---------------
 1 file changed, 1 insertion(+), 15 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/text_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/text_cmds/package.nix
index b640edb096b8..b4b31530895d 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/text_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/text_cmds/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   apple-sdk,
-  apple-sdk_13,
   bzip2,
   libmd,
   libresolv,
@@ -18,7 +17,6 @@
 
 let
   Libc = apple-sdk.sourceRelease "Libc";
-  Libc_13 = apple-sdk_13.sourceRelease "Libc";
 
   CommonCrypto = apple-sdk.sourceRelease "CommonCrypto";
   libplatform = apple-sdk.sourceRelease "libplatform";
@@ -30,7 +28,7 @@ let
     buildCommand = ''
       install -D -t "$out/include" \
         '${libplatform}/private/_simple.h' \
-        '${Libc_13}/include/vis.h'
+        '${Libc}/include/vis.h'
       install -D -t "$out/include/os" \
         '${Libc}/os/assumes.h' \
         '${xnu}/libkern/os/base_private.h'
@@ -60,18 +58,6 @@ mkAppleDerivation {
       --replace-fail SHA224_CTX SHA2_CTX \
       --replace-fail '<sha384.h>' '<sha512.h>' \
       --replace-fail 'const void *, unsigned int, char *' 'const uint8_t *, size_t, char *'
-  ''
-  + lib.optionalString (lib.versionOlder (lib.getVersion apple-sdk) "13.0") ''
-    # Backport vis APIs from the 13.3 SDK (needed by vis).
-    cp '${Libc_13}/gen/FreeBSD/vis.c' vis/vis-libc.c
-    # Backport errx APIs from the 13.3 SDK (needed by lots of things).
-    mkdir sys
-    cp '${Libc_13}/gen/FreeBSD/err.c' err-libc.c
-    cp '${Libc_13}/include/err.h' err.h
-    cp '${Libc_13}/fbsdcompat/sys/cdefs.h' sys/cdefs.h
-    substituteInPlace err.h \
-      --replace-fail '__cold' ""
-    touch namespace.h un-namespace.h libc_private.h
   '';
 
   env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include";
