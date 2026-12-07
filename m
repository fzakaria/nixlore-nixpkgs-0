From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/51] xarcan: explicitly use openssl for SHA1
Date: Mon, 07 Dec 2026 22:57:55 +0000
Message-ID: <598990.patch.330f46de5f88@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/330f46de5f8898881812d8c2209c35a06ae935f3
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
