From: "Alessandro Di Federico" <ale.nix@clearmind.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] uclibc-ng: handle endianess explicitly
Date: Wed, 05 Nov 2025 20:43:17 +0000
Message-ID: <458935.patch.2eceab7950ed@nixpkgs.nixlore.dev>
In-Reply-To: <458935@nixpkgs.nixlore.dev>
References: <458935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458935/commits/2eceab7950edc531fe6a2186442a104f00d6c7e3
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Employ `isLittleEndian`/`isBigEndian` to configure uclibc endianess.
---
 pkgs/by-name/uc/uclibc-ng/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uc/uclibc-ng/package.nix b/pkgs/by-name/uc/uclibc-ng/package.nix
index e1396b34c2d0..24de1084cc53 100644
--- a/pkgs/by-name/uc/uclibc-ng/package.nix
+++ b/pkgs/by-name/uc/uclibc-ng/package.nix
@@ -54,11 +54,17 @@ let
   + lib.optionalString stdenv.hostPlatform.isEabi ''
     CONFIG_ARM_EABI y
   ''
-  + lib.optionalString stdenv.hostPlatform.isAarch32 ''
+  + lib.optionalString stdenv.hostPlatform.isLittleEndian ''
     ARCH_WANTS_BIG_ENDIAN n
     ARCH_BIG_ENDIAN n
     ARCH_WANTS_LITTLE_ENDIAN y
     ARCH_LITTLE_ENDIAN y
+  ''
+  + lib.optionalString stdenv.hostPlatform.isBigEndian ''
+    ARCH_WANTS_BIG_ENDIAN y
+    ARCH_BIG_ENDIAN y
+    ARCH_WANTS_LITTLE_ENDIAN n
+    ARCH_LITTLE_ENDIAN n
   '';
 in
 stdenv.mkDerivation (finalAttrs: {
