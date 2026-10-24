From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gvfs: remove libgcrypt dependency
Date: Sat, 24 Oct 2026 14:16:07 +0000
Message-ID: <578332.patch.59a109a7a78b@nixpkgs.nixlore.dev>
In-Reply-To: <578332@nixpkgs.nixlore.dev>
References: <578332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578332/commits/59a109a7a78bedd25f58ce8f6b6f50e8d5ac080c
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is doen as libgcrypt is only used fro AFP and AFP was disabled recently: https://github.com/GNOME/gvfs/blob/1c4508545b4814672f43c048b835136606c800cb/meson_options.txt#L9
---
 pkgs/by-name/gv/gvfs/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/gv/gvfs/package.nix b/pkgs/by-name/gv/gvfs/package.nix
index b681e59170e0..a325a1b12c83 100644
--- a/pkgs/by-name/gv/gvfs/package.nix
+++ b/pkgs/by-name/gv/gvfs/package.nix
@@ -12,7 +12,6 @@
   udevSupport ? stdenv.hostPlatform.isLinux,
   libgudev,
   udisks,
-  libgcrypt,
   libcap,
   polkit,
   libgphoto2,
@@ -77,7 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    libgcrypt
     dbus
     libgphoto2
     avahi
@@ -111,6 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     "-Dsystemduserunitdir=${placeholder "out"}/lib/systemd/user"
     "-Dtmpfilesdir=no"
+    "-Dgcrypt=false"
   ]
   ++ lib.optionals (!udevSupport) [
     "-Dgudev=false"
