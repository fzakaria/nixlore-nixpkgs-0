From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] build2: use libpkg-config
Date: Thu, 29 Oct 2026 06:09:15 +0000
Message-ID: <580394.patch.81c11c713a39@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/81c11c713a3958469b0294f9b7b09d3b06a7a5ea
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream forked libpkgconf because of frequent compatibility issues.
Fixes the breakage introduced through updating libpkgconf to 3.0.8.
---
 pkgs/by-name/bu/build2/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bu/build2/package.nix b/pkgs/by-name/bu/build2/package.nix
index 7e70389f408e..38916326c0ec 100644
--- a/pkgs/by-name/bu/build2/package.nix
+++ b/pkgs/by-name/bu/build2/package.nix
@@ -6,7 +6,7 @@
   fetchurl,
   fixDarwinDylibNames,
   libbutl,
-  libpkgconf,
+  libpkg-config,
   buildPackages,
   enableShared ? !stdenv.hostPlatform.isStatic,
   enableStatic ? !enableShared,
@@ -45,11 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
   disallowedReferences = [
     build2-bootstrap
     libbutl.dev
-    libpkgconf.dev
   ];
   buildInputs = [
     libbutl
-    libpkgconf
+    libpkg-config
   ];
 
   # Build2 uses @rpath on darwin
@@ -71,8 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   build2ConfigureFlags = [
     "config.bin.lib=${configSharedStatic enableShared enableStatic}"
-    "config.cc.poptions+=-I${lib.getDev libpkgconf}/include/pkgconf"
-    "config.build2.libpkgconf=true"
   ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
