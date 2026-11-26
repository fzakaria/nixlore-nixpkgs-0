From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] x265: add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 21:20:40 +0000
Message-ID: <593853.patch.4f0f85480375@nixpkgs.nixlore.dev>
In-Reply-To: <593853@nixpkgs.nixlore.dev>
References: <593853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593853/commits/4f0f85480375b36d38c41bde0c70a5654b27547a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x265/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
index 1f63a25afb86..4e0f9c739c7d 100644
--- a/pkgs/by-name/x2/x265/package.nix
+++ b/pkgs/by-name/x2/x265/package.nix
@@ -6,6 +6,7 @@
   fetchpatch2,
   cmake,
   nasm,
+  testers,
 
   # NUMA support enabled by default on NUMA platforms:
   numaSupport ? (
@@ -186,6 +187,8 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/bin/*.dll $out/lib
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -198,5 +201,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = [ ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "x265" ];
   };
 })
