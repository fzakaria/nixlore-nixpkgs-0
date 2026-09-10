From: =?utf-8?q?Ali_Ahmet_Memi=C5=9F?= <aliamemis@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] or1k-newlib: 0-unstable-2018-11-05 -> 4.5.0-20250328
Date: Thu, 10 Sep 2026 19:14:46 +0000
Message-ID: <561976.patch.f23429e79c08@nixpkgs.nixlore.dev>
In-Reply-To: <561976@nixpkgs.nixlore.dev>
References: <561976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561976/commits/f23429e79c08a3fdd8cdd2f946ce25193c27b24c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update to the or1k-4.5.0-20250328 upstream tag, which includes the
  __OR1K_MULTICORE__ build fix and the newlib 4.5.0 snapshot
- move to pkgs/by-name
- use finalAttrs and fetchFromGitHub's tag argument
- add description, license and platforms to meta
- adopt as maintainer
---
 pkgs/by-name/or/or1k-newlib/package.nix | 62 +++++++++++++++++++++++++
 pkgs/development/misc/or1k/newlib.nix   | 50 --------------------
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 62 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/or/or1k-newlib/package.nix
 delete mode 100644 pkgs/development/misc/or1k/newlib.nix

diff --git a/pkgs/by-name/or/or1k-newlib/package.nix b/pkgs/by-name/or/or1k-newlib/package.nix
new file mode 100644
index 000000000000..a3e717482bab
--- /dev/null
+++ b/pkgs/by-name/or/or1k-newlib/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  stdenvNoLibc,
+  buildPackages,
+  texinfo,
+}:
+
+stdenvNoLibc.mkDerivation (finalAttrs: {
+  pname = "or1k-newlib";
+  version = "4.5.0-20250328";
+
+  src = fetchFromGitHub {
+    owner = "openrisc";
+    repo = "newlib";
+    tag = "or1k-${finalAttrs.version}";
+    hash = "sha256-yQAd+Dbz4F6fNTEq4URUVGLWv2oS54e7YqccUc2sxS0=";
+  };
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
+  nativeBuildInputs = [
+    texinfo # for makeinfo, needed by libgloss/doc
+  ];
+
+  # newlib expects CC to build for build platform, not host platform
+  preConfigure = ''
+    export CC=cc
+  '';
+
+  configurePlatforms = [
+    "build"
+    "target"
+  ];
+  configureFlags = [
+    "--host=${stdenv.buildPlatform.config}"
+
+    "--disable-newlib-supplied-syscalls"
+    "--disable-nls"
+    "--enable-newlib-io-long-long"
+    "--enable-newlib-register-fini"
+    "--enable-newlib-retargetable-locking"
+  ];
+
+  dontDisableStatic = true;
+
+  passthru = {
+    incdir = "/${stdenv.targetPlatform.config}/include";
+    libdir = "/${stdenv.targetPlatform.config}/lib";
+  };
+
+  meta = {
+    description = "Newlib C library with OpenRISC 1000 (or1k) support";
+    homepage = "https://github.com/openrisc/newlib";
+    # same licensing situation as the plain newlib package:
+    # COPYING, COPYING.LIB, COPYING.LIBGLOSS, COPYING.NEWLIB, COPYING3
+    license = lib.licenses.gpl2Plus;
+    platforms = [ "or1k-none" ];
+    maintainers = with lib.maintainers; [ lrfe ];
+  };
+})
diff --git a/pkgs/development/misc/or1k/newlib.nix b/pkgs/development/misc/or1k/newlib.nix
deleted file mode 100644
index 4ea6471eeacf..000000000000
--- a/pkgs/development/misc/or1k/newlib.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  stdenvNoLibc,
-  buildPackages,
-}:
-
-stdenvNoLibc.mkDerivation {
-  pname = "or1k-newlib";
-  version = "0-unstable-2018-11-05";
-
-  src = fetchFromGitHub {
-    owner = "openrisc";
-    repo = "newlib";
-    rev = "8ac94ca7bbe4ceddafe6583ee4766d3c15b18ac8";
-    sha256 = "0hzhijmry5slpp6x12pgng8v7jil3mn18ahrhnw431lqrs1cma0s";
-  };
-
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-
-  # newlib expects CC to build for build platform, not host platform
-  preConfigure = ''
-    export CC=cc
-  '';
-
-  configurePlatforms = [
-    "build"
-    "target"
-  ];
-  configureFlags = [
-    "--host=${stdenv.buildPlatform.config}"
-
-    "--disable-newlib-supplied-syscalls"
-    "--disable-nls"
-    "--enable-newlib-io-long-long"
-    "--enable-newlib-register-fini"
-    "--enable-newlib-retargetable-locking"
-  ];
-
-  dontDisableStatic = true;
-
-  passthru = {
-    incdir = "/${stdenv.targetPlatform.config}/include";
-    libdir = "/${stdenv.targetPlatform.config}/lib";
-  };
-
-  meta = {
-    homepage = "https://github.com/openrisc/newlib";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6aa45df9de36..47f26225f0e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4689,8 +4689,6 @@ with pkgs;
 
   vc4-newlib = callPackage ../development/misc/vc4/newlib.nix { };
 
-  or1k-newlib = callPackage ../development/misc/or1k/newlib.nix { };
-
   ### DEVELOPMENT / TOOLS
 
   inherit (callPackage ../development/tools/alloy { })
