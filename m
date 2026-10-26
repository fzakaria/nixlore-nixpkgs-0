From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libconfig: remove cmakeFlags
Date: Mon, 26 Oct 2026 22:38:19 +0000
Message-ID: <579423.patch.55fab128cf82@nixpkgs.nixlore.dev>
In-Reply-To: <579423@nixpkgs.nixlore.dev>
References: <579423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579423/commits/55fab128cf82add99f6e2375157180b6b803dbd4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without cmake as a dependency this does nothing
---
 pkgs/by-name/li/libconfig/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/libconfig/package.nix b/pkgs/by-name/li/libconfig/package.nix
index 934f4307a1d7..b144e0c527a1 100644
--- a/pkgs/by-name/li/libconfig/package.nix
+++ b/pkgs/by-name/li/libconfig/package.nix
@@ -24,8 +24,6 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optional (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isStatic) "--disable-examples"
     ++ lib.optional (!finalAttrs.finalPackage.doCheck) "--disable-tests";
 
-  cmakeFlags = lib.optionals (!finalAttrs.finalPackage.doCheck) [ "-DBUILD_TESTS:BOOL=OFF" ];
-
   __structuredAttrs = true;
 
   meta = {
