From: "matthiasdotsh" <git@matthias.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] lgpio: Fix cross-compilation build
Date: Mon, 22 Dec 2025 03:02:05 +0000
Message-ID: <473151.patch.896356a2b741@nixpkgs.nixlore.dev>
In-Reply-To: <473151@nixpkgs.nixlore.dev>
References: <473151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473151/commits/896356a2b7413e3fa914d0797ff12265526d332e
X-GitHub-Login: jakubrpawlowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream Makefile [1] supports the CROSS_PREFIX variable to specify
the cross-compiler toolchain prefix. Without this, the build fails
when cross-compiling (e.g., for aarch64-multiplatform) because it
tries to use the native 'gcc' instead of the target compiler.

This fix allows building lgpio for other architectures using
pkgsCross.

[1] https://github.com/joan2937/lg/blob/v0.2.2/Makefile#L4

(cherry picked from commit 2d587a560397d4e33019423249b1bb988d812de3)
---
 pkgs/by-name/lg/lgpio/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lg/lgpio/package.nix b/pkgs/by-name/lg/lgpio/package.nix
index 73d8c4853d1e..21051bcfa660 100644
--- a/pkgs/by-name/lg/lgpio/package.nix
+++ b/pkgs/by-name/lg/lgpio/package.nix
@@ -55,6 +55,7 @@ mkDerivation rec {
 
   makeFlags = [
     "prefix=$(out)"
+    "CROSS_PREFIX=${stdenv.cc.targetPrefix}"
   ];
 
   meta = {
