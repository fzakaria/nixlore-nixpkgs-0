From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] busybox: migrate to by-name
Date: Mon, 20 Apr 2026 20:02:46 +0000
Message-ID: <511853.patch.f82bbccb22db@nixpkgs.nixlore.dev>
In-Reply-To: <511853@nixpkgs.nixlore.dev>
References: <511853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511853/commits/f82bbccb22dbc002ebce4e477f2dfd3b9c4b0502
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/busybox/CVE-2025-60876.patch  |  40 +++
 .../build-system-buffer-overflow.patch        |  27 ++
 .../by-name/bu/busybox/busybox-in-store.patch |  23 ++
 pkgs/by-name/bu/busybox/clang-cross.patch     |  37 +++
 .../by-name/bu/busybox/fix-aarch64-sha1.patch |  24 ++
 pkgs/by-name/bu/busybox/package.nix           | 308 ++++++++++++++++++
 .../linux/busybox/CVE-2025-60876.patch        |  40 ---
 .../build-system-buffer-overflow.patch        |  27 --
 .../linux/busybox/busybox-in-store.patch      |  23 --
 .../linux/busybox/clang-cross.patch           |  37 ---
 pkgs/os-specific/linux/busybox/default.nix    | 300 -----------------
 .../linux/busybox/fix-aarch64-sha1.patch      |  24 --
 pkgs/top-level/all-packages.nix               |   8 -
 13 files changed, 459 insertions(+), 459 deletions(-)
 create mode 100644 pkgs/by-name/bu/busybox/CVE-2025-60876.patch
 create mode 100644 pkgs/by-name/bu/busybox/build-system-buffer-overflow.patch
 create mode 100644 pkgs/by-name/bu/busybox/busybox-in-store.patch
 create mode 100644 pkgs/by-name/bu/busybox/clang-cross.patch
 create mode 100644 pkgs/by-name/bu/busybox/fix-aarch64-sha1.patch
 create mode 100644 pkgs/by-name/bu/busybox/package.nix
 delete mode 100644 pkgs/os-specific/linux/busybox/CVE-2025-60876.patch
 delete mode 100644 pkgs/os-specific/linux/busybox/build-system-buffer-overflow.patch
 delete mode 100644 pkgs/os-specific/linux/busybox/busybox-in-store.patch
 delete mode 100644 pkgs/os-specific/linux/busybox/clang-cross.patch
 delete mode 100644 pkgs/os-specific/linux/busybox/default.nix
 delete mode 100644 pkgs/os-specific/linux/busybox/fix-aarch64-sha1.patch

diff --git a/pkgs/by-name/bu/busybox/CVE-2025-60876.patch b/pkgs/by-name/bu/busybox/CVE-2025-60876.patch
new file mode 100644
index 000000000000..5fb197672f6d
--- /dev/null
+++ b/pkgs/by-name/bu/busybox/CVE-2025-60876.patch
@@ -0,0 +1,40 @@
+From radoslav.kolev at suse.com  Fri Nov 21 09:21:18 2025
+From: radoslav.kolev at suse.com (Radoslav Kolev)
+Date: Fri, 21 Nov 2025 11:21:18 +0200
+Subject: [PATCH v2 1/1] wget: don't allow control characters or spaces in the
+ URL
+In-Reply-To: <20251121092118.3562853-1-radoslav.kolev@suse.com>
+References: <20251121092118.3562853-1-radoslav.kolev@suse.com>
+Message-ID: <20251121092118.3562853-2-radoslav.kolev@suse.com>
+
+Fixes CVE-2025-60876 malicious URL can be used to inject
+HTTP headers in the request.
+
+Signed-off-by: Radoslav Kolev <radoslav.kolev at suse.com>
+Reviewed-by: Emmanuel Deloget <logout at free.fr>
+---
+ networking/wget.c | 9 +++++++++
+ 1 file changed, 9 insertions(+)
+
+diff --git a/networking/wget.c b/networking/wget.c
+index ec3767793..fa555427b 100644
+--- a/networking/wget.c
++++ b/networking/wget.c
+@@ -536,6 +536,15 @@ static void parse_url(const char *src_url, struct host_info *h)
+ {
+ 	char *url, *p, *sp;
+ 
++	/* Fix for CVE-2025-60876 - don't allow control characters or spaces in the URL */
++	/* otherwise a malicious URL can be used to inject HTTP headers in the request */
++	const unsigned char *u = (void *) src_url;
++	while (*u) {
++		if (*u <= ' ')
++			bb_simple_error_msg_and_die("Unencoded control character found in the URL!");
++		u++;
++	}
++
+ 	free(h->allocated);
+ 	h->allocated = url = xstrdup(src_url);
+ 
+-- 
+2.51.1
diff --git a/pkgs/by-name/bu/busybox/build-system-buffer-overflow.patch b/pkgs/by-name/bu/busybox/build-system-buffer-overflow.patch
new file mode 100644
index 000000000000..7fdb83a1596d
--- /dev/null
+++ b/pkgs/by-name/bu/busybox/build-system-buffer-overflow.patch
@@ -0,0 +1,27 @@
+From 3cf1ca7491bd5b6680e80355d76442ae14db681e Mon Sep 17 00:00:00 2001
+From: Alyssa Ross <hi@alyssa.is>
+Date: Sun, 29 Mar 2026 13:18:09 +0200
+Subject: [PATCH] build system: fix potential buffer overflow
+
+This could potentially write one byte past the end of line.
+Identified by fortify-headers.
+---
+ scripts/basic/split-include.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/scripts/basic/split-include.c b/scripts/basic/split-include.c
+index 6ef29195e..93011d511 100644
+--- a/scripts/basic/split-include.c
++++ b/scripts/basic/split-include.c
+@@ -195,7 +195,7 @@ int main(int argc, const char * argv [])
+ 	ERROR_EXIT( "find" );
+ 
+     line[0] = '\n';
+-    while (fgets(line+1, buffer_size, fp_find))
++    while (fgets(line+1, buffer_size-1, fp_find))
+     {
+ 	if (strstr(list_target, line) == NULL)
+ 	{
+-- 
+2.53.0
+
diff --git a/pkgs/by-name/bu/busybox/busybox-in-store.patch b/pkgs/by-name/bu/busybox/busybox-in-store.patch
new file mode 100644
index 000000000000..2d356b66b3ae
--- /dev/null
+++ b/pkgs/by-name/bu/busybox/busybox-in-store.patch
@@ -0,0 +1,23 @@
+Allow BusyBox to be invoked as "<something>-busybox". This is
+necessary when it's run from the Nix store as <hash>-busybox during
+stdenv bootstrap.
+--- a/libbb/appletlib.c
++++ b/libbb/appletlib.c
+@@ -947,7 +947,7 @@ void FAST_FUNC run_applet_no_and_exit(int applet_no, const char *name, char **ar
+ static NORETURN void run_applet_and_exit(const char *name, char **argv)
+ {
+ #  if ENABLE_BUSYBOX
+-	if (is_prefixed_with(name, "busybox"))
++	if (strstr(name, "busybox") != 0)
+ 		exit(busybox_main(/*unused:*/ 0, argv));
+ #  endif
+ #  if NUM_APPLETS > 0
+@@ -1045,7 +1045,7 @@ int main(int argc UNUSED_PARAM, char **argv)
+
+ 	lbb_prepare("busybox" IF_FEATURE_INDIVIDUAL(, argv));
+ # if !ENABLE_BUSYBOX
+-	if (argv[1] && is_prefixed_with(bb_basename(argv[0]), "busybox"))
++	if (argv[1] && strstr(bb_basename(argv[0]), "busybox") != 0)
+ 		argv++;
+ # endif
+ 	applet_name = argv[0];
diff --git a/pkgs/by-name/bu/busybox/clang-cross.patch b/pkgs/by-name/bu/busybox/clang-cross.patch
new file mode 100644
index 000000000000..b2d696bfd73f
--- /dev/null
+++ b/pkgs/by-name/bu/busybox/clang-cross.patch
@@ -0,0 +1,37 @@
+diff --git a/Makefile b/Makefile
+index 6fedcffba..3385836c4 100644
+--- a/Makefile
++++ b/Makefile
+@@ -271,8 +271,8 @@ export quiet Q KBUILD_VERBOSE
+ # Look for make include files relative to root of kernel src
+ MAKEFLAGS += --include-dir=$(srctree)
+ 
+-HOSTCC  	= gcc
+-HOSTCXX  	= g++
++HOSTCC		= cc
++HOSTCXX	= c++
+ HOSTCFLAGS	:=
+ HOSTCXXFLAGS	:=
+ # We need some generic definitions
+@@ -289,7 +289,7 @@ MAKEFLAGS += -rR
+ # Make variables (CC, etc...)
+ 
+ AS		= $(CROSS_COMPILE)as
+-CC		= $(CROSS_COMPILE)gcc
++CC		= $(CROSS_COMPILE)cc
+ LD		= $(CC) -nostdlib
+ CPP		= $(CC) -E
+ AR		= $(CROSS_COMPILE)ar
+diff --git a/scripts/Makefile.IMA b/scripts/Makefile.IMA
+index f155108d7..185257064 100644
+--- a/scripts/Makefile.IMA
++++ b/scripts/Makefile.IMA
+@@ -39,7 +39,7 @@ ifndef HOSTCC
+ HOSTCC = cc
+ endif
+ AS              = $(CROSS_COMPILE)as
+-CC              = $(CROSS_COMPILE)gcc
++CC              = $(CROSS_COMPILE)cc
+ LD              = $(CC) -nostdlib
+ CPP             = $(CC) -E
+ AR              = $(CROSS_COMPILE)ar
diff --git a/pkgs/by-name/bu/busybox/fix-aarch64-sha1.patch b/pkgs/by-name/bu/busybox/fix-aarch64-sha1.patch
new file mode 100644
index 000000000000..83fe7a2bb6f1
--- /dev/null
+++ b/pkgs/by-name/bu/busybox/fix-aarch64-sha1.patch
@@ -0,0 +1,24 @@
+From upstream commit fixing aarch64 build failure
+
+The sha1_process_block64_shaNI function is x86-specific and needs
+architecture guards to prevent undeclared function errors on ARM64
+and other non-x86 platforms.
+
+This fixes the compile error: 'sha1_process_block64_shaNI' undeclared
+(first use in this function)
+
+Reference: https://lists.busybox.net/pipermail/busybox/2024-September/090943.html
+Upstream patch: https://www.mail-archive.com/busybox@busybox.net/msg29511.html
+
+--- a/libbb/hash_md5_sha.c
++++ b/libbb/hash_md5_sha.c
+@@ -1313,7 +1313,9 @@ unsigned FAST_FUNC sha1_end(sha1_ctx_t *ctx, void *resbuf)
+ 	hash_size = 8;
+ 	if (ctx->process_block == sha1_process_block64
+ #if ENABLE_SHA1_HWACCEL
++# if defined(__GNUC__) && (defined(__i386__) || defined(__x86_64__))
+ 	 || ctx->process_block == sha1_process_block64_shaNI
++# endif
+ #endif
+ 	) {
+ 		hash_size = 5;
diff --git a/pkgs/by-name/bu/busybox/package.nix b/pkgs/by-name/bu/busybox/package.nix
new file mode 100644
index 000000000000..b491b8ea84f2
--- /dev/null
+++ b/pkgs/by-name/bu/busybox/package.nix
@@ -0,0 +1,308 @@
+{
+  stdenv,
+  lib,
+  overrideCC,
+  buildPackages,
+  fetchurl,
+  fetchpatch,
+  fetchFromGitLab,
+  enableStatic ? stdenv.hostPlatform.isStatic,
+  enableMinimal ? false,
+  enableAppletSymlinks ? true,
+  # Allow forcing musl without switching stdenv itself, e.g. for our bootstrapping:
+  # nix build -f pkgs/top-level/release.nix stdenvBootstrapTools.x86_64-linux.dist
+  useMusl ? stdenv.hostPlatform.libc == "musl",
+  musl,
+  extraConfig ? "",
+
+  # For tests
+  hostname,
+  coreutils,
+  zip,
+  which,
+  simple-http-server,
+}:
+
+assert stdenv.hostPlatform.libc == "musl" -> useMusl;
+
+let
+  configParser = ''
+    function parseconfig {
+        while IFS=" " read NAME OPTION; do
+            if ! [[ "$NAME" =~ ^CONFIG_ ]]; then continue; fi
+
+            echo "parseconfig: removing $NAME"
+            sed -i /$NAME'\(=\| \)'/d .config
+
+            echo "parseconfig: setting $NAME=$OPTION"
+            echo "$NAME=$OPTION" >> .config
+        done
+    }
+  '';
+
+  libcConfig = lib.optionalString useMusl ''
+    CONFIG_FEATURE_UTMP n
+    CONFIG_FEATURE_WTMP n
+  '';
+
+  # The debian version lags behind the upstream version and also contains
+  # a debian-specific suffix. We only fetch the debian repository to get the
+  # default.script
+  debianVersion = "1.30.1-6";
+  debianSource = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "installer-team";
+    repo = "busybox";
+    rev = "debian/1%${debianVersion}";
+    hash = "sha256-6r0RXtmqGXtJbvLSD1Ma1xpqR8oXL2bBKaUE/cSENL8=";
+  };
+  debianDispatcherScript = "${debianSource}/debian/tree/udhcpc/etc/udhcpc/default.script";
+  outDispatchPath = "$out/default.script";
+
+  # Fixes libunwind from being dynamically linked to a static binary.
+  stdenv' =
+    if (stdenv.targetPlatform.useLLVM or false) then
+      overrideCC stdenv buildPackages.llvmPackages.clangNoLibcxx
+    else
+      stdenv;
+
+  pname = "busybox";
+  version = "1.37.0";
+in
+
+stdenv'.mkDerivation (finalAttrs: {
+  inherit pname version;
+
+  # Note to whoever is updating busybox: please verify that:
+  # nix-build pkgs/stdenv/linux/make-bootstrap-tools.nix -A test
+  # still builds after the update.
+  src = fetchurl {
+    url = "https://busybox.net/downloads/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-MxHf8y50ZJn03w1d8E1+s5Y4LX4Qi7klDntRm4NwQ6Q=";
+  };
+
+  hardeningDisable = [
+    "format"
+  ]
+  ++ lib.optionals enableStatic [ "fortify" ];
+
+  patches = [
+    # Allow BusyBox to be invoked as "<something>-busybox". This is
+    # necessary when it's run from the Nix store as <hash>-busybox during
+    # stdenv bootstrap.
+    ./busybox-in-store.patch
+    # Fix aarch64 build failure: sha1_process_block64_shaNI is x86-specific
+    # https://lists.busybox.net/pipermail/busybox/2024-September/090943.html
+    ./fix-aarch64-sha1.patch
+    # archival: disallow path traversals (CVE-2023-39810)
+    (fetchpatch {
+      name = "CVE-2023-39810.patch";
+      url = "https://github.com/vda-linux/busybox_mirror/commit/9a8796436b9b0641e13480811902ea2ac57881d3.patch";
+      hash = "sha256-pOARbCwiucrkNITBoOMpLF3GniYvJiyBeBi2/Aw2JY8=";
+    })
+    # tar: strip unsafe hardlink components - GNU tar does the same
+    (fetchpatch {
+      name = "CVE-2026-26157_CVE-2026-26158.patch";
+      url = "https://github.com/vda-linux/busybox_mirror/commit/3fb6b31c716669e12f75a2accd31bb7685b1a1cb.patch";
+      excludes = [ "networking/httpd_ratelimit_cgi.c" ]; # New since release.
+      hash = "sha256-Msm9sDZrVx7ofunnvnTS73SPKUUpR3Tv5xZ/wBd+rts=";
+    })
+    # tar: only strip unsafe components from hardlinks, not symlinks
+    # fix issue introduced by the previous patch (CVE-2026-26157_CVE-2026-26158.patch)
+    (fetchpatch {
+      name = "CVE-2026-26157_CVE-2026-26158-2.patch";
+      url = "https://github.com/vda-linux/busybox_mirror/commit/599f5dd8fac390c18b79cba4c14c334957605dae.patch";
+      hash = "sha256-go/KHSsuMSm21nC0yvKEtAQs8Jnjjqdcs5i8RWBGwT4=";
+    })
+    # syslogd: fix writing to local log file
+    # https://lists.busybox.net/pipermail/busybox/2024-October/090969.html
+    (fetchpatch {
+      url = "https://hg.slitaz.org/wok/raw-file/1cba565dc2a9/busybox/stuff/busybox-1.37-fix-syslogd.patch";
+      hash = "sha256-NZRctLv1CpTfnR6+CA890YY8ljBQLGkkselyP5/TnsQ=";
+    })
+    # https://lists.busybox.net/pipermail/busybox/2026-March/092010.html
+    ./build-system-buffer-overflow.patch
+
+    # [PATCH v2 1/1] wget: don't allow control characters or spaces in the URL
+    # https://lists.busybox.net/pipermail/busybox/2025-November/091840.html
+    ./CVE-2025-60876.patch
+
+    # archival/libarchive: sanitize filenames on output (CVE-2025-46394)
+    # https://bugs.busybox.net/show_bug.cgi?id=16018
+    (fetchpatch {
+      name = "CVE-2025-46394.patch";
+      url = "https://github.com/vda-linux/busybox_mirror/commit/f5e1bf966b19ea1821f00a8c9ecd7774598689b4.patch";
+      hash = "sha256-BNAF25DpkxjJpu2nA0chOwPuadPzVUcaoAJMLRQCUik=";
+    })
+  ]
+  ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) ./clang-cross.patch;
+
+  separateDebugInfo = true;
+
+  postPatch = "patchShebangs .";
+
+  configurePhase = ''
+    export KCONFIG_NOTIMESTAMP=1
+    make ${if enableMinimal then "allnoconfig" else "defconfig"}
+
+    ${configParser}
+
+    cat << EOF | parseconfig
+
+    CONFIG_PREFIX "$out"
+    CONFIG_INSTALL_NO_USR y
+
+    CONFIG_LFS y
+
+    # More features for modprobe.
+    ${lib.optionalString (!enableMinimal) ''
+      CONFIG_FEATURE_MODPROBE_BLACKLIST y
+      CONFIG_FEATURE_MODUTILS_ALIAS y
+      CONFIG_FEATURE_MODUTILS_SYMBOLS y
+      CONFIG_MODPROBE_SMALL n
+    ''}
+
+    ${lib.optionalString enableStatic ''
+      CONFIG_STATIC y
+    ''}
+
+    ${lib.optionalString (!enableAppletSymlinks) ''
+      CONFIG_INSTALL_APPLET_DONT y
+      CONFIG_INSTALL_APPLET_SYMLINKS n
+    ''}
+
+    # Use the external mount.cifs program.
+    CONFIG_FEATURE_MOUNT_CIFS n
+    CONFIG_FEATURE_MOUNT_HELPERS y
+
+    # Set paths for console fonts.
+    CONFIG_DEFAULT_SETFONT_DIR "/etc/kbd"
+
+    # Bump from 4KB, much faster I/O
+    CONFIG_FEATURE_COPYBUF_KB 64
+
+    # Doesn't build with current kernel headers.
+    # https://bugs.busybox.net/show_bug.cgi?id=15934
+    CONFIG_TC n
+
+    # Set the path for the udhcpc script
+    CONFIG_UDHCPC_DEFAULT_SCRIPT "${outDispatchPath}"
+
+    ${extraConfig}
+    CONFIG_CROSS_COMPILER_PREFIX "${stdenv'.cc.targetPrefix}"
+    ${libcConfig}
+    EOF
+
+    make oldconfig
+
+    runHook postConfigure
+  '';
+
+  postConfigure = lib.optionalString (useMusl && stdenv.hostPlatform.libc != "musl") ''
+    makeFlagsArray+=("CC=${stdenv'.cc.targetPrefix}cc -isystem ${musl.dev}/include -B${musl}/lib -L${musl}/lib")
+  '';
+
+  makeFlags = [ "SKIP_STRIP=y" ];
+
+  postInstall = ''
+    sed -e '
+    1 a busybox() { '$out'/bin/busybox "$@"; }\
+    logger() { '$out'/bin/logger "$@"; }\
+    ' ${debianDispatcherScript} > ${outDispatchPath}
+    sed -i 's|/sbin/resolvconf|"$(busybox which resolvconf)"|g' ${outDispatchPath}
+    chmod 555 ${outDispatchPath}
+    HOST_PATH=$out/bin patchShebangs --host ${outDispatchPath}
+  '';
+
+  strictDeps = true;
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
+  buildInputs = lib.optionals (enableStatic && !useMusl && stdenv'.cc.libc ? static) [
+    stdenv'.cc.libc
+    stdenv'.cc.libc.static
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = false; # Takes a while, requires extra dependencies
+  passthru = {
+    shellPath = "/bin/ash";
+
+    tests.withCheck = finalAttrs.finalPackage.overrideAttrs (_: {
+      doCheck = true;
+
+      nativeCheckInputs = [
+        hostname
+        zip
+        which
+        simple-http-server
+      ];
+
+      preCheck = ''
+        # Replace hard-coded dependencies on /bin
+        sed -i 's|/bin/date|${lib.getExe' coreutils "date"}|' testsuite/date/date-works-1
+
+        # wget tests rely on network access, use simple-http-server instead
+        simple-http-server --index &
+        sed -i 's|http://www.google.com|http://127.0.0.1:8000|' testsuite/wget/*
+
+        skip-files() {
+          for file in "$@"; do
+            echo "echo SKIPPED $file; exit 0" > $file
+          done
+        }
+
+        skip-testcase() {
+          sed -i "s@testing \"$2\"@echo SKIPPED $2 || testing \"$2\"@" "$1"
+        }
+
+        # Skip known-broken tests
+        export SKIP_KNOWN_BUGS=y
+
+        # There are some semi-expected locale-related issues, disable tests that rely on it
+        export CONFIG_UNICODE_USING_LOCALE=y
+
+        # DISABLE SOME TESTS
+        # TODO(balsoft): fix the tests instead of skipping
+
+        pushd testsuite
+
+        # Weird failures, may or may not be related to locales
+        skip-files du/du-{h,k,l}-works
+
+        # Relies on a default PATH (/bin/ls in particular)
+        skip-files which/which-uses-default-path
+
+        # Hangs indefinitely if run from sandbox
+        skip-files md5sum.tests
+
+        # Doesn't work with coreutils's "false"
+        skip-testcase start-stop-daemon.tests "start-stop-daemon with both -x and -a"
+
+        # Relies on /usr/bin
+        skip-testcase cpio.tests "cpio -p with absolute paths"
+
+        # Relies on suid/guid bits
+        skip-testcase cpio.tests "cpio restores suid/sgid bits"
+
+        popd
+      '';
+    });
+  };
+
+  meta = {
+    description = "Tiny versions of common UNIX utilities in a single small executable";
+    homepage = "https://busybox.net/";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "busybox";
+    maintainers = with lib.maintainers; [
+      TethysSvensson
+      qyliss
+    ];
+    teams = [ lib.teams.security-review ];
+    platforms = lib.platforms.linux;
+    priority = 15; # below systemd (halt, init, poweroff, reboot) and coreutils
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "busybox" version;
+  };
+})
diff --git a/pkgs/os-specific/linux/busybox/CVE-2025-60876.patch b/pkgs/os-specific/linux/busybox/CVE-2025-60876.patch
deleted file mode 100644
index 5fb197672f6d..000000000000
--- a/pkgs/os-specific/linux/busybox/CVE-2025-60876.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-From radoslav.kolev at suse.com  Fri Nov 21 09:21:18 2025
-From: radoslav.kolev at suse.com (Radoslav Kolev)
-Date: Fri, 21 Nov 2025 11:21:18 +0200
-Subject: [PATCH v2 1/1] wget: don't allow control characters or spaces in the
- URL
-In-Reply-To: <20251121092118.3562853-1-radoslav.kolev@suse.com>
-References: <20251121092118.3562853-1-radoslav.kolev@suse.com>
-Message-ID: <20251121092118.3562853-2-radoslav.kolev@suse.com>
-
-Fixes CVE-2025-60876 malicious URL can be used to inject
-HTTP headers in the request.
-
-Signed-off-by: Radoslav Kolev <radoslav.kolev at suse.com>
-Reviewed-by: Emmanuel Deloget <logout at free.fr>
----
- networking/wget.c | 9 +++++++++
- 1 file changed, 9 insertions(+)
-
-diff --git a/networking/wget.c b/networking/wget.c
-index ec3767793..fa555427b 100644
---- a/networking/wget.c
-+++ b/networking/wget.c
-@@ -536,6 +536,15 @@ static void parse_url(const char *src_url, struct host_info *h)
- {
- 	char *url, *p, *sp;
- 
-+	/* Fix for CVE-2025-60876 - don't allow control characters or spaces in the URL */
-+	/* otherwise a malicious URL can be used to inject HTTP headers in the request */
-+	const unsigned char *u = (void *) src_url;
-+	while (*u) {
-+		if (*u <= ' ')
-+			bb_simple_error_msg_and_die("Unencoded control character found in the URL!");
-+		u++;
-+	}
-+
- 	free(h->allocated);
- 	h->allocated = url = xstrdup(src_url);
- 
--- 
-2.51.1
diff --git a/pkgs/os-specific/linux/busybox/build-system-buffer-overflow.patch b/pkgs/os-specific/linux/busybox/build-system-buffer-overflow.patch
deleted file mode 100644
index 7fdb83a1596d..000000000000
--- a/pkgs/os-specific/linux/busybox/build-system-buffer-overflow.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From 3cf1ca7491bd5b6680e80355d76442ae14db681e Mon Sep 17 00:00:00 2001
-From: Alyssa Ross <hi@alyssa.is>
-Date: Sun, 29 Mar 2026 13:18:09 +0200
-Subject: [PATCH] build system: fix potential buffer overflow
-
-This could potentially write one byte past the end of line.
-Identified by fortify-headers.
----
- scripts/basic/split-include.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/scripts/basic/split-include.c b/scripts/basic/split-include.c
-index 6ef29195e..93011d511 100644
---- a/scripts/basic/split-include.c
-+++ b/scripts/basic/split-include.c
-@@ -195,7 +195,7 @@ int main(int argc, const char * argv [])
- 	ERROR_EXIT( "find" );
- 
-     line[0] = '\n';
--    while (fgets(line+1, buffer_size, fp_find))
-+    while (fgets(line+1, buffer_size-1, fp_find))
-     {
- 	if (strstr(list_target, line) == NULL)
- 	{
--- 
-2.53.0
-
diff --git a/pkgs/os-specific/linux/busybox/busybox-in-store.patch b/pkgs/os-specific/linux/busybox/busybox-in-store.patch
deleted file mode 100644
index 2d356b66b3ae..000000000000
--- a/pkgs/os-specific/linux/busybox/busybox-in-store.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-Allow BusyBox to be invoked as "<something>-busybox". This is
-necessary when it's run from the Nix store as <hash>-busybox during
-stdenv bootstrap.
---- a/libbb/appletlib.c
-+++ b/libbb/appletlib.c
-@@ -947,7 +947,7 @@ void FAST_FUNC run_applet_no_and_exit(int applet_no, const char *name, char **ar
- static NORETURN void run_applet_and_exit(const char *name, char **argv)
- {
- #  if ENABLE_BUSYBOX
--	if (is_prefixed_with(name, "busybox"))
-+	if (strstr(name, "busybox") != 0)
- 		exit(busybox_main(/*unused:*/ 0, argv));
- #  endif
- #  if NUM_APPLETS > 0
-@@ -1045,7 +1045,7 @@ int main(int argc UNUSED_PARAM, char **argv)
-
- 	lbb_prepare("busybox" IF_FEATURE_INDIVIDUAL(, argv));
- # if !ENABLE_BUSYBOX
--	if (argv[1] && is_prefixed_with(bb_basename(argv[0]), "busybox"))
-+	if (argv[1] && strstr(bb_basename(argv[0]), "busybox") != 0)
- 		argv++;
- # endif
- 	applet_name = argv[0];
diff --git a/pkgs/os-specific/linux/busybox/clang-cross.patch b/pkgs/os-specific/linux/busybox/clang-cross.patch
deleted file mode 100644
index b2d696bfd73f..000000000000
--- a/pkgs/os-specific/linux/busybox/clang-cross.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-diff --git a/Makefile b/Makefile
-index 6fedcffba..3385836c4 100644
---- a/Makefile
-+++ b/Makefile
-@@ -271,8 +271,8 @@ export quiet Q KBUILD_VERBOSE
- # Look for make include files relative to root of kernel src
- MAKEFLAGS += --include-dir=$(srctree)
- 
--HOSTCC  	= gcc
--HOSTCXX  	= g++
-+HOSTCC		= cc
-+HOSTCXX	= c++
- HOSTCFLAGS	:=
- HOSTCXXFLAGS	:=
- # We need some generic definitions
-@@ -289,7 +289,7 @@ MAKEFLAGS += -rR
- # Make variables (CC, etc...)
- 
- AS		= $(CROSS_COMPILE)as
--CC		= $(CROSS_COMPILE)gcc
-+CC		= $(CROSS_COMPILE)cc
- LD		= $(CC) -nostdlib
- CPP		= $(CC) -E
- AR		= $(CROSS_COMPILE)ar
-diff --git a/scripts/Makefile.IMA b/scripts/Makefile.IMA
-index f155108d7..185257064 100644
---- a/scripts/Makefile.IMA
-+++ b/scripts/Makefile.IMA
-@@ -39,7 +39,7 @@ ifndef HOSTCC
- HOSTCC = cc
- endif
- AS              = $(CROSS_COMPILE)as
--CC              = $(CROSS_COMPILE)gcc
-+CC              = $(CROSS_COMPILE)cc
- LD              = $(CC) -nostdlib
- CPP             = $(CC) -E
- AR              = $(CROSS_COMPILE)ar
diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
deleted file mode 100644
index 8e5df9cc7c52..000000000000
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ /dev/null
@@ -1,300 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildPackages,
-  fetchurl,
-  fetchpatch,
-  fetchFromGitLab,
-  enableStatic ? stdenv.hostPlatform.isStatic,
-  enableMinimal ? false,
-  enableAppletSymlinks ? true,
-  # Allow forcing musl without switching stdenv itself, e.g. for our bootstrapping:
-  # nix build -f pkgs/top-level/release.nix stdenvBootstrapTools.x86_64-linux.dist
-  useMusl ? stdenv.hostPlatform.libc == "musl",
-  musl,
-  extraConfig ? "",
-
-  # For tests
-  hostname,
-  coreutils,
-  zip,
-  which,
-  simple-http-server,
-}:
-
-assert stdenv.hostPlatform.libc == "musl" -> useMusl;
-
-let
-  configParser = ''
-    function parseconfig {
-        while IFS=" " read NAME OPTION; do
-            if ! [[ "$NAME" =~ ^CONFIG_ ]]; then continue; fi
-
-            echo "parseconfig: removing $NAME"
-            sed -i /$NAME'\(=\| \)'/d .config
-
-            echo "parseconfig: setting $NAME=$OPTION"
-            echo "$NAME=$OPTION" >> .config
-        done
-    }
-  '';
-
-  libcConfig = lib.optionalString useMusl ''
-    CONFIG_FEATURE_UTMP n
-    CONFIG_FEATURE_WTMP n
-  '';
-
-  # The debian version lags behind the upstream version and also contains
-  # a debian-specific suffix. We only fetch the debian repository to get the
-  # default.script
-  debianVersion = "1.30.1-6";
-  debianSource = fetchFromGitLab {
-    domain = "salsa.debian.org";
-    owner = "installer-team";
-    repo = "busybox";
-    rev = "debian/1%${debianVersion}";
-    hash = "sha256-6r0RXtmqGXtJbvLSD1Ma1xpqR8oXL2bBKaUE/cSENL8=";
-  };
-  debianDispatcherScript = "${debianSource}/debian/tree/udhcpc/etc/udhcpc/default.script";
-  outDispatchPath = "$out/default.script";
-
-  pname = "busybox";
-  version = "1.37.0";
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  inherit pname version;
-
-  # Note to whoever is updating busybox: please verify that:
-  # nix-build pkgs/stdenv/linux/make-bootstrap-tools.nix -A test
-  # still builds after the update.
-  src = fetchurl {
-    url = "https://busybox.net/downloads/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-MxHf8y50ZJn03w1d8E1+s5Y4LX4Qi7klDntRm4NwQ6Q=";
-  };
-
-  hardeningDisable = [
-    "format"
-  ]
-  ++ lib.optionals enableStatic [ "fortify" ];
-
-  patches = [
-    # Allow BusyBox to be invoked as "<something>-busybox". This is
-    # necessary when it's run from the Nix store as <hash>-busybox during
-    # stdenv bootstrap.
-    ./busybox-in-store.patch
-    # Fix aarch64 build failure: sha1_process_block64_shaNI is x86-specific
-    # https://lists.busybox.net/pipermail/busybox/2024-September/090943.html
-    ./fix-aarch64-sha1.patch
-    # archival: disallow path traversals (CVE-2023-39810)
-    (fetchpatch {
-      name = "CVE-2023-39810.patch";
-      url = "https://github.com/vda-linux/busybox_mirror/commit/9a8796436b9b0641e13480811902ea2ac57881d3.patch";
-      hash = "sha256-pOARbCwiucrkNITBoOMpLF3GniYvJiyBeBi2/Aw2JY8=";
-    })
-    # tar: strip unsafe hardlink components - GNU tar does the same
-    (fetchpatch {
-      name = "CVE-2026-26157_CVE-2026-26158.patch";
-      url = "https://github.com/vda-linux/busybox_mirror/commit/3fb6b31c716669e12f75a2accd31bb7685b1a1cb.patch";
-      excludes = [ "networking/httpd_ratelimit_cgi.c" ]; # New since release.
-      hash = "sha256-Msm9sDZrVx7ofunnvnTS73SPKUUpR3Tv5xZ/wBd+rts=";
-    })
-    # tar: only strip unsafe components from hardlinks, not symlinks
-    # fix issue introduced by the previous patch (CVE-2026-26157_CVE-2026-26158.patch)
-    (fetchpatch {
-      name = "CVE-2026-26157_CVE-2026-26158-2.patch";
-      url = "https://github.com/vda-linux/busybox_mirror/commit/599f5dd8fac390c18b79cba4c14c334957605dae.patch";
-      hash = "sha256-go/KHSsuMSm21nC0yvKEtAQs8Jnjjqdcs5i8RWBGwT4=";
-    })
-    # syslogd: fix writing to local log file
-    # https://lists.busybox.net/pipermail/busybox/2024-October/090969.html
-    (fetchpatch {
-      url = "https://hg.slitaz.org/wok/raw-file/1cba565dc2a9/busybox/stuff/busybox-1.37-fix-syslogd.patch";
-      hash = "sha256-NZRctLv1CpTfnR6+CA890YY8ljBQLGkkselyP5/TnsQ=";
-    })
-    # https://lists.busybox.net/pipermail/busybox/2026-March/092010.html
-    ./build-system-buffer-overflow.patch
-
-    # [PATCH v2 1/1] wget: don't allow control characters or spaces in the URL
-    # https://lists.busybox.net/pipermail/busybox/2025-November/091840.html
-    ./CVE-2025-60876.patch
-
-    # archival/libarchive: sanitize filenames on output (CVE-2025-46394)
-    # https://bugs.busybox.net/show_bug.cgi?id=16018
-    (fetchpatch {
-      name = "CVE-2025-46394.patch";
-      url = "https://github.com/vda-linux/busybox_mirror/commit/f5e1bf966b19ea1821f00a8c9ecd7774598689b4.patch";
-      hash = "sha256-BNAF25DpkxjJpu2nA0chOwPuadPzVUcaoAJMLRQCUik=";
-    })
-  ]
-  ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) ./clang-cross.patch;
-
-  separateDebugInfo = true;
-
-  postPatch = "patchShebangs .";
-
-  configurePhase = ''
-    export KCONFIG_NOTIMESTAMP=1
-    make ${if enableMinimal then "allnoconfig" else "defconfig"}
-
-    ${configParser}
-
-    cat << EOF | parseconfig
-
-    CONFIG_PREFIX "$out"
-    CONFIG_INSTALL_NO_USR y
-
-    CONFIG_LFS y
-
-    # More features for modprobe.
-    ${lib.optionalString (!enableMinimal) ''
-      CONFIG_FEATURE_MODPROBE_BLACKLIST y
-      CONFIG_FEATURE_MODUTILS_ALIAS y
-      CONFIG_FEATURE_MODUTILS_SYMBOLS y
-      CONFIG_MODPROBE_SMALL n
-    ''}
-
-    ${lib.optionalString enableStatic ''
-      CONFIG_STATIC y
-    ''}
-
-    ${lib.optionalString (!enableAppletSymlinks) ''
-      CONFIG_INSTALL_APPLET_DONT y
-      CONFIG_INSTALL_APPLET_SYMLINKS n
-    ''}
-
-    # Use the external mount.cifs program.
-    CONFIG_FEATURE_MOUNT_CIFS n
-    CONFIG_FEATURE_MOUNT_HELPERS y
-
-    # Set paths for console fonts.
-    CONFIG_DEFAULT_SETFONT_DIR "/etc/kbd"
-
-    # Bump from 4KB, much faster I/O
-    CONFIG_FEATURE_COPYBUF_KB 64
-
-    # Doesn't build with current kernel headers.
-    # https://bugs.busybox.net/show_bug.cgi?id=15934
-    CONFIG_TC n
-
-    # Set the path for the udhcpc script
-    CONFIG_UDHCPC_DEFAULT_SCRIPT "${outDispatchPath}"
-
-    ${extraConfig}
-    CONFIG_CROSS_COMPILER_PREFIX "${stdenv.cc.targetPrefix}"
-    ${libcConfig}
-    EOF
-
-    make oldconfig
-
-    runHook postConfigure
-  '';
-
-  postConfigure = lib.optionalString (useMusl && stdenv.hostPlatform.libc != "musl") ''
-    makeFlagsArray+=("CC=${stdenv.cc.targetPrefix}cc -isystem ${musl.dev}/include -B${musl}/lib -L${musl}/lib")
-  '';
-
-  makeFlags = [ "SKIP_STRIP=y" ];
-
-  postInstall = ''
-    sed -e '
-    1 a busybox() { '$out'/bin/busybox "$@"; }\
-    logger() { '$out'/bin/logger "$@"; }\
-    ' ${debianDispatcherScript} > ${outDispatchPath}
-    sed -i 's|/sbin/resolvconf|"$(busybox which resolvconf)"|g' ${outDispatchPath}
-    chmod 555 ${outDispatchPath}
-    HOST_PATH=$out/bin patchShebangs --host ${outDispatchPath}
-  '';
-
-  strictDeps = true;
-
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-
-  buildInputs = lib.optionals (enableStatic && !useMusl && stdenv.cc.libc ? static) [
-    stdenv.cc.libc
-    stdenv.cc.libc.static
-  ];
-
-  enableParallelBuilding = true;
-
-  doCheck = false; # Takes a while, requires extra dependencies
-  passthru = {
-    shellPath = "/bin/ash";
-
-    tests.withCheck = finalAttrs.finalPackage.overrideAttrs (_: {
-      doCheck = true;
-
-      nativeCheckInputs = [
-        hostname
-        zip
-        which
-        simple-http-server
-      ];
-
-      preCheck = ''
-        # Replace hard-coded dependencies on /bin
-        sed -i 's|/bin/date|${lib.getExe' coreutils "date"}|' testsuite/date/date-works-1
-
-        # wget tests rely on network access, use simple-http-server instead
-        simple-http-server --index &
-        sed -i 's|http://www.google.com|http://127.0.0.1:8000|' testsuite/wget/*
-
-        skip-files() {
-          for file in "$@"; do
-            echo "echo SKIPPED $file; exit 0" > $file
-          done
-        }
-
-        skip-testcase() {
-          sed -i "s@testing \"$2\"@echo SKIPPED $2 || testing \"$2\"@" "$1"
-        }
-
-        # Skip known-broken tests
-        export SKIP_KNOWN_BUGS=y
-
-        # There are some semi-expected locale-related issues, disable tests that rely on it
-        export CONFIG_UNICODE_USING_LOCALE=y
-
-        # DISABLE SOME TESTS
-        # TODO(balsoft): fix the tests instead of skipping
-
-        pushd testsuite
-
-        # Weird failures, may or may not be related to locales
-        skip-files du/du-{h,k,l}-works
-
-        # Relies on a default PATH (/bin/ls in particular)
-        skip-files which/which-uses-default-path
-
-        # Hangs indefinitely if run from sandbox
-        skip-files md5sum.tests
-
-        # Doesn't work with coreutils's "false"
-        skip-testcase start-stop-daemon.tests "start-stop-daemon with both -x and -a"
-
-        # Relies on /usr/bin
-        skip-testcase cpio.tests "cpio -p with absolute paths"
-
-        # Relies on suid/guid bits
-        skip-testcase cpio.tests "cpio restores suid/sgid bits"
-
-        popd
-      '';
-    });
-  };
-
-  meta = {
-    description = "Tiny versions of common UNIX utilities in a single small executable";
-    homepage = "https://busybox.net/";
-    license = lib.licenses.gpl2Only;
-    mainProgram = "busybox";
-    maintainers = with lib.maintainers; [
-      TethysSvensson
-      qyliss
-    ];
-    teams = [ lib.teams.security-review ];
-    platforms = lib.platforms.linux;
-    priority = 15; # below systemd (halt, init, poweroff, reboot) and coreutils
-    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "busybox" version;
-  };
-})
diff --git a/pkgs/os-specific/linux/busybox/fix-aarch64-sha1.patch b/pkgs/os-specific/linux/busybox/fix-aarch64-sha1.patch
deleted file mode 100644
index 83fe7a2bb6f1..000000000000
--- a/pkgs/os-specific/linux/busybox/fix-aarch64-sha1.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From upstream commit fixing aarch64 build failure
-
-The sha1_process_block64_shaNI function is x86-specific and needs
-architecture guards to prevent undeclared function errors on ARM64
-and other non-x86 platforms.
-
-This fixes the compile error: 'sha1_process_block64_shaNI' undeclared
-(first use in this function)
-
-Reference: https://lists.busybox.net/pipermail/busybox/2024-September/090943.html
-Upstream patch: https://www.mail-archive.com/busybox@busybox.net/msg29511.html
-
---- a/libbb/hash_md5_sha.c
-+++ b/libbb/hash_md5_sha.c
-@@ -1313,7 +1313,9 @@ unsigned FAST_FUNC sha1_end(sha1_ctx_t *ctx, void *resbuf)
- 	hash_size = 8;
- 	if (ctx->process_block == sha1_process_block64
- #if ENABLE_SHA1_HWACCEL
-+# if defined(__GNUC__) && (defined(__i386__) || defined(__x86_64__))
- 	 || ctx->process_block == sha1_process_block64_shaNI
-+# endif
- #endif
- 	) {
- 		hash_size = 5;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 979e2f3bd7d1..a2ee714752e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7218,14 +7218,6 @@ with pkgs;
     enableExperimental = true;
   };
 
-  busybox = callPackage ../os-specific/linux/busybox {
-    # Fixes libunwind from being dynamically linked to a static binary.
-    stdenv =
-      if (stdenv.targetPlatform.useLLVM or false) then
-        overrideCC stdenv buildPackages.llvmPackages.clangNoLibcxx
-      else
-        stdenv;
-  };
   conky = callPackage ../os-specific/linux/conky (
     {
       lua = lua5_5;
