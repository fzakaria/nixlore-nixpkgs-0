From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] varnish,varnishPackages: drop as EOL
Date: Tue, 13 Oct 2026 06:27:26 +0000
Message-ID: <573506.patch.8a8168d0da85@nixpkgs.nixlore.dev>
In-Reply-To: <573506@nixpkgs.nixlore.dev>
References: <573506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573506/commits/8a8168d0da8529bc753acbf3116e01503abf07c9
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/varnish/default.nix              | 135 ------------------
 pkgs/servers/varnish/modules.nix              |  58 --------
 pkgs/servers/varnish/packages.nix             |  11 --
 ...-fix-endian-h-compatibility-on-macos.patch |  43 ------
 ...plicate-os-code-definitions-on-macos.patch |  43 ------
 pkgs/top-level/aliases.nix                    |   5 +-
 pkgs/top-level/all-packages.nix               |   9 --
 7 files changed, 4 insertions(+), 300 deletions(-)
 delete mode 100644 pkgs/servers/varnish/default.nix
 delete mode 100644 pkgs/servers/varnish/modules.nix
 delete mode 100644 pkgs/servers/varnish/packages.nix
 delete mode 100644 pkgs/servers/varnish/patches/0001-fix-endian-h-compatibility-on-macos.patch
 delete mode 100644 pkgs/servers/varnish/patches/0002-fix-duplicate-os-code-definitions-on-macos.patch

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
deleted file mode 100644
index e0ec561e0ac0..000000000000
--- a/pkgs/servers/varnish/default.nix
+++ /dev/null
@@ -1,135 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  buildPackages,
-  pcre2,
-  jemalloc,
-  libunwind,
-  libxslt,
-  groff,
-  ncurses,
-  pkg-config,
-  readline,
-  libedit,
-  coreutils,
-  python3,
-  makeWrapper,
-  nixosTests,
-}:
-
-let
-  common =
-    {
-      version,
-      hash,
-    }:
-    stdenv.mkDerivation rec {
-      pname = "varnish";
-      inherit version;
-
-      src = fetchurl {
-        url = "https://vinyl-cache.org/_downloads/${pname}-${version}.tgz";
-        inherit hash;
-      };
-
-      strictDeps = true;
-
-      nativeBuildInputs = with python3.pkgs; [
-        pkg-config
-        docutils
-        sphinx
-        makeWrapper
-      ];
-
-      buildInputs = [
-        libxslt
-        groff
-        ncurses
-        readline
-        libedit
-        python3
-        pcre2
-      ]
-      ++ lib.optional stdenv.hostPlatform.isDarwin libunwind
-      ++ lib.optional stdenv.hostPlatform.isLinux jemalloc;
-
-      configureFlags = [
-        # the checks behind those to not work when doing cross but for simplicity we always define them
-        "ac_cv_have_tcp_fastopen=yes"
-        "ac_cv_have_tcp_keep=yes"
-        "ac_cv_have_working_close_range=yes"
-        "PYTHON=${buildPackages.python3.interpreter}"
-      ];
-
-      buildFlags = [ "localstatedir=/var/run" ];
-
-      postPatch = ''
-        substituteInPlace bin/varnishtest/vtest2/src/vtc_main.c --replace-fail /bin/rm "${coreutils}/bin/rm"
-      '';
-
-      postConfigure = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-        # prevent cache invalidation
-        substituteInPlace bin/varnishd/Makefile \
-          --replace-fail "vhp_hufdec.h: vhp_gen_hufdec" "vhp_hufdec.h:"
-
-        ln -s "${buildPackages.varnish.vhp_hufdec_h}" bin/varnishd/vhp_hufdec.h
-
-        substituteInPlace bin/varnishstat/Makefile \
-          --replace-fail "varnishstat_curses_help.c: varnishstat_help_gen" "varnishstat_curses_help.c:" \
-          --replace-fail "./varnishstat_help_gen" "${buildPackages.varnish}/bin/varnishstat_help_gen"
-
-        # the docs execute lots of commands to gather options and flags
-        substituteInPlace doc/Makefile \
-          --replace-fail "SUBDIRS = graphviz sphinx" "SUBDIRS = graphviz"
-        substituteInPlace Makefile \
-          --replace-fail "include lib bin vmod etc doc man contrib" "include lib bin vmod etc doc contrib"
-      '';
-
-      postInstall = ''
-        wrapProgram "$out/sbin/varnishd" --prefix PATH : "${lib.makeBinPath [ stdenv.cc ]}"
-      ''
-      + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-        cp bin/varnishd/vhp_hufdec.h $vhp_hufdec_h
-      '';
-
-      # https://github.com/varnishcache/varnish-cache/issues/1875
-      env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isi686 "-fexcess-precision=standard";
-
-      outputs = [
-        "out"
-        "dev"
-      ]
-      ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-        "man"
-        "vhp_hufdec_h" # only used for cross compilation
-      ];
-
-      passthru = {
-        python = python3;
-        tests =
-          nixosTests."varnish${builtins.replaceStrings [ "." ] [ "" ] (lib.versions.majorMinor version)}";
-      };
-
-      meta = {
-        description = "Web application accelerator also known as a caching HTTP reverse proxy";
-        homepage = "https://www.varnish-cache.org";
-        license = lib.licenses.bsd2;
-        maintainers = [
-          lib.maintainers.leona
-          lib.maintainers.osnyx
-        ];
-        platforms = lib.platforms.unix;
-        # last successful hydra build on darwin was in 2025
-        # see https://github.com/NixOS/nixpkgs/issues/495368
-        broken = stdenv.hostPlatform.isDarwin;
-      };
-    };
-in
-{
-  # EOL 2026-09-15
-  varnish80 = common {
-    version = "8.0.2";
-    hash = "sha256-yGCDuFBGPBiJmCmQncAs5miLKfyoCym6+PbixW6tMI8=";
-  };
-}
diff --git a/pkgs/servers/varnish/modules.nix b/pkgs/servers/varnish/modules.nix
deleted file mode 100644
index 8bebcf348ea2..000000000000
--- a/pkgs/servers/varnish/modules.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  varnish,
-  docutils,
-  removeReferencesTo,
-}:
-let
-  common =
-    {
-      version,
-      hash,
-      extraNativeBuildInputs ? [ ],
-    }:
-    stdenv.mkDerivation rec {
-      pname = "${varnish.name}-modules";
-      inherit version;
-
-      src = fetchFromGitHub {
-        owner = "varnish";
-        repo = "varnish-modules";
-        tag = version;
-        inherit hash;
-      };
-
-      nativeBuildInputs = [
-        autoreconfHook
-        docutils
-        pkg-config
-        removeReferencesTo
-        varnish.python # use same python version as varnish server
-      ];
-
-      buildInputs = [ varnish ];
-
-      postPatch = ''
-        substituteInPlace bootstrap   --replace "''${dataroot}/aclocal"                  "${varnish.dev}/share/aclocal"
-        substituteInPlace Makefile.am --replace "''${LIBVARNISHAPI_DATAROOTDIR}/aclocal" "${varnish.dev}/share/aclocal"
-      '';
-
-      postInstall = "find $out -type f -exec remove-references-to -t ${varnish.dev} '{}' +"; # varnish.dev captured only as __FILE__ in assert messages
-
-      meta = {
-        description = "Collection of Varnish Cache modules (vmods) by Varnish Software";
-        homepage = "https://github.com/varnish/varnish-modules";
-        inherit (varnish.meta) license platforms;
-      };
-    };
-in
-{
-  modules27 = common {
-    version = "0.27.0";
-    hash = "sha256-1hE+AKsC6Td+Al7LFN6bgPicU8dtWd3A8PP7VKZLvYM=";
-  };
-}
diff --git a/pkgs/servers/varnish/packages.nix b/pkgs/servers/varnish/packages.nix
deleted file mode 100644
index 7fd75b4f45ea..000000000000
--- a/pkgs/servers/varnish/packages.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  callPackages,
-  varnish80,
-  lib,
-}:
-{
-  varnish80Packages = lib.recurseIntoAttrs rec {
-    varnish = varnish80;
-    modules = (callPackages ./modules.nix { inherit varnish; }).modules27;
-  };
-}
diff --git a/pkgs/servers/varnish/patches/0001-fix-endian-h-compatibility-on-macos.patch b/pkgs/servers/varnish/patches/0001-fix-endian-h-compatibility-on-macos.patch
deleted file mode 100644
index 1b4f3568781e..000000000000
--- a/pkgs/servers/varnish/patches/0001-fix-endian-h-compatibility-on-macos.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-From 7a1c7020db85699e0693d637f6e31d49bf9ca3d0 Mon Sep 17 00:00:00 2001
-From: Rui Chen <rui@chenrui.dev>
-Date: Sun, 25 May 2025 23:54:29 -0400
-Subject: [PATCH] libvarnish: Fix endian.h compatibility for macOS builds
-
-Signed-off-by: Rui Chen <rui@chenrui.dev>
----
- lib/libvarnish/vsha256.c | 12 ++++++++----
- 1 file changed, 8 insertions(+), 4 deletions(-)
-
-diff --git a/lib/libvarnish/vsha256.c b/lib/libvarnish/vsha256.c
-index 29f97fe40..541b6e612 100644
---- a/lib/libvarnish/vsha256.c
-+++ b/lib/libvarnish/vsha256.c
-@@ -31,7 +31,14 @@
- 
- #include "config.h"
- 
--#ifndef __DARWIN_BYTE_ORDER
-+#ifdef __APPLE__
-+#  include <machine/endian.h>
-+#  include <libkern/OSByteOrder.h>
-+#  define htobe32(x) OSSwapHostToBigInt32(x)
-+#  define htobe64(x) OSSwapHostToBigInt64(x)
-+#  define VBYTE_ORDER __DARWIN_BYTE_ORDER
-+#  define VBIG_ENDIAN __DARWIN_BIG_ENDIAN
-+#else
- #  include <endian.h>
- #  ifdef _BYTE_ORDER
- #    define VBYTE_ORDER	_BYTE_ORDER
-@@ -43,9 +50,6 @@
- #  else
- #    define VBIG_ENDIAN	__BIG_ENDIAN
- #  endif
--#else
--#  define VBYTE_ORDER	__DARWIN_BYTE_ORDER
--#  define VBIG_ENDIAN	__DARWIN_BIG_ENDIAN
- #endif
- 
- #ifndef VBYTE_ORDER
--- 
-2.49.0
-
diff --git a/pkgs/servers/varnish/patches/0002-fix-duplicate-os-code-definitions-on-macos.patch b/pkgs/servers/varnish/patches/0002-fix-duplicate-os-code-definitions-on-macos.patch
deleted file mode 100644
index 4153e20e08f1..000000000000
--- a/pkgs/servers/varnish/patches/0002-fix-duplicate-os-code-definitions-on-macos.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-From f56b314408d22252bf62d6cd2e098cf8139bd048 Mon Sep 17 00:00:00 2001
-From: Sander <hey@sandydoo.me>
-Date: Fri, 13 Jun 2025 01:12:59 +0200
-Subject: [PATCH] build: fix duplicate OS_CODE definitions on macOS
-
-`TARGET_OS_MAC` and `__APPLE__` are both true on macOS, which results in
-duplicate definitions for `OS_CODE`.
-
-Upstream removed the check for `TARGET_OS_MAC`, as well as the ancient
-compat code, in
-https://github.com/madler/zlib/commit/4bd9a71f3539b5ce47f0c67ab5e01f3196dc8ef9.
-
-This was fixed in varnish >= 7.6 as part of https://github.com/varnishcache/varnish-cache/commit/86df12b6c1ad8208899ea353fdcbea227356fcf8.
----
- lib/libvgz/zutil.h | 11 +----------
- 1 file changed, 1 insertion(+), 10 deletions(-)
-
-diff --git a/lib/libvgz/zutil.h b/lib/libvgz/zutil.h
-index 1c80e3842..294ea2b2d 100644
---- a/lib/libvgz/zutil.h
-+++ b/lib/libvgz/zutil.h
-@@ -137,17 +137,8 @@ extern z_const char * const z_errmsg[10]; /* indexed by 2-zlib_error */
- #  endif
- #endif
- 
--#if defined(MACOS) || defined(TARGET_OS_MAC)
-+#if defined(MACOS)
- #  define OS_CODE  7
--#  ifndef Z_SOLO
--#    if defined(__MWERKS__) && __dest_os != __be_os && __dest_os != __win32_os
--#      include <unix.h> /* for fdopen */
--#    else
--#      ifndef fdopen
--#        define fdopen(fd,mode) NULL /* No fdopen() */
--#      endif
--#    endif
--#  endif
- #endif
- 
- #ifdef __acorn
--- 
-2.49.0
-
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 099741c73e84..77ab57030994 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2677,7 +2677,10 @@ mapAliases {
   varnish60 = throw "varnish 6.0 has been removed as it used unmaintaned dependencies. Please upgrade to 'varnish80' or 'vinyl-cache_9'."; # Added 2026-05-29
   varnish60Packages = throw "varnish 6.0 has been removed as it used unmaintained dependencies.  Please upgrade to 'varnish80' or 'vinyl-cache_9'."; # Added 2026-05-29
   varnish77 = throw "varnish 7.7 is EOL. Please upgrade to 'varnish80' or 'vinyl-cache_9'."; # Added 2026-05-01
-  varnish77Packages = throw "varnish 7.7 is EOL. Please upgrade to 'varnish80' or 'vinyl-cache_9'."; # Added 2026-05-01
+  varnish80 = throw "varnish 8.0 is EOL. Please upgrade to 'vinyl-cache_9'."; # Added 2026-10-13
+  varnish80Packages = throw "varnish 8.0 is EOL. Please upgrade to 'vinyl-cache_9'."; # Added 2026-10-13
+  varnish = throw "varnish 8.0 is EOL. Please upgrade to 'vinyl-cache_9'."; # Added 2026-10-13
+  varnishPackages = throw "varnish 8.0 is EOL. Please upgrade to 'vinyl-cache_9'."; # Added 2026-10-13
   vaults = throw "'vaults' has been removed as it depends on 'fuse2', which is deprecated and no longer available in Nixpkgs."; # Added 2026-07-12
   vaultwarden-vault = throw "'vaultwarden-vault' has been renamed to/replaced by 'vaultwarden.webvault'"; # Converted to throw 2025-10-27
   vazir-fonts = throw "'vazir-fonts' has been renamed to 'vazirmatn'"; # Added 2026-06-15
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c22f3dc78d56..9c0dce35be2c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2915,15 +2915,6 @@ with pkgs;
 
   unzipNLS = lowPrio (unzip.override { enableNLS = true; });
 
-  inherit (callPackages ../servers/varnish { })
-    varnish80
-    ;
-  inherit (callPackages ../servers/varnish/packages.nix { })
-    varnish80Packages
-    ;
-  varnishPackages = varnish80Packages;
-  varnish = varnishPackages.varnish;
-
   inherit (callPackages ../servers/vinyl-cache { })
     vinyl-cache_9
     ;
