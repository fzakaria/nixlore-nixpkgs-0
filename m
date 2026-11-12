From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libdvdread: modernize
Date: Thu, 12 Nov 2026 20:25:42 +0000
Message-ID: <587361.patch.f12cbaf9f31c@nixpkgs.nixlore.dev>
In-Reply-To: <587361@nixpkgs.nixlore.dev>
References: <587361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587361/commits/f12cbaf9f31c50be2ab2e83e8494c45aa63e99b8
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- set `__structuredAttrs` & `strictDeps`
- split `dev` & `doc` outputs
- add `passthru.tests.pkg-config` & `meta.pkgConfigModules`
---
 pkgs/by-name/li/libdvdread/package.nix | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libdvdread/package.nix b/pkgs/by-name/li/libdvdread/package.nix
index 0dd1fc1f66d6..a3c74cb6977a 100644
--- a/pkgs/by-name/li/libdvdread/package.nix
+++ b/pkgs/by-name/li/libdvdread/package.nix
@@ -6,12 +6,22 @@
   ninja,
   pkg-config,
   libdvdcss,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdvdread";
   version = "7.0.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
   src = fetchurl {
     url = "https://get.videolan.org/libdvdread/${finalAttrs.version}/libdvdread-${finalAttrs.version}.tar.xz";
     hash = "sha256-Lj4EowXBXDljqgOuG5qDwdI5iAAD/PPd6YbTlDNV1Ac=";
@@ -30,14 +40,26 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    ln -s dvdread $out/include/libdvdread
+    ln -s dvdread $dev/include/libdvdread
   '';
 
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
     homepage = "http://dvdnav.mplayerhq.hu/";
     description = "Library for reading DVDs";
     license = lib.licenses.gpl2;
     maintainers = [ lib.maintainers.wmertens ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [
+      "dvdread"
+    ];
   };
 })
