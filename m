From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xarcan: explicitly use openssl for SHA1
Date: Tue, 08 Dec 2026 13:22:09 +0000
Message-ID: <599242.patch.14c0b5162e62@nixpkgs.nixlore.dev>
In-Reply-To: <599242@nixpkgs.nixlore.dev>
References: <599242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599242/commits/14c0b5162e62d639ccb58b3266d6906a972e3f0e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes little sense to have three different cryptography backends if
only one will ever be used. Pick openssl.
---
 pkgs/by-name/xa/xarcan/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/xa/xarcan/package.nix b/pkgs/by-name/xa/xarcan/package.nix
index 6f7da8d1ccc9..f91828bda5df 100644
--- a/pkgs/by-name/xa/xarcan/package.nix
+++ b/pkgs/by-name/xa/xarcan/package.nix
@@ -14,8 +14,6 @@
   libxdmcp,
   libxfont_2,
   libdrm,
-  libgcrypt,
-  libmd,
   libselinux,
   libtirpc,
   libxcb,
@@ -24,7 +22,6 @@
   libgbm,
   mesa-gl-headers,
   meson,
-  nettle,
   ninja,
   openssl,
   pixman,
@@ -70,8 +67,6 @@ stdenv.mkDerivation (finalPackages: rec {
     libxdmcp
     libxfont_2
     libdrm
-    libgcrypt
-    libmd
     libselinux
     libtirpc
     libxcb
@@ -79,7 +74,6 @@ stdenv.mkDerivation (finalPackages: rec {
     libxshmfence
     libgbm
     mesa-gl-headers
-    nettle
     openssl
     pixman
     systemdLibs
@@ -111,6 +105,10 @@ stdenv.mkDerivation (finalPackages: rec {
     "--with-xkb-path=${xkeyboard_config}/share/X11/xkb"
   ];
 
+  mesonFlags = [
+    (lib.mesonOption "sha1" "libcrypto") # use openssl for sha1
+  ];
+
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
