From: "Alessandro Di Federico" <ale.nix@clearmind.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] uclibc-ng: do not disable hardware floating point support for ARM
Date: Wed, 05 Nov 2025 20:43:15 +0000
Message-ID: <458935.patch.73146ea35c7f@nixpkgs.nixlore.dev>
In-Reply-To: <458935@nixpkgs.nixlore.dev>
References: <458935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458935/commits/73146ea35c7f50e768f0cd5550fa1ce3df9d19c2
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original author had probably in mind some specific device without
hardware floating point support.
---
 pkgs/by-name/uc/uclibc-ng/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/uc/uclibc-ng/package.nix b/pkgs/by-name/uc/uclibc-ng/package.nix
index 3019d0b38b07..c6aca9bbd3d1 100644
--- a/pkgs/by-name/uc/uclibc-ng/package.nix
+++ b/pkgs/by-name/uc/uclibc-ng/package.nix
@@ -57,7 +57,6 @@ let
     ARCH_BIG_ENDIAN n
     ARCH_WANTS_LITTLE_ENDIAN y
     ARCH_LITTLE_ENDIAN y
-    UCLIBC_HAS_FPU n
   '';
 in
 stdenv.mkDerivation (finalAttrs: {
