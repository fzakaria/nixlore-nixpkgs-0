From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orangefs: migrate to by-name
Date: Mon, 04 Aug 2025 15:10:24 +0000
Message-ID: <430961.patch.a8e1129739f2@nixpkgs.nixlore.dev>
In-Reply-To: <430961@nixpkgs.nixlore.dev>
References: <430961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430961/commits/a8e1129739f29dccb709fa761eb21b8e13007f56
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

orangefs: refactor package definitions
---
 pkgs/by-name/or/orangefs/package.nix        | 100 ++++++++++++++++++++
 pkgs/tools/filesystems/orangefs/default.nix | 100 --------------------
 pkgs/top-level/all-packages.nix             |   2 -
 3 files changed, 100 insertions(+), 102 deletions(-)
 create mode 100644 pkgs/by-name/or/orangefs/package.nix
 delete mode 100644 pkgs/tools/filesystems/orangefs/default.nix

diff --git a/pkgs/by-name/or/orangefs/package.nix b/pkgs/by-name/or/orangefs/package.nix
new file mode 100644
index 000000000000..b6118d73d3d2
--- /dev/null
+++ b/pkgs/by-name/or/orangefs/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  bison,
+  flex,
+  autoreconfHook,
+  openssl,
+  db,
+  attr,
+  perl,
+  tcsh,
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "orangefs";
+  version = "2.9.8";
+
+  src = fetchurl {
+    url = "http://download.orangefs.org/current/source/orangefs-${finalAttrs.version}.tar.gz";
+    hash = "sha256-WJ97bEyOqblrYUJ/kAWtC+JYy0NwK0fZ8wTIEoyiXjA=";
+  };
+
+  patches = [
+    # Pull upstream fix for -fno-common toolchains
+    (fetchpatch {
+      name = "fno-common.patch";
+      url = "https://github.com/waltligon/orangefs/commit/f472beb50356bea657d1c32f1ca8a73e4718fd57.patch";
+      hash = "sha256-UTUIVBFW+y5P42T7somLi9uDMoLI69Yik9W/3pwLWEk=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    bison
+    flex
+    perl
+    autoreconfHook
+  ];
+  buildInputs = [
+    openssl
+    db
+    attr
+    tcsh
+  ];
+
+  postPatch = ''
+    # Issue introduced by attr-2.4.48
+    substituteInPlace src/apps/user/ofs_setdirhint.c --replace attr/xattr.h sys/xattr.h
+
+    # Do not try to install empty sysconfdir
+    substituteInPlace Makefile.in --replace 'install -d $(sysconfdir)' ""
+
+    # perl interpreter needs to be fixed or build fails
+    patchShebangs ./src/apps/admin/pvfs2-genconfig
+
+    # symlink points to a location in /usr
+    rm ./src/client/webpack/ltmain.sh
+  '';
+
+  configureFlags = [
+    "--sysconfdir=/etc/orangefs"
+    "--enable-shared"
+    "--enable-fast"
+    "--with-ssl=${lib.getDev openssl}"
+  ];
+
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    # install useful helper scripts
+    install examples/keys/pvfs2-gen-keys.sh $out/bin
+  '';
+
+  postFixup = ''
+    for f in pvfs2-getmattr pvfs2-setmattr; do
+      substituteInPlace $out/bin/$f --replace '#!/bin/csh' '#!${tcsh}/bin/tcsh'
+    done
+
+    sed -i 's:openssl:${openssl}/bin/openssl:' $out/bin/pvfs2-gen-keys.sh
+  '';
+
+  passthru.tests = { inherit (nixosTests) orangefs; };
+
+  meta = {
+    description = "Scale-out network file system for use on high-end computing systems";
+    homepage = "http://www.orangefs.org/";
+    license = with lib.licenses; [
+      asl20
+      bsd3
+      gpl2Only
+      lgpl21
+      lgpl21Plus
+      openldap
+    ];
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ markuskowa ];
+  };
+})
diff --git a/pkgs/tools/filesystems/orangefs/default.nix b/pkgs/tools/filesystems/orangefs/default.nix
deleted file mode 100644
index 69080eec167e..000000000000
--- a/pkgs/tools/filesystems/orangefs/default.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  bison,
-  flex,
-  autoreconfHook,
-  openssl,
-  db,
-  attr,
-  perl,
-  tcsh,
-  nixosTests,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "orangefs";
-  version = "2.9.8";
-
-  src = fetchurl {
-    url = "http://download.orangefs.org/current/source/orangefs-${version}.tar.gz";
-    sha256 = "0c2yla615j04ygclfavh8g5miqhbml2r0zs2c5mvkacf9in7p7sq";
-  };
-
-  patches = [
-    # Pull upstream fix for -fno-common toolchains
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/waltligon/orangefs/commit/f472beb50356bea657d1c32f1ca8a73e4718fd57.patch";
-      sha256 = "0jaq1ffdxgymjciddsy8h8r87nwbif4v5yv4wd7jxysn25a0hdai";
-    })
-  ];
-
-  nativeBuildInputs = [
-    bison
-    flex
-    perl
-    autoreconfHook
-  ];
-  buildInputs = [
-    openssl
-    db
-    attr
-    tcsh
-  ];
-
-  postPatch = ''
-    # Issue introduced by attr-2.4.48
-    substituteInPlace src/apps/user/ofs_setdirhint.c --replace attr/xattr.h sys/xattr.h
-
-    # Do not try to install empty sysconfdir
-    substituteInPlace Makefile.in --replace 'install -d $(sysconfdir)' ""
-
-    # perl interpreter needs to be fixed or build fails
-    patchShebangs ./src/apps/admin/pvfs2-genconfig
-
-    # symlink points to a location in /usr
-    rm ./src/client/webpack/ltmain.sh
-  '';
-
-  configureFlags = [
-    "--sysconfdir=/etc/orangefs"
-    "--enable-shared"
-    "--enable-fast"
-    "--with-ssl=${lib.getDev openssl}"
-  ];
-
-  enableParallelBuilding = true;
-
-  postInstall = ''
-    # install useful helper scripts
-    install examples/keys/pvfs2-gen-keys.sh $out/bin
-  '';
-
-  postFixup = ''
-    for f in pvfs2-getmattr pvfs2-setmattr; do
-      substituteInPlace $out/bin/$f --replace '#!/bin/csh' '#!${tcsh}/bin/tcsh'
-    done
-
-    sed -i 's:openssl:${openssl}/bin/openssl:' $out/bin/pvfs2-gen-keys.sh
-  '';
-
-  passthru.tests = { inherit (nixosTests) orangefs; };
-
-  meta = with lib; {
-    description = "Scale-out network file system for use on high-end computing systems";
-    homepage = "http://www.orangefs.org/";
-    license = with licenses; [
-      asl20
-      bsd3
-      gpl2Only
-      lgpl21
-      lgpl21Plus
-      openldap
-    ];
-    platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ markuskowa ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 43af51567661..6d387e9fb938 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3971,8 +3971,6 @@ with pkgs;
   opl3bankeditor = libsForQt5.callPackage ../tools/audio/opl3bankeditor { };
   opn2bankeditor = libsForQt5.callPackage ../tools/audio/opl3bankeditor/opn2bankeditor.nix { };
 
-  orangefs = callPackage ../tools/filesystems/orangefs { };
-
   osl = libsForQt5.callPackage ../development/compilers/osl {
     libclang = llvmPackages_19.libclang;
     clang = clang_19;
