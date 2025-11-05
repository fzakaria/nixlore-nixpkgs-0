From: "Alessandro Di Federico" <ale@rev.ng>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] uclibc-ng: do not special case ARM cross-compilation
Date: Wed, 05 Nov 2025 20:43:14 +0000
Message-ID: <458935.patch.0aa8e281f294@nixpkgs.nixlore.dev>
In-Reply-To: <458935@nixpkgs.nixlore.dev>
References: <458935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458935/commits/0aa8e281f2945ec80fd446fff2e6b04fe3c3734c
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is unclear why this was being done.
The earliest source of detecting cross-compilation for ARM dates back to
d65fe65.
---
 pkgs/by-name/uc/uclibc-ng/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/uc/uclibc-ng/package.nix b/pkgs/by-name/uc/uclibc-ng/package.nix
index b95f901738cf..3019d0b38b07 100644
--- a/pkgs/by-name/uc/uclibc-ng/package.nix
+++ b/pkgs/by-name/uc/uclibc-ng/package.nix
@@ -51,7 +51,7 @@ let
   + lib.optionalString (stdenv.hostPlatform.gcc.float or "" == "soft") ''
     UCLIBC_HAS_FPU n
   ''
-  + lib.optionalString (stdenv.hostPlatform.isAarch32 && isCross) ''
+  + lib.optionalString stdenv.hostPlatform.isAarch32 ''
     CONFIG_ARM_EABI y
     ARCH_WANTS_BIG_ENDIAN n
     ARCH_BIG_ENDIAN n
