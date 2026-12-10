From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbs2b: enable strictDeps, enable structuredAttrs, modernize
Date: Thu, 10 Dec 2026 11:31:21 +0000
Message-ID: <600297.patch.9c1647db9299@nixpkgs.nixlore.dev>
In-Reply-To: <600297@nixpkgs.nixlore.dev>
References: <600297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600297/commits/9c1647db9299d4481d2a0c55c0622db1cbfe5531
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbs2b/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libbs2b/package.nix b/pkgs/by-name/li/libbs2b/package.nix
index bec0f9b918ec..399e4d765db1 100644
--- a/pkgs/by-name/li/libbs2b/package.nix
+++ b/pkgs/by-name/li/libbs2b/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   pkg-config,
   libsndfile,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -12,12 +13,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://sourceforge/bs2b/libbs2b-${finalAttrs.version}.tar.bz2";
-    sha256 = "0vz442kkjn2h0dlxppzi4m5zx8qfyrivq581n06xzvnyxi5rg6a7";
+    hash = "sha256-R5mXS+ze7t8NsAEVvGP2DqP+SyXx39tpA1BYOacg5G8=";
   };
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libsndfile ];
 
+  strictDeps = true;
+
   configureFlags = [
     # Required for cross-compilation.
     # Prevents linking error with 'undefined reference to rpl_malloc'.
@@ -27,10 +30,15 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   hardeningDisable = [ "format" ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://bs2b.sourceforge.net/";
     description = "Bauer stereophonic-to-binaural DSP library";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "libbs2b" ];
   };
 })
