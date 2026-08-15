From: "roconnor" <roconnor@r6.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhash: disable compile-time SHA-NI for x86_64 compatibility
Date: Sat, 15 Aug 2026 03:29:51 +0000
Message-ID: <552869.patch.c43b1032e2c0@nixpkgs.nixlore.dev>
In-Reply-To: <552869@nixpkgs.nixlore.dev>
References: <552869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552869/commits/c43b1032e2c0accd1263e3ecaa7801ca23b349f0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/rhash/RHash/commit/e5b0cb6e7092798b14d2e4d85c49e6367a5f7432 rhash,
by default, hardcodes SHA-NI instructions at compile time.
However, these instructions are not available on older x86_64 CPUs.

In particular, rhash is a dependency of cmake, meaning that no cmake builds can run on CPUs
without SHA-NI instructions with the default configuration.

This patch disables SHA-NI in rhash.

Fixes https://github.com/NixOS/nixpkgs/issues/519825.

See also the parallel Debian fix:
https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1113938

(cherry picked from commit c18979f7b2d585ff869d16429675618584d1c1c5)
---
 pkgs/by-name/rh/rhash/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rh/rhash/package.nix b/pkgs/by-name/rh/rhash/package.nix
index adb2c682ce6d..e8ef05814fee 100644
--- a/pkgs/by-name/rh/rhash/package.nix
+++ b/pkgs/by-name/rh/rhash/package.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--ar=${stdenv.cc.targetPrefix}ar"
     "--target=${stdenv.hostPlatform.config}"
+    "--disable-shani"
     (lib.enableFeature enableStatic "static")
     (lib.enableFeature enableStatic "lib-static")
   ];
