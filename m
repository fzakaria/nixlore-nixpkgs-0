From: "Rasheeq Azad" <rasheeqhere@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ntfs3g: use external FUSE
Date: Thu, 14 Aug 2025 00:53:21 +0000
Message-ID: <433527.patch.38d569438c49@nixpkgs.nixlore.dev>
In-Reply-To: <433527@nixpkgs.nixlore.dev>
References: <433527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433527/commits/38d569438c49d2c15a2c7e9665986094d85c5b94
X-GitHub-Login: howtonotwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Linux, by default, the ntfs-3g binaries attempt to perform mount() by
themselves (through the included libfuse-lite library). Thus, for an
unprivileged user to use ntfs-3g, the binaries must be setuid root. But
Nix clears the setuid bit on everything in the store, so ntfs-3g is
unusable except by root on Linux.

In order to let unprivileged users use ntfs-3g, configure the build to
use the "external" FUSE implementation pkgs.fuse, which arranges for its
own binaries to be setuid root.

An unprivileged user can now nix run nixpkgs#ntfs3g and it should mostly
"just work".

buildInputs is simplified because pkgs.fuse is already a conditional
that picks between macfuse-stubs (on Darwin) and fuse_2 (on Linux).
---
 pkgs/by-name/nt/ntfs3g/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nt/ntfs3g/package.nix b/pkgs/by-name/nt/ntfs3g/package.nix
index b6a177a92035..5d879a74b62d 100644
--- a/pkgs/by-name/nt/ntfs3g/package.nix
+++ b/pkgs/by-name/nt/ntfs3g/package.nix
@@ -12,6 +12,7 @@
   crypto ? false,
   libgcrypt,
   gnutls,
+  fuse,
 }:
 
 stdenv.mkDerivation rec {
@@ -35,13 +36,11 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gettext
     libuuid
+    fuse
   ]
   ++ lib.optionals crypto [
     gnutls
     libgcrypt
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    macfuse-stubs
   ];
 
   # Note: libgcrypt is listed here non-optionally because its m4 macros are
@@ -68,6 +67,7 @@ stdenv.mkDerivation rec {
     "--enable-extras"
     "--with-mount-helper=${mount}/bin/mount"
     "--with-umount-helper=${mount}/bin/umount"
+    "--with-fuse=external"
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     "--with-modprobe-helper=${kmod}/bin/modprobe"
