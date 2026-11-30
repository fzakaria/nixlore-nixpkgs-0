From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neon: enable __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 07:12:28 +0000
Message-ID: <595430.patch.e7b4c6baf5ed@nixpkgs.nixlore.dev>
In-Reply-To: <595430@nixpkgs.nixlore.dev>
References: <595430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595430/commits/e7b4c6baf5ed383157cc68b0d0fbad88f300616b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ne/neon/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ne/neon/package.nix b/pkgs/by-name/ne/neon/package.nix
index c5d287f27097..662e13bddcf7 100644
--- a/pkgs/by-name/ne/neon/package.nix
+++ b/pkgs/by-name/ne/neon/package.nix
@@ -11,6 +11,7 @@
   static ? stdenv.hostPlatform.isStatic,
   shared ? !stdenv.hostPlatform.isStatic,
   bash,
+  testers,
 }:
 
 assert compressionSupport -> zlib != null;
@@ -21,13 +22,13 @@ let
   inherit (lib) optionals;
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "0.37.1";
   pname = "neon";
 
   src = fetchurl {
-    url = "https://notroj.github.io/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-qZtyYlJaRU0QZc923RckD9gI38TvFWNpkP+DpdDZ50A=";
+    url = "https://notroj.github.io/neon/neon-${finalAttrs.version}.tar.gz";
+    hash = "sha256-qZtyYlJaRU0QZc923RckD9gI38TvFWNpkP+DpdDZ50A=";
   };
 
   patches = optionals stdenv.hostPlatform.isDarwin [ ./darwin-fix-configure.patch ];
@@ -41,6 +42,7 @@ stdenv.mkDerivation rec {
   ++ lib.optional compressionSupport zlib;
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   configureFlags = [
     (lib.enableFeature shared "shared")
@@ -53,14 +55,18 @@ stdenv.mkDerivation rec {
     export PKG_CONFIG="$(command -v "$PKG_CONFIG")"
   '';
 
-  passthru = { inherit compressionSupport sslSupport; };
+  passthru = {
+    inherit compressionSupport sslSupport;
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
 
   meta = {
     description = "HTTP and WebDAV client library";
     mainProgram = "neon-config";
     homepage = "https://notroj.github.io/neon/";
-    changelog = "https://github.com/notroj/${pname}/blob/${version}/NEWS";
+    changelog = "https://github.com/notroj/neon/blob/${finalAttrs.version}/NEWS";
     platforms = lib.platforms.unix;
     license = lib.licenses.lgpl2;
+    pkgConfigModules = [ "neon" ];
   };
-}
+})
