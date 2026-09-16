From: "im-secret-star" <im-secret-star@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] pkgs/build-support: use lib-based format detection in foreign package backend
Date: Wed, 16 Sep 2026 20:23:50 +0000
Message-ID: <564014.patch.1a4b1375aa77@nixpkgs.nixlore.dev>
In-Reply-To: <564014@nixpkgs.nixlore.dev>
References: <564014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564014/commits/1a4b1375aa770e63be51e61c31a5c123447db15f
X-GitHub-Login: im-secret-star
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/foreign-packages/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/foreign-packages/default.nix b/pkgs/build-support/foreign-packages/default.nix
index 5e726dad1326..0ce19a7d96e3 100644
--- a/pkgs/build-support/foreign-packages/default.nix
+++ b/pkgs/build-support/foreign-packages/default.nix
@@ -40,11 +40,11 @@
   gnused,
   gnugrep,
   gawk,
-  glibc,
 }:
 
 let
-  inherit (lib) optionalString;
+
+  inherit (lib) hasSuffix optionalString;
 
   bb = "${busybox}/bin/busybox"; # static busybox: /bin/sh + applets in the chroot
   toolsBins =
@@ -59,11 +59,11 @@ let
 
   detectFmt =
     u:
-    if (match ".*\\.deb$" u != null) then
+    if hasSuffix ".deb" u then
       "deb"
-    else if (match ".*\\.rpm$" u != null) then
+    else if hasSuffix ".rpm" u then
       "rpm"
-    else if (match ".*\\.pkg\\.tar\\..*" u != null) then
+    else if hasSuffix ".pkg.tar.zst" u || hasSuffix ".pkg.tar.xz" u then
       "pkgtar"
     else
       throw "foreign-packages: cannot detect the package format from URL '${u}'; set `format`.";
@@ -80,14 +80,14 @@ in
 
 let
   pkgSrc = if src != null then src else fetchurl { inherit url hash; };
-  fmt = if format != null then format else detectFmt (toString url);
+  fmt = if format != null then format else detectFmt "${url}";
   baseName =
     if name != null then
       name
     else if url != null then
-      baseNameOf url
+      lib.last (lib.splitString "/" url)
     else
-      src.name or (baseNameOf (toString src));
+      src.name or "package";
 in
 stdenv.mkDerivation {
   pname = "foreign-${baseName}";
