From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liburing: enable strictDeps, structuredAttrs, add pkgConfigModules/testMetaPkgConfig
Date: Sat, 05 Dec 2026 15:57:31 +0000
Message-ID: <597988.patch.c6ffc35a229f@nixpkgs.nixlore.dev>
In-Reply-To: <597988@nixpkgs.nixlore.dev>
References: <597988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597988/commits/c6ffc35a229f00d84af0b7d5bc95bd284a070270
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liburing/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/li/liburing/package.nix b/pkgs/by-name/li/liburing/package.nix
index 3a2b38def83b..a09749885346 100644
--- a/pkgs/by-name/li/liburing/package.nix
+++ b/pkgs/by-name/li/liburing/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -15,6 +16,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-bSq4M28JRND4bdaIv/KXcCDB35cYM7gra1GVO3poWfc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   separateDebugInfo = true;
   enableParallelBuilding = true;
   # Upstream's configure script is not autoconf generated, but a hand written one.
@@ -51,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Userspace library for the Linux io_uring API";
     homepage = "https://github.com/axboe/liburing";
@@ -60,5 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
       thoughtpolice
       nickcao
     ];
+    pkgConfigModules = [
+      "liburing"
+      "liburing-ffi"
+    ];
   };
 })
