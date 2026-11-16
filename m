From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gperftools: add pkgConfigModules and testMetaPkgConfig
Date: Mon, 16 Nov 2026 20:16:09 +0000
Message-ID: <589155.patch.092cda677fc9@nixpkgs.nixlore.dev>
In-Reply-To: <589155@nixpkgs.nixlore.dev>
References: <589155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589155/commits/092cda677fc96f9d6186b3a89049a82bbefc080a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gperftools/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/gp/gperftools/package.nix b/pkgs/by-name/gp/gperftools/package.nix
index 44c6ab7a5299..532500e36cfb 100644
--- a/pkgs/by-name/gp/gperftools/package.nix
+++ b/pkgs/by-name/gp/gperftools/package.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   autoreconfHook,
   libunwind,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -55,6 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -64,5 +67,12 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ vcunat ];
+    pkgConfigModules = [
+      "libtcmalloc"
+      "libtcmalloc_debug"
+      "libtcmalloc_minimal"
+      "libtcmalloc_minimal_debug"
+      "libprofiler"
+    ];
   };
 })
