From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libaom: 3.14.1 -> 3.15.0
Date: Wed, 23 Sep 2026 06:48:46 +0000
Message-ID: <566090.patch.0ef35e8f35d0@nixpkgs.nixlore.dev>
In-Reply-To: <566090@nixpkgs.nixlore.dev>
References: <566090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566090/commits/0ef35e8f35d0bc67168472b5f75ed2a0e17d9867
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://aomedia.googlesource.com/aom/+/refs/tags/v3.15.0
Fixes: CVE-2026-56209 CVE-2026-13906
(cherry picked from commit 2aef6e14b531d263160f63eb678c652da3c2db2c)
---
 pkgs/by-name/li/libaom/package.nix | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/li/libaom/package.nix b/pkgs/by-name/li/libaom/package.nix
index 9dfe847d606a..6af569faf2b2 100644
--- a/pkgs/by-name/li/libaom/package.nix
+++ b/pkgs/by-name/li/libaom/package.nix
@@ -23,25 +23,16 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libaom";
-  version = "3.14.1";
+  version = "3.15.0";
 
   src = fetchzip {
     url = "https://aomedia.googlesource.com/aom/+archive/v${finalAttrs.version}.tar.gz";
-    hash = "sha256-ddMrDkWV5jUbpPGKsMQl7s4r43205WbBtCEYtZNgwAM=";
+    hash = "sha256-TixZQP06TEZPtpHvWVOEagzHtXW9hqXWweO2yimBDG4=";
     stripRoot = false;
   };
 
   patches = [
     ./outputs.patch
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    # This patch defines `_POSIX_C_SOURCE`, which breaks system headers
-    # on Darwin.
-    (fetchurl {
-      name = "musl.patch";
-      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/media-libs/libaom/files/libaom-3.4.0-posix-c-source-ftello.patch?id=50c7c4021e347ee549164595280cf8a23c960959";
-      hash = "sha256-6+u7GTxZcSNJgN7D+s+XAVwbMnULufkTcQ0s7l+Ydl0=";
-    })
   ];
 
   nativeBuildInputs = [
@@ -54,11 +45,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = lib.optional enableVmaf libvmaf;
 
-  env = lib.optionalAttrs stdenv.hostPlatform.isFreeBSD {
-    # This can be removed when we switch to libcxx from llvm 20
-    # https://github.com/llvm/llvm-project/pull/122361
-    NIX_CFLAGS_COMPILE = "-D_XOPEN_SOURCE=700";
-  };
+  env =
+    lib.optionalAttrs stdenv.hostPlatform.isFreeBSD {
+      # This can be removed when we switch to libcxx from llvm 20
+      # https://github.com/llvm/llvm-project/pull/122361
+      NIX_CFLAGS_COMPILE = "-D_XOPEN_SOURCE=700";
+    }
+    // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      # _POSIX_C_SOURCE breaks system headers on Darwin; it's required on musl
+      NIX_CFLAGS_COMPILE = "-D_POSIX_C_SOURCE=200112L";
+    };
 
   preConfigure = ''
     # build uses `git describe` to set the build version
