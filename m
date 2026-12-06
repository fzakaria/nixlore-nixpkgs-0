From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngtcp2: fix build on netbsd
Date: Sun, 06 Dec 2026 20:13:29 +0000
Message-ID: <598440.patch.7d70f8254e89@nixpkgs.nixlore.dev>
In-Reply-To: <598440@nixpkgs.nixlore.dev>
References: <598440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598440/commits/7d70f8254e89873ad8cc241325fa990327ab79f1
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes pkgsCross.x86_64-netbsd.ngtcp2 build.
---
 pkgs/by-name/ng/ngtcp2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ng/ngtcp2/package.nix b/pkgs/by-name/ng/ngtcp2/package.nix
index a8096bc0e88b..b3be9612b843 100644
--- a/pkgs/by-name/ng/ngtcp2/package.nix
+++ b/pkgs/by-name/ng/ngtcp2/package.nix
@@ -45,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_LIB_ONLY" (
       stdenv.hostPlatform.isStatic
       || stdenv.hostPlatform.isFreeBSD
+      || stdenv.hostPlatform.isNetBSD
       || stdenv.hostPlatform.isCygwin
       || stdenv.hostPlatform.isWindows
     ))
