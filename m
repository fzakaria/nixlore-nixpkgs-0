From: "Chris Hodapp" <chris@hodapp.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coreboot-toolchain: 25.03 -> 25.09
Date: Tue, 02 Dec 2025 06:57:18 +0000
Message-ID: <467044.patch.1f9ce39f2bdb@nixpkgs.nixlore.dev>
In-Reply-To: <467044@nixpkgs.nixlore.dev>
References: <467044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467044/commits/1f9ce39f2bdb44d8c2cb50f1cccabdbc04b484d2
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/coreboot-toolchain/default.nix  |  8 +++++---
 .../tools/misc/coreboot-toolchain/stable.nix   | 18 +++++++++---------
 2 files changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index 501edc0e60fa..4a8eb20ab3a5 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -26,12 +26,14 @@ let
 
       stdenvNoCC.mkDerivation (finalAttrs: {
         pname = "coreboot-toolchain-${arch}";
-        version = "25.03";
+        version = "25.09";
+
+        archives = ./stable.nix;
 
         src = fetchgit {
           url = "https://review.coreboot.org/coreboot";
           rev = finalAttrs.version;
-          hash = "sha256-zyfBQKVton+2vjYd6fqrUqkHY9bci411pujRGabvTjQ=";
+          hash = "sha256-GMLhGspaS+SsldYFwhMoxzpFgU6alm6WASv3lp/FRRY=";
           fetchSubmodules = false;
           leaveDotGit = true;
           postFetch = ''
@@ -63,7 +65,7 @@ let
           mkdir -p util/crossgcc/tarballs
 
           ${lib.concatMapStringsSep "\n" (file: "ln -s ${file.archive} util/crossgcc/tarballs/${file.name}") (
-            callPackage ./stable.nix { }
+            callPackage finalAttrs.archives { }
           )}
 
           patchShebangs util/genbuild_h/genbuild_h.sh
diff --git a/pkgs/development/tools/misc/coreboot-toolchain/stable.nix b/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
index d8ecb7b969d2..ffe9ffadf177 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
@@ -8,10 +8,10 @@
     };
   }
   {
-    name = "mpfr-4.2.1.tar.xz";
+    name = "mpfr-4.2.2.tar.xz";
     archive = fetchurl {
-      sha256 = "1cnb3y7y351qg6r7ynwsgaykm7l2a8zg2nlljs4rf9k778shfy17";
-      url = "mirror://gnu/mpfr/mpfr-4.2.1.tar.xz";
+      sha256 = "00ffqs0sssb81bx007d0k2wc7hsyxy4yiqil6xbais7p7qwa0yxn";
+      url = "mirror://gnu/mpfr/mpfr-4.2.2.tar.xz";
     };
   }
   {
@@ -29,17 +29,17 @@
     };
   }
   {
-    name = "binutils-2.43.1.tar.xz";
+    name = "binutils-2.44.tar.xz";
     archive = fetchurl {
-      sha256 = "1z9d2f0894xvjlfnvni4wbxnqgqd42j9x8wpnwc13if4lc145xqk";
-      url = "mirror://gnu/binutils/binutils-2.43.1.tar.xz";
+      sha256 = "0dvj6zs7fcfm5bln1k9ma1h96a4wqi79s3i4p7fnfgnnb7h1f86f";
+      url = "mirror://gnu/binutils/binutils-2.44.tar.xz";
     };
   }
   {
-    name = "acpica-unix-20241212.tar.gz";
+    name = "acpica-unix-20250404.tar.gz";
     archive = fetchurl {
-      sha256 = "0q8rqc9nxvyg4310rc93az04j01p91q7ipzvhl2722rrxv7q7jlx";
-      url = "https://github.com/acpica/acpica/releases/download/R2024_12_12/acpica-unix-20241212.tar.gz";
+      sha256 = "0593dicbdx5qcx13ari1c0rhsay09bwwsq6w94pcjbfbws4m92f0";
+      url = "https://downloadmirror.intel.com/852044/acpica-unix-20250404.tar.gz";
     };
   }
   {
