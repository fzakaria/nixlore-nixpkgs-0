From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t4kcommon: fix build with gcc15
Date: Fri, 20 Feb 2026 20:42:31 +0000
Message-ID: <492577.patch.5fb1af68e048@nixpkgs.nixlore.dev>
In-Reply-To: <492577@nixpkgs.nixlore.dev>
References: <492577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492577/commits/5fb1af68e048af5bce453bea1747800da07d2c28
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add -std=gnu17 compiler flag to fix build.

This fixes reverse dependency tuxtype.
---
 pkgs/by-name/t4/t4kcommon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/t4/t4kcommon/package.nix b/pkgs/by-name/t4/t4kcommon/package.nix
index ab98679d6bc2..4a6475884463 100644
--- a/pkgs/by-name/t4/t4kcommon/package.nix
+++ b/pkgs/by-name/t4/t4kcommon/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   # gcc-10. Otherwise build fails as:
   #   ld: CMakeFiles/t4k_common.dir/t4k_throttle.c.o:(.bss+0x0): multiple definition of
   #     `wrapped_lines'; CMakeFiles/t4k_common.dir/t4k_audio.c.o:(.bss+0x0): first defined here
-  env.NIX_CFLAGS_COMPILE = "-fcommon -DGNULIB_UNISTR_U8_MBTOUC_UNSAFE -Wno-incompatible-pointer-types";
+  env.NIX_CFLAGS_COMPILE = "-fcommon -DGNULIB_UNISTR_U8_MBTOUC_UNSAFE -Wno-incompatible-pointer-types -std=gnu17";
 
   nativeBuildInputs = [
     cmake
