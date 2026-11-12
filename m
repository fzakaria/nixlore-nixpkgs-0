From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libdvdnav: modernize
Date: Thu, 12 Nov 2026 20:25:43 +0000
Message-ID: <587361.patch.e394398de97b@nixpkgs.nixlore.dev>
In-Reply-To: <587361@nixpkgs.nixlore.dev>
References: <587361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587361/commits/e394398de97b2c6b515af340a7585054785056dd
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- set `__structuredAttrs` & `strictDeps`
- split `dev` & `doc` outputs
- add `passthru.tests.pkg-config` & `meta.pkgConfigModules`
---
 pkgs/by-name/li/libdvdnav/package.nix | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libdvdnav/package.nix b/pkgs/by-name/li/libdvdnav/package.nix
index ca7a7bbf0dfe..9317d128462f 100644
--- a/pkgs/by-name/li/libdvdnav/package.nix
+++ b/pkgs/by-name/li/libdvdnav/package.nix
@@ -4,12 +4,22 @@
   fetchurl,
   pkg-config,
   libdvdread,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdvdnav";
   version = "6.1.1";
 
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
     url = "https://get.videolan.org/libdvdnav/${finalAttrs.version}/libdvdnav-${finalAttrs.version}.tar.bz2";
     sha256 = "sha256-wZGnR1lH0yP/doDPksD7G+gjdwGIXzdlbGTQTpjRjUg=";
@@ -24,7 +34,18 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2;
     maintainers = [ lib.maintainers.wmertens ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [
+      "dvdnav"
+    ];
   };
 
-  passthru = { inherit libdvdread; };
+  passthru = {
+    inherit libdvdread;
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage.dev;
+        versionCheck = true;
+      };
+    };
+  };
 })
