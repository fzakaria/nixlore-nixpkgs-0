From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.libzfs: unpin zfs
Date: Mon, 16 Nov 2026 23:40:10 +0000
Message-ID: <589235.patch.4574f54715a1@nixpkgs.nixlore.dev>
In-Reply-To: <589235@nixpkgs.nixlore.dev>
References: <589235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589235/commits/4574f54715a1f211624f59033c454e76ea8e100b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libzfs/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/libzfs/default.nix b/pkgs/development/python-modules/libzfs/default.nix
index f03803c17213..4bafbc292e8f 100644
--- a/pkgs/development/python-modules/libzfs/default.nix
+++ b/pkgs/development/python-modules/libzfs/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cython,
   setuptools,
-  zfs_2_3,
+  zfs,
 }:
 
 buildPythonPackage rec {
@@ -36,14 +36,14 @@ buildPythonPackage rec {
   # and we don't actually use the generated install phase, so we can
   # just lie to it in this stupid way.
   configureFlags = [
-    "--prefix=${zfs_2_3.dev}"
+    "--prefix=${zfs.dev}"
   ];
 
   # The configure script also expects the compiler to just know where all the libraries are,
   # so we have to help it. Also Wno-error away some constness errors.
   env = {
-    NIX_CFLAGS_COMPILE = "-I${zfs_2_3.dev}/include/libzfs -I${zfs_2_3.dev}/include/libspl -Wno-error=incompatible-pointer-types";
-    NIX_CFLAGS_LINK = "-L${zfs_2_3}/lib";
+    NIX_CFLAGS_COMPILE = "-I${zfs.dev}/include/libzfs -I${zfs.dev}/include/libspl -Wno-error=incompatible-pointer-types";
+    NIX_CFLAGS_LINK = "-L${zfs}/lib";
   };
 
   pythonImportsCheck = [ "libzfs" ];
