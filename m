From: "Cheng Xu" <git@xuc.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libabigail: 2.5 -> 2.10
Date: Thu, 10 Sep 2026 23:02:24 +0000
Message-ID: <562019.patch.6084525728e4@nixpkgs.nixlore.dev>
In-Reply-To: <562019@nixpkgs.nixlore.dev>
References: <562019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562019/commits/6084525728e4f962b10aa32d0209528164a3e597
X-GitHub-Login: xu-cheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libabigail/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libabigail/package.nix b/pkgs/by-name/li/libabigail/package.nix
index c5ecd6be5e7f..9a0ccc28af6e 100644
--- a/pkgs/by-name/li/libabigail/package.nix
+++ b/pkgs/by-name/li/libabigail/package.nix
@@ -3,16 +3,17 @@
   stdenv,
   fetchurl,
   autoreconfHook,
+  pkg-config,
   elfutils,
   libxml2,
-  pkg-config,
-  strace,
+  xxhash,
+  xz,
   python3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libabigail";
-  version = "2.5";
+  version = "2.10";
 
   outputs = [
     "bin"
@@ -22,18 +23,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://mirrors.kernel.org/sourceware/libabigail/libabigail-${finalAttrs.version}.tar.xz";
-    hash = "sha256-fPxOmwCuONh/sMY76rsyucv5zkEOUs7rWtWzxb6xEfM=";
+    hash = "sha256-DMEOZHE5gzDgAbn+N/HoxRCKmrYysIypY01sZLw4C3g=";
   };
 
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
-    strace
   ];
 
   buildInputs = [
     elfutils
     libxml2
+    xxhash
+    xz
   ];
 
   nativeCheckInputs = [
