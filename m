From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nilfs-utils: 2.2.12 -> 2.3.1
Date: Sun, 06 Sep 2026 20:51:53 +0000
Message-ID: <560688.patch.4a90049b1306@nixpkgs.nixlore.dev>
In-Reply-To: <560688@nixpkgs.nixlore.dev>
References: <560688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560688/commits/4a90049b13063bf91de860459420ea97d334e97e
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nilfs-utils/package.nix | 28 ++++++++++++-------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ni/nilfs-utils/package.nix b/pkgs/by-name/ni/nilfs-utils/package.nix
index 4b5679c33a95..9866d13c10f5 100644
--- a/pkgs/by-name/ni/nilfs-utils/package.nix
+++ b/pkgs/by-name/ni/nilfs-utils/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  pkg-config,
   libuuid,
   libselinux,
   e2fsprogs,
@@ -10,16 +11,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nilfs-utils";
-  version = "2.2.12";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "nilfs-dev";
     repo = "nilfs-utils";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-9IUuam5g24+eywEeNZET8TAvKJVevJBwHTHSwN9Tz58=";
+    hash = "sha256-Sqg1pERzxc6H7eMJGv3XTgiC3/KXu/hqqZzl1vxM6E8=";
   };
 
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
 
   buildInputs = [
     libuuid
@@ -27,21 +31,17 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    # Fix up hardcoded paths.
-    substituteInPlace lib/cleaner_exec.c --replace /sbin/ $out/bin/
-    substituteInPlace sbin/mkfs/mkfs.c --replace /sbin/ ${lib.getBin e2fsprogs}/bin/
+    substituteInPlace sbin/Makefile.am \
+      --replace-fail '$(badblocksdir)' '${lib.getBin e2fsprogs}/bin'
   '';
 
-  # According to upstream, libmount should be detected automatically but the
-  # build system fails to do this. This is likely a bug with their build system
-  # hence it is explicitly enabled here.
-  configureFlags = [ "--with-libmount" ];
-
-  installFlags = [
-    "sysconfdir=${placeholder "out"}/etc"
-    "root_sbindir=${placeholder "out"}/sbin"
+  configureFlags = [
+    "--with-libmount"
+    "--enable-usrmerge=bin"
   ];
 
+  installFlags = [ "sysconfdir=${placeholder "out"}/etc" ];
+
   # FIXME: https://github.com/NixOS/patchelf/pull/98 is in, but stdenv
   # still doesn't use it
   #
