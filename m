From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] casync: drop fuse as optional dependency
Date: Wed, 24 Jun 2026 12:31:21 +0000
Message-ID: <534923.patch.c3fb5c66a30a@nixpkgs.nixlore.dev>
In-Reply-To: <534923@nixpkgs.nixlore.dev>
References: <534923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534923/commits/c3fb5c66a30aa8143df533d9f22d95124c6e260f
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/casync/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ca/casync/package.nix b/pkgs/by-name/ca/casync/package.nix
index 9a1c009ab9b3..3fa5d1b97e5d 100644
--- a/pkgs/by-name/ca/casync/package.nix
+++ b/pkgs/by-name/ca/casync/package.nix
@@ -9,12 +9,11 @@
   sphinx,
   acl,
   curl,
-  fuse,
   libselinux,
   udev,
   xz,
   zstd,
-  fuseSupport ? true,
+  fuseSupport ? false,
   selinuxSupport ? true,
   udevSupport ? true,
   glibcLocales,
@@ -22,6 +21,10 @@
   udevCheckHook,
 }:
 
+assert lib.assertMsg (
+  !fuseSupport
+) "'fuseSupport' is not supported anymore, as it depends on fuse2, which is deprecated";
+
 stdenv.mkDerivation {
   pname = "casync";
   version = "2-unstable-2023-10-16";
@@ -39,7 +42,6 @@ stdenv.mkDerivation {
     xz
     zstd
   ]
-  ++ lib.optionals fuseSupport [ fuse ]
   ++ lib.optionals selinuxSupport [ libselinux ]
   ++ lib.optionals udevSupport [ udev ];
   nativeBuildInputs = [
@@ -66,10 +68,11 @@ stdenv.mkDerivation {
 
   env.PKG_CONFIG_UDEV_UDEVDIR = "lib/udev";
 
-  mesonFlags =
-    lib.optionals (!fuseSupport) [ "-Dfuse=false" ]
-    ++ lib.optionals (!udevSupport) [ "-Dudev=false" ]
-    ++ lib.optionals (!selinuxSupport) [ "-Dselinux=false" ];
+  mesonFlags = [
+    "-Dfuse=false"
+  ]
+  ++ lib.optionals (!udevSupport) [ "-Dudev=false" ]
+  ++ lib.optionals (!selinuxSupport) [ "-Dselinux=false" ];
 
   doCheck = true;
   preCheck = ''
