From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libdvdcss: modernize
Date: Thu, 12 Nov 2026 20:25:41 +0000
Message-ID: <587361.patch.842fa4f5c034@nixpkgs.nixlore.dev>
In-Reply-To: <587361@nixpkgs.nixlore.dev>
References: <587361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587361/commits/842fa4f5c03422688f085c3eed603c7cdb661e1d
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- set `__structuredAttrs` & `strictDeps`
- split `dev` & `doc` outputs
- add `passthru.tests.pkg-config` & `meta.pkgConfigModules`
---
 pkgs/by-name/li/libdvdcss/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/li/libdvdcss/package.nix b/pkgs/by-name/li/libdvdcss/package.nix
index dac50c6c439d..c6032ca19a72 100644
--- a/pkgs/by-name/li/libdvdcss/package.nix
+++ b/pkgs/by-name/li/libdvdcss/package.nix
@@ -4,12 +4,22 @@
   fetchFromGitLab,
   meson,
   ninja,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdvdcss";
   version = "1.5.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
   src = fetchFromGitLab {
     domain = "code.videolan.org";
     owner = "videolan";
@@ -23,11 +33,23 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
+  passthru = {
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage.dev;
+        versionCheck = true;
+      };
+    };
+  };
+
   meta = {
     homepage = "http://www.videolan.org/developers/libdvdcss.html";
     changelog = "https://code.videolan.org/videolan/libdvdcss/blob/${finalAttrs.src.tag}/NEWS";
     description = "Library for decrypting DVDs";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.unix;
+    pkgConfigModules = [
+      "libdvdcss"
+    ];
   };
 })
