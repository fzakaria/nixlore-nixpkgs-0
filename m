From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus_cplusplus: enable strictDeps, enable structuredAttrs, use sri hashes, finalAttrs
Date: Thu, 10 Dec 2026 11:39:26 +0000
Message-ID: <600303.patch.3ac1e5a7acb0@nixpkgs.nixlore.dev>
In-Reply-To: <600303@nixpkgs.nixlore.dev>
References: <600303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600303/commits/3ac1e5a7acb0a097c0a365c904859eb8ae80f9a4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus_cplusplus/package.nix | 25 ++++++++++++++++------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/db/dbus_cplusplus/package.nix b/pkgs/by-name/db/dbus_cplusplus/package.nix
index fdeccefdebbd..03a612f5d72e 100644
--- a/pkgs/by-name/db/dbus_cplusplus/package.nix
+++ b/pkgs/by-name/db/dbus_cplusplus/package.nix
@@ -7,16 +7,17 @@
   glib,
   pkg-config,
   expat,
+  testers,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dbus-cplusplus";
   version = "0.9.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/dbus-cplusplus/dbus-c%2B%2B/0.9.0/libdbus-c%2B%2B-0.9.0.tar.gz";
-    name = "${pname}-${version}.tar.gz";
-    sha256 = "0qafmy2i6dzx4n1dqp6pygyy6gjljnb7hwjcj2z11c1wgclsq4dw";
+    name = "dbus-cplusplus-${finalAttrs.version}.tar.gz";
+    hash = "sha256-vBGsKXs8sBC+kExyeJaVVD7j/fPXXNyCJf03E4WvTmE=";
   };
 
   patches = [
@@ -25,17 +26,17 @@ stdenv.mkDerivation rec {
       url =
         "https://gitweb.gentoo.org/repo/gentoo.git/plain/dev-libs/"
         + "dbus-c++/files/dbus-c++-0.9.0-gcc-4.7.patch?id=dec60bb6900d6ebdaaa6aa1dcb845b30b739f9b5";
-      sha256 = "0rwcz9pvc13b3yfr0lkifnfz0vb5q6dg240bzgf37ni4s8rpc72g";
+      hash = "sha256-Txx2M9Ik2jPc+wsQ8ZrBZW3wnXVxUpCdH2sEtm/6jGc=";
     })
     (fetchpatch {
       name = "writechar.patch"; # since gcc7
       url = "https://src.fedoraproject.org/rpms/dbus-c++/raw/9f515ace0594c8b2b9f0d41ffe71bc5b78d30eee/f/dbus-c++-writechar.patch";
-      sha256 = "1kkg4gbpm4hp87l25zw2a3r9c58g7vvgzcqgiman734i66zsbb9l";
+      hash = "sha256-NK2lvzGRjGNVjQ+z//Y+DxWW8lCC/yLoQReSetcjb84=";
     })
     (fetchpatch {
       name = "threading.patch"; # since gcc7
       url = "https://src.fedoraproject.org/rpms/dbus-c++/raw/9f515ace0594c8b2b9f0d41ffe71bc5b78d30eee/f/dbus-c++-threading.patch";
-      sha256 = "1h362anx3wyxm5lq0v8girmip1jmkdbijrmbrq7k5pp47zkhwwrq";
+      hash = "sha256-OHMO5z/k3jIPzqtmGVebVYYba44PbYBpqd3z0a0SZsA=";
     })
     (fetchpatch {
       name = "template-operators.patch"; # since gcc12
@@ -66,6 +67,8 @@ stdenv.mkDerivation rec {
     expat
   ];
 
+  strictDeps = true;
+
   configureFlags = [
     "--disable-ecore"
     "--disable-tests"
@@ -76,11 +79,19 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://dbus-cplusplus.sourceforge.net";
     description = "C++ API for D-BUS";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = [ ];
+    pkgConfigModules = [
+      "dbus-c++-1"
+      "dbus-c++-glib-1"
+    ];
   };
-}
+})
