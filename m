From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmad: 0.15.1b -> 0.16.5, switch to new upstream
Date: Sun, 06 Sep 2026 04:21:38 +0000
Message-ID: <560413.patch.73bb9c6fcf0c@nixpkgs.nixlore.dev>
In-Reply-To: <560413@nixpkgs.nixlore.dev>
References: <560413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560413/commits/73bb9c6fcf0c5d2e1163e30a2752ba7ca50bad3e
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://codeberg.org/tenacityteam/libmad/src/tag/0.16.5/CHANGES
release: https://codeberg.org/tenacityteam/libmad/releases/tag/0.16.5

several distros seem to have migrated to this new upstream, and it seems
to have/obsolete all of the patches we were carrying earlier.

- debian: https://salsa.debian.org/multimedia-team/libmad/-/blob/8a9b2c6c22b9a14239e8d09621a44ace7a2c0005/debian/control#L11
- fedora: https://src.fedoraproject.org/rpms/libmad/blob/40182ca2fb1b5cf1a4a76e1e1e7aa588f3fe5c8c/f/libmad.spec#_8
- homebrew: https://github.com/Homebrew/homebrew-core/blob/b0996f840c3a6c53c8926ac31f43676061a84b7c/Formula/m/mad.rb#L3
- other ones too; see anything with 0.16.4/0.16.5 at https://repology.org/project/libmad/versions
---
 pkgs/by-name/li/libmad/package.nix | 75 +++++++++---------------------
 1 file changed, 23 insertions(+), 52 deletions(-)

diff --git a/pkgs/by-name/li/libmad/package.nix b/pkgs/by-name/li/libmad/package.nix
index e2054f281db0..98a437f470c0 100644
--- a/pkgs/by-name/li/libmad/package.nix
+++ b/pkgs/by-name/li/libmad/package.nix
@@ -1,9 +1,10 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  fetchpatch,
-  autoconf,
+  fetchFromCodeberg,
+  cmake,
+  ninja,
+  testers,
 
   # for passthru.tests
   audacity,
@@ -16,11 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmad";
-  version = "0.15.1b";
+  version = "0.16.5";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/mad/libmad-${finalAttrs.version}.tar.gz";
-    sha256 = "14460zhacxhswnzb36qfpd1f2wbk10qvksvm6wyq5hpvdgnw7ymv";
+  src = fetchFromCodeberg {
+    owner = "tenacityteam";
+    repo = "libmad";
+    tag = finalAttrs.version;
+    hash = "sha256-zfjfP5xiijRTVaYauVTY6Pwsq4XhjYMpHZ/aH0e5Tds=";
   };
 
   outputs = [
@@ -28,51 +31,14 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/openwrt/packages/raw/openwrt-19.07/libs/libmad/patches/001-mips_removal_h_constraint.patch";
-      sha256 = "0layswr6qg6axf4vyz6xrv73jwga34mkma3ifk9w9vrk41454hr5";
-    })
-    (fetchpatch {
-      url = "https://github.com/KaOSx/main/raw/1270b8080f37fb6cca562829a521991800b0a497/libmad/libmad.patch";
-      sha256 = "0rysq0sn3dfdz6pa6bfqkmk4ymc4rzk5ym7p16dyk37sldg1pbzs";
-    })
-    (fetchpatch {
-      url = "https://github.com/KaOSx/main/raw/1270b8080f37fb6cca562829a521991800b0a497/libmad/amd64-64bit.diff";
-      sha256 = "0mx56dmkbvw3zxnqd2hjng48q0d7q7473pns4n0ksdam29b0c5ar";
-    })
-    (fetchpatch {
-      name = "CVE-2017-8372-CVE-2017-8373.patch";
-      url = "https://github.com/openwrt/packages/raw/openwrt-19.07/libs/libmad/patches/102-CVE-2017-8373-CVE-2017-8372-md-size.patch";
-      sha256 = "0p6mkpn66h1ds8jvww28q4vlr58jwm58m9vb7pkvvyvy764agqnk";
-    })
-    (fetchpatch {
-      name = "CVE-2017-8374.patch";
-      url = "https://github.com/openwrt/packages/raw/openwrt-19.07/libs/libmad/patches/101-CVE-2017-8374-length-check.patch";
-      sha256 = "1j1ssxwmx9nfahzl62frbzck93xrjc2v3w30c12vmk29iflf1890";
-    })
-  ]
-  # optimize.diff is taken from https://projects.archlinux.org/svntogit/packages.git/tree/trunk/optimize.diff?h=packages/libmad
-  # It is included here in order to fix a build failure in Clang
-  # But it may be useful to fix other, currently unknown problems as well
-  ++ lib.optionals stdenv.cc.isClang [
-    (fetchpatch {
-      url = "https://github.com/KaOSx/main/raw/1270b8080f37fb6cca562829a521991800b0a497/libmad/optimize.diff";
-      sha256 = "0hcxzz9ql1fizyqbsgdchdwi7bvchfr72172j43hpyj53p0yabc6";
-    })
-  ];
-
-  # The -fforce-mem flag has been removed in GCC 4.3.
-  postPatch = ''
-    substituteInPlace configure.ac --replace "-fforce-mem" ""
-    substituteInPlace configure.ac --replace "arch=\"-march=i486\"" ""
-  '';
-
-  nativeBuildInputs = [ autoconf ];
-
   strictDeps = true;
 
-  preConfigure = "autoconf";
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  cmakeFlags = [ (lib.cmakeBool "EXAMPLE" false) ];
 
   passthru.tests = {
     inherit
@@ -83,15 +49,20 @@ stdenv.mkDerivation (finalAttrs: {
       vlc
       ;
     ocaml-mad = ocamlPackages.mad;
+    pkg-cconfig = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
   };
 
   __structuredAttrs = true;
 
   meta = {
-    homepage = "https://sourceforge.net/projects/mad/";
+    homepage = "https://codeberg.org/tenacityteam/libmad";
     description = "High-quality, fixed-point MPEG audio decoder supporting MPEG-1 and MPEG-2";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl2Plus;
     maintainers = [ ];
+    pkgConfigModules = [ "mad" ];
     platforms = lib.platforms.unix;
   };
 })
