From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] gnome2.ORBit2: drop
Date: Thu, 23 Jul 2026 14:52:45 +0000
Message-ID: <544888.patch.542f87fb4b7f@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888/commits/542f87fb4b7fd09a28d1e80da472e39a37fc5d28
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ORBit2 was archived upstream after being last touched in July 2016. It
is also now unused in Nixpkgs.
---
 pkgs/desktops/gnome-2/default.nix             |   3 +-
 .../gnome-2/platform/ORBit2/default.nix       | 103 ---------------
 .../platform/ORBit2/implicit-int.patch        | 122 ------------------
 3 files changed, 1 insertion(+), 227 deletions(-)
 delete mode 100644 pkgs/desktops/gnome-2/platform/ORBit2/default.nix
 delete mode 100644 pkgs/desktops/gnome-2/platform/ORBit2/implicit-int.patch

diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
index ba20da082c7e..70abd89a459c 100644
--- a/pkgs/desktops/gnome-2/default.nix
+++ b/pkgs/desktops/gnome-2/default.nix
@@ -14,8 +14,6 @@ lib.makeScope pkgs.newScope (
       gettext = if stdenv.hostPlatform.isDarwin then pkgs.gettext else null;
     };
 
-    ORBit2 = callPackage ./platform/ORBit2 { };
-
     libart_lgpl = callPackage ./platform/libart_lgpl { };
 
     libglade = callPackage ./platform/libglade { };
@@ -75,5 +73,6 @@ lib.makeScope pkgs.newScope (
   libgnome = throw "gnome2.libgnome has been removed"; # 2024-06-27
   libgnomeui = throw "gnome2.libgnomeui has been removed"; # 2024-06-27
   libgtkhtml = throw "gnome2.libgtkhtml has been removed"; # 2023-01-15
+  ORBit2 = throw "gnome2.ORBit2 has been removed as it has been archived upstream since July 2016"; # 2026-07-23
   python_rsvg = throw "gnome2.python_rsvg has been removed"; # 2023-01-14
 }
diff --git a/pkgs/desktops/gnome-2/platform/ORBit2/default.nix b/pkgs/desktops/gnome-2/platform/ORBit2/default.nix
deleted file mode 100644
index 0308a3135396..000000000000
--- a/pkgs/desktops/gnome-2/platform/ORBit2/default.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  glib,
-  libIDL,
-  libintl,
-  buildPackages,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ORBit2";
-  version = "2.14.19";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/ORBit2/${lib.versions.majorMinor version}/ORBit2-${version}.tar.bz2";
-    sha256 = "0l3mhpyym9m5iz09fz0rgiqxl2ym6kpkwpsp1xrr4aa80nlh1jam";
-  };
-
-  strictDeps = true;
-
-  patches = [ ./implicit-int.patch ];
-
-  # Processing file orbit-interface.idl
-  # sh: gcc: not found
-  # output does not contain binaries for build
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [
-    pkg-config
-    libintl
-  ];
-  propagatedBuildInputs = [
-    glib
-    libIDL
-  ];
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals (stdenv.cc.isGNU && (lib.versionAtLeast (lib.getVersion stdenv.cc.cc) "14")) [
-      # the ./configure script is not compatible with gcc-14, not easy to
-      # regenerate without porting: https://github.com/NixOS/nixpkgs/issues/367694
-      "-Wno-error=implicit-int"
-      "-Wno-error=incompatible-pointer-types"
-    ]
-  );
-
-  configureFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    "--with-idl-compiler=${lib.getExe' buildPackages.gnome2.ORBit2 "orbit-idl-2"}"
-    # https://github.com/void-linux/void-packages/blob/e5856e02aa6ef7e4f2725afbff2915f89d39024b/srcpkgs/ORBit2/template#L17-L35
-    "ac_cv_alignof_CORBA_boolean=1"
-    "ac_cv_alignof_CORBA_char=1"
-    "ac_cv_alignof_CORBA_double=8"
-    "ac_cv_alignof_CORBA_float=4"
-    "ac_cv_alignof_CORBA_long=4"
-    "ac_cv_alignof_CORBA_long_double=8"
-    "ac_cv_alignof_CORBA_long_long=8"
-    "ac_cv_alignof_CORBA_octet=1"
-    "ac_cv_alignof_CORBA_short=2"
-    "ac_cv_alignof_CORBA_struct=1"
-    "ac_cv_alignof_CORBA_wchar=2"
-    "ac_cv_alignof_CORBA_pointer=${if stdenv.hostPlatform.is64bit then "8" else "4"}"
-  ];
-
-  preBuild = ''
-    sed 's/-DG_DISABLE_DEPRECATED//' -i linc2/src/Makefile
-  '';
-
-  preFixup = ''
-    moveToOutput "bin/orbit2-config" "$dev"
-  '';
-
-  # Parallel build fails due to missing internal library dependency:
-  #    libtool --tag=CC   --mode=link gcc ... -o orbit-name-server-2 ...
-  #    ld: cannot find libname-server-2.a: No such file or directory
-  # It happens because orbit-name-server-2 should have libname-server-2.a
-  # in _DEPENDENCIES but does not. Instead of fixing it and regenerating
-  # Makefile.in let's just disable parallel build.
-  enableParallelBuilding = false;
-
-  meta = {
-    homepage = "https://developer-old.gnome.org/ORBit2/";
-    description = "CORBA 2.4-compliant Object Request Broker";
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-
-    longDescription = ''
-      ORBit2 is a CORBA 2.4-compliant Object Request Broker (ORB) featuring
-      mature C, C++ and Python bindings. Bindings (in various degrees of
-      completeness) are also available for Perl, Lisp, Pascal, Ruby, and TCL;
-      others are in-progress. It supports POA, DII, DSI, TypeCode, Any, IR and
-      IIOP. Optional features including INS and threading are available. ORBit2
-      is engineered for the desktop workstation environment, with a focus on
-      performance, low resource usage, and security. The core ORB is written in
-      C, and runs under Linux, UNIX (BSD, Solaris, HP-UX, ...), and Windows.
-      ORBit2 is developed and released as open source software under GPL/LGPL.
-    '';
-  };
-}
diff --git a/pkgs/desktops/gnome-2/platform/ORBit2/implicit-int.patch b/pkgs/desktops/gnome-2/platform/ORBit2/implicit-int.patch
deleted file mode 100644
index b34ba2d47e25..000000000000
--- a/pkgs/desktops/gnome-2/platform/ORBit2/implicit-int.patch
+++ /dev/null
@@ -1,122 +0,0 @@
-Fix:
-
-error: type specifier missing, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit-int]
---- a/configure	2024-09-30 16:47:50.000000000 -0500
-+++ b/configure	2024-09-30 16:53:58.000000000 -0500
-@@ -12346,7 +12346,7 @@
-   cat confdefs.h - <<_ACEOF >conftest.$ac_ext
- /* end confdefs.h.  */
-  #include <stdio.h>
--             main ()
-+             int main(void)
-              {
-                return 0;
-              }
-@@ -12387,7 +12387,7 @@
- 			typedef struct {char s1;} CORBA_struct;
- 			typedef void *CORBA_pointer;
- 			struct test {char s1; CORBA_octet s2;};
--			main()
-+			int main(void)
- 			{
- 			FILE *f=fopen("conftestval", "w");
- 			if (!f) exit(1);
-@@ -12434,7 +12434,7 @@
- 			typedef struct {char s1;} CORBA_struct;
- 			typedef void *CORBA_pointer;
- 			struct test {char s1; CORBA_boolean s2;};
--			main()
-+			int main(void)
- 			{
- 			FILE *f=fopen("conftestval", "w");
- 			if (!f) exit(1);
-@@ -12481,7 +12481,7 @@
- 			typedef struct {char s1;} CORBA_struct;
- 			typedef void *CORBA_pointer;
- 			struct test {char s1; CORBA_char s2;};
--			main()
-+			int main(void)
- 			{
- 			FILE *f=fopen("conftestval", "w");
- 			if (!f) exit(1);
-@@ -12528,7 +12528,7 @@
- 			typedef struct {char s1;} CORBA_struct;
- 			typedef void *CORBA_pointer;
- 			struct test {char s1; CORBA_wchar s2;};
--			main()
-+			int main(void)
- 			{
- 			FILE *f=fopen("conftestval", "w");
- 			if (!f) exit(1);
-@@ -12575,7 +12575,7 @@
- 			typedef struct {char s1;} CORBA_struct;
- 			typedef void *CORBA_pointer;
- 			struct test {char s1; CORBA_short s2;};
--			main()
-+			int main(void)
- 			{
- 			FILE *f=fopen("conftestval", "w");
- 			if (!f) exit(1);
-@@ -12622,7 +12622,7 @@
- 			typedef struct {char s1;} CORBA_struct;
- 			typedef void *CORBA_pointer;
- 			struct test {char s1; CORBA_long s2;};
--			main()
-+			int main(void)
- 			{
- 			FILE *f=fopen("conftestval", "w");
- 			if (!f) exit(1);
-@@ -12669,7 +12669,7 @@
- 			typedef struct {char s1;} CORBA_struct;
- 			typedef void *CORBA_pointer;
- 			struct test {char s1; CORBA_long_long s2;};
--			main()
-+			int main(void)
- 			{
- 			FILE *f=fopen("conftestval", "w");
- 			if (!f) exit(1);
-@@ -12716,7 +12716,7 @@
- 			typedef struct {char s1;} CORBA_struct;
- 			typedef void *CORBA_pointer;
- 			struct test {char s1; CORBA_float s2;};
--			main()
-+			int main(void)
- 			{
- 			FILE *f=fopen("conftestval", "w");
- 			if (!f) exit(1);
-@@ -12763,7 +12763,7 @@
- 			typedef struct {char s1;} CORBA_struct;
- 			typedef void *CORBA_pointer;
- 			struct test {char s1; CORBA_double s2;};
--			main()
-+			int main(void)
- 			{
- 			FILE *f=fopen("conftestval", "w");
- 			if (!f) exit(1);
-@@ -12810,7 +12810,7 @@
- 			typedef struct {char s1;} CORBA_struct;
- 			typedef void *CORBA_pointer;
- 			struct test {char s1; CORBA_long_double s2;};
--			main()
-+			int main(void)
- 			{
- 			FILE *f=fopen("conftestval", "w");
- 			if (!f) exit(1);
-@@ -12857,7 +12857,7 @@
- 			typedef struct {char s1;} CORBA_struct;
- 			typedef void *CORBA_pointer;
- 			struct test {char s1; CORBA_struct s2;};
--			main()
-+			int main(void)
- 			{
- 			FILE *f=fopen("conftestval", "w");
- 			if (!f) exit(1);
-@@ -12904,7 +12904,7 @@
- 			typedef struct {char s1;} CORBA_struct;
- 			typedef void *CORBA_pointer;
- 			struct test {char s1; CORBA_pointer s2;};
--			main()
-+			int main(void)
- 			{
- 			FILE *f=fopen("conftestval", "w");
- 			if (!f) exit(1);
