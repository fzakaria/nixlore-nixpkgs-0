From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] snappy: add pkgConfigModules/cmakeConfigModules and tests
Date: Thu, 26 Nov 2026 14:41:57 +0000
Message-ID: <593666.patch.5bc5fc10761e@nixpkgs.nixlore.dev>
In-Reply-To: <593666@nixpkgs.nixlore.dev>
References: <593666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593666/commits/5bc5fc10761e5ce89546172347d3e90b47cf4b67
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snappy/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/sn/snappy/package.nix b/pkgs/by-name/sn/snappy/package.nix
index bb49260e7acf..0a7c8477a786 100644
--- a/pkgs/by-name/sn/snappy/package.nix
+++ b/pkgs/by-name/sn/snappy/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   fetchpatch,
+  testers,
   static ? stdenv.hostPlatform.isStatic,
 }:
 
@@ -72,6 +73,15 @@ stdenv.mkDerivation (finalAttrs: {
   # requires gbenchmark and gtest but it also installs them out $dev
   doCheck = false;
 
+  passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    tests.cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   __structuredAttrs = true;
 
   meta = {
@@ -79,5 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     description = "Compression/decompression library for very high speeds";
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "snappy" ];
+    cmakeConfigModules = [ "Snappy" ];
   };
 })
