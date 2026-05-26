From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] filezilla: 3.69.6 -> 3.70.5
Date: Tue, 26 May 2026 21:36:23 +0000
Message-ID: <524601.patch.efa023cfd7da@nixpkgs.nixlore.dev>
In-Reply-To: <524601@nixpkgs.nixlore.dev>
References: <524601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524601/commits/efa023cfd7da281309475537d10a268f1b08191a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filezilla/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fi/filezilla/package.nix b/pkgs/by-name/fi/filezilla/package.nix
index b83886dcdbab..cdac22ff13a1 100644
--- a/pkgs/by-name/fi/filezilla/package.nix
+++ b/pkgs/by-name/fi/filezilla/package.nix
@@ -1,9 +1,10 @@
 {
   lib,
   stdenv,
-  fetchsvn,
+  fetchurl,
   autoreconfHook,
   dbus,
+  fzssh,
   gettext,
   gnutls,
   libfilezilla,
@@ -20,14 +21,15 @@
   xdg-utils,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "filezilla";
-  version = "3.69.6";
+  version = "3.70.5";
 
-  src = fetchsvn {
-    url = "https://svn.filezilla-project.org/svn/FileZilla3/trunk";
-    rev = "11365";
-    hash = "sha256-KJI+UxKiwmZfVG0CiS3lDnjz+YNjTy7IoTcOmlGkluk=";
+  src = fetchurl {
+    # Upstream download link was made unstable on purpose
+    # See https://trac.filezilla-project.org/ticket/13186
+    url = "https://sources.archlinux.org/other/filezilla/filezilla-${finalAttrs.version}.tar.xz";
+    hash = "sha256-d8FsJfsdlNUSlLAe/SDT5cwRmESFfktDmCrKa4mO5dY=";
   };
 
   configureFlags = [
@@ -44,6 +46,7 @@ stdenv.mkDerivation {
   buildInputs = [
     boost
     dbus
+    fzssh
     gettext
     gnutls
     libfilezilla
@@ -75,4 +78,4 @@ stdenv.mkDerivation {
       pSub
     ];
   };
-}
+})
