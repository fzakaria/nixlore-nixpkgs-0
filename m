From: "Jon Hermansen" <jon@jh86.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngtcp2: avoid building examples on FreeBSD due to Linux-specific socket APIs
Date: Fri, 31 Oct 2025 21:54:11 +0000
Message-ID: <457365.patch.212ef28fc0e0@nixpkgs.nixlore.dev>
In-Reply-To: <457365@nixpkgs.nixlore.dev>
References: <457365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457365/commits/212ef28fc0e0b56a7f9cbef96722efa1e590987a
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ngtcp2 examples use Linux-specific socket options (IP_PKTINFO,
IPTOS_ECN_MASK, IP_RECVTOS) for packet metadata and ECN support that
are not available on FreeBSD.

Enable ENABLE_LIB_ONLY on FreeBSD to skip examples while building
the core library.
---
 pkgs/development/libraries/ngtcp2/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ngtcp2/default.nix b/pkgs/development/libraries/ngtcp2/default.nix
index 1f88deb6363f..49a2f417a0d5 100644
--- a/pkgs/development/libraries/ngtcp2/default.nix
+++ b/pkgs/development/libraries/ngtcp2/default.nix
@@ -39,7 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     # The examples try to link against `ngtcp2_crypto_ossl` and `ngtcp2` libraries.
     # This works in the dynamic case where the targets have the same name, but not here where they're suffixed with `_static`.
-    (lib.cmakeBool "ENABLE_LIB_ONLY" stdenv.hostPlatform.isStatic)
+    # Also, the examples depend on Linux-specific APIs, so we avoid them on FreeBSD too.
+    (lib.cmakeBool "ENABLE_LIB_ONLY" (stdenv.hostPlatform.isStatic || stdenv.hostPlatform.isFreeBSD))
     (lib.cmakeBool "ENABLE_SHARED_LIB" (!stdenv.hostPlatform.isStatic))
     (lib.cmakeBool "ENABLE_STATIC_LIB" stdenv.hostPlatform.isStatic)
   ];
