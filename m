From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] vmTools: refactor in a baseRHELFamilyPackages
Date: Wed, 11 Feb 2026 11:08:49 +0000
Message-ID: <489386.patch.4664110a34fd@nixpkgs.nixlore.dev>
In-Reply-To: <489386@nixpkgs.nixlore.dev>
References: <489386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489386/commits/4664110a34fdb22f6019dac52d42d6f8636ae2a7
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 58 ++++++-------------------------
 1 file changed, 10 insertions(+), 48 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 67a2ecc2c7cc..6c3e6ac21bc4 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1310,76 +1310,39 @@ let
     };
   };
 
-  # Common packages for Fedora images.
-  commonFedoraPackages = [
-    "annobin-plugin-gcc"
+  # Base packages for all RHEL-family distros (Fedora, CentOS Stream, Rocky, Alma, etc.)
+  baseRHELFamilyPackages = [
     "autoconf"
     "automake"
     "basesystem"
     "bzip2"
     "curl"
     "diffutils"
-    "fedora-release"
     "findutils"
     "gawk"
     "gcc-c++"
-    "gcc-plugin-annobin"
     "glibc-gconv-extra"
     "gzip"
     "make"
     "patch"
     "perl"
-    "pkgconf-pkg-config"
     "rpm"
     "rpm-build"
     "tar"
     "unzip"
   ];
 
-  commonCentOSStreamPackages = [
-    "autoconf"
-    "automake"
-    "basesystem"
-    "bzip2"
-    "centos-stream-release"
-    "curl"
-    "diffutils"
-    "findutils"
-    "gawk"
-    "gcc-c++"
+  commonFedoraPackages = baseRHELFamilyPackages ++ [
+    "annobin-plugin-gcc"
+    "fedora-release"
     "gcc-plugin-annobin"
-    "glibc-gconv-extra"
-    "gzip"
-    "make"
-    "patch"
-    "perl"
-    "pkgconf"
-    "rpm"
-    "rpm-build"
-    "tar"
-    "unzip"
+    "pkgconf-pkg-config"
   ];
 
-  commonRHELPackages = [
-    "autoconf"
-    "automake"
-    "basesystem"
-    "bzip2"
-    "curl"
-    "diffutils"
-    "findutils"
-    "gawk"
-    "gcc-c++"
-    "gzip"
-    "make"
-    "patch"
-    "perl"
-    "pkgconfig"
-    "procps-ng"
-    "rpm"
-    "rpm-build"
-    "tar"
-    "unzip"
+  commonCentOSStreamPackages = baseRHELFamilyPackages ++ [
+    "centos-stream-release"
+    "gcc-plugin-annobin"
+    "pkgconf"
   ];
 
   # Common packages for openSUSE images.
@@ -1485,7 +1448,6 @@ in
     commonDebianPackages
     commonFedoraPackages
     commonOpenSUSEPackages
-    commonRHELPackages
     createEmptyImage
     debClosureGenerator
     debDistros
