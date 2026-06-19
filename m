From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmirage: remove pcre, add optional dependencies
Date: Fri, 19 Jun 2026 01:37:18 +0000
Message-ID: <533161.patch.abe1e7c6af31@nixpkgs.nixlore.dev>
In-Reply-To: <533161@nixpkgs.nixlore.dev>
References: <533161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533161/commits/abe1e7c6af31c8cb419fe7ea713d574872a33bc7
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- pcre hadn't been used
- we're now supporting more image formats
---
 pkgs/by-name/li/libmirage/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmirage/package.nix b/pkgs/by-name/li/libmirage/package.nix
index 9d1783fc9710..107ad7a7418e 100644
--- a/pkgs/by-name/li/libmirage/package.nix
+++ b/pkgs/by-name/li/libmirage/package.nix
@@ -6,12 +6,17 @@
   vala,
   glib,
   libsndfile,
+  flac,
+  libogg,
+  libvorbis,
+  libopus,
   zlib,
   bzip2,
   xz,
   libsamplerate,
+  libgcrypt,
+  libgpg-error,
   intltool,
-  pcre,
   util-linux,
   libselinux,
   libsepol,
@@ -37,10 +42,15 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     glib
     libsndfile
+    flac
+    libogg
+    libvorbis
     zlib
     bzip2
     xz
     libsamplerate
+    libgcrypt
+    libgpg-error
   ];
 
   nativeBuildInputs = [
@@ -52,7 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   propagatedBuildInputs = [
-    pcre
     util-linux
     libselinux
     libsepol
