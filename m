From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qemu: move to pkgs/by-name
Date: Mon, 27 Oct 2025 08:37:13 +0000
Message-ID: <456129.patch.e46c71cdcf80@nixpkgs.nixlore.dev>
In-Reply-To: <456129@nixpkgs.nixlore.dev>
References: <456129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456129/commits/e46c71cdcf80cbf212d19a319d212190e0a74682
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/qemu/binfmt-p-wrapper.c    |  79 ---
 .../virtualization/qemu/binfmt-p-wrapper.nix  |  37 --
 .../qemu/canokey-qemu-memcpy.patch            |  41 --
 .../virtualization/qemu/canokey-qemu.nix      |  66 ---
 .../virtualization/qemu/default.nix           | 455 ------------------
 .../virtualization/qemu/fix-qemu-ga.patch     |  45 --
 .../qemu/force-uid0-on-9p.patch               |  81 ----
 .../virtualization/qemu/skip-macos-icon.patch |  14 -
 pkgs/by-name/qe/qemu/binfmt-p-wrapper.c       |  79 +++
 pkgs/by-name/qe/qemu/binfmt-p-wrapper.nix     |  37 ++
 .../by-name/qe/qemu/canokey-qemu-memcpy.patch |  41 ++
 pkgs/by-name/qe/qemu/canokey-qemu.nix         |  66 +++
 pkgs/by-name/qe/qemu/fix-qemu-ga.patch        |  45 ++
 pkgs/by-name/qe/qemu/force-uid0-on-9p.patch   |  81 ++++
 pkgs/by-name/qe/qemu/package.nix              | 455 ++++++++++++++++++
 pkgs/by-name/qe/qemu/skip-macos-icon.patch    |  14 +
 pkgs/top-level/all-packages.nix               |   6 +-
 17 files changed, 819 insertions(+), 823 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/qemu/binfmt-p-wrapper.c
 delete mode 100644 pkgs/applications/virtualization/qemu/binfmt-p-wrapper.nix
 delete mode 100644 pkgs/applications/virtualization/qemu/canokey-qemu-memcpy.patch
 delete mode 100644 pkgs/applications/virtualization/qemu/canokey-qemu.nix
 delete mode 100644 pkgs/applications/virtualization/qemu/default.nix
 delete mode 100644 pkgs/applications/virtualization/qemu/fix-qemu-ga.patch
 delete mode 100644 pkgs/applications/virtualization/qemu/force-uid0-on-9p.patch
 delete mode 100644 pkgs/applications/virtualization/qemu/skip-macos-icon.patch
 create mode 100644 pkgs/by-name/qe/qemu/binfmt-p-wrapper.c
 create mode 100644 pkgs/by-name/qe/qemu/binfmt-p-wrapper.nix
 create mode 100644 pkgs/by-name/qe/qemu/canokey-qemu-memcpy.patch
 create mode 100644 pkgs/by-name/qe/qemu/canokey-qemu.nix
 create mode 100644 pkgs/by-name/qe/qemu/fix-qemu-ga.patch
 create mode 100644 pkgs/by-name/qe/qemu/force-uid0-on-9p.patch
 create mode 100644 pkgs/by-name/qe/qemu/package.nix
 create mode 100644 pkgs/by-name/qe/qemu/skip-macos-icon.patch

diff --git a/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.c b/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.c
deleted file mode 100644
index f956768862ec..000000000000
--- a/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.c
+++ /dev/null
@@ -1,79 +0,0 @@
-// This is a tiny wrapper that converts the extra arv[0] argument
-// from binfmt-misc with the P flag enabled to QEMU parameters.
-// It also prevents LD_* environment variables from being applied
-// to QEMU itself.
-
-#include <stdio.h>
-#include <stdlib.h>
-#include <string.h>
-#include <unistd.h>
-
-#ifndef TARGET_QEMU
-#error "Define TARGET_QEMU to be the path to the qemu-user binary (e.g., -DTARGET_QEMU=\"/full/path/to/qemu-riscv64\")"
-#endif
-
-extern char **environ;
-
-int main(int argc, char *argv[]) {
-    if (argc < 3) {
-        fprintf(stderr, "%s: This should be run as the binfmt interpreter with the P flag\n", argv[0]);
-        fprintf(stderr, "%s: My preconfigured qemu-user binary: %s\n", argv[0], TARGET_QEMU);
-        return 1;
-    }
-
-    size_t environ_count = 0;
-    for (char **cur = environ; *cur != NULL; ++cur) {
-        environ_count++;
-    }
-
-    size_t new_argc = 3;
-    size_t new_argv_alloc = argc + 2 * environ_count + 2; // [ "-E", env ] for each LD_* env + [ "-0", argv0 ]
-    char **new_argv = (char**)malloc((new_argv_alloc + 1) * sizeof(char*));
-    if (!new_argv) {
-        fprintf(stderr, "FATAL: Failed to allocate new argv array\n");
-        abort();
-    }
-
-    new_argv[0] = TARGET_QEMU;
-    new_argv[1] = "-0";
-    new_argv[2] = argv[2];
-
-    // Pass all LD_ env variables as -E and strip them in `new_environ`
-    size_t new_environc = 0;
-    char **new_environ = (char**)malloc((environ_count + 1) * sizeof(char*));
-    if (!new_environ) {
-        fprintf(stderr, "FATAL: Failed to allocate new environ array\n");
-        abort();
-    }
-
-    for (char **cur = environ; *cur != NULL; ++cur) {
-        if (strncmp("LD_", *cur, 3) == 0) {
-            new_argv[new_argc++] = "-E";
-            new_argv[new_argc++] = *cur;
-        } else {
-            new_environ[new_environc++] = *cur;
-        }
-    }
-    new_environ[new_environc] = NULL;
-
-    size_t new_arg_start = new_argc;
-    new_argc += argc - 3 + 2; // [ "--", full_binary_path ]
-
-    if (argc > 3) {
-        memcpy(&new_argv[new_arg_start + 2], &argv[3], (argc - 3) * sizeof(char**));
-    }
-
-    new_argv[new_arg_start] = "--";
-    new_argv[new_arg_start + 1] = argv[1];
-    new_argv[new_argc] = NULL;
-
-#ifdef DEBUG
-    for (size_t i = 0; i < new_argc; ++i) {
-        fprintf(stderr, "argv[%zu] = %s\n", i, new_argv[i]);
-    }
-#endif
-
-    return execve(new_argv[0], new_argv, new_environ);
-}
-
-// vim: et:ts=4:sw=4
diff --git a/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.nix b/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.nix
deleted file mode 100644
index 57446ecb79c1..000000000000
--- a/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-# binfmt preserve-argv[0] wrapper
-#
-# More details in binfmt-p-wrapper.c
-#
-# The wrapper has to be static so LD_* environment variables
-# cannot affect the execution of the wrapper itself.
-
-{
-  lib,
-  stdenv,
-  enableDebug ? false,
-}:
-
-name: emulator:
-
-stdenv.mkDerivation {
-  inherit name;
-
-  src = ./binfmt-p-wrapper.c;
-
-  dontUnpack = true;
-  dontInstall = true;
-
-  buildInputs = [ stdenv.cc.libc.static or null ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    mkdir -p $out/bin
-    $CC -o $out/bin/${name} -static -std=c99 -O2 \
-        -DTARGET_QEMU=\"${emulator}\" \
-        ${lib.optionalString enableDebug "-DDEBUG"} \
-        $src
-
-    runHook postBuild
-  '';
-}
diff --git a/pkgs/applications/virtualization/qemu/canokey-qemu-memcpy.patch b/pkgs/applications/virtualization/qemu/canokey-qemu-memcpy.patch
deleted file mode 100644
index 578c687f54cf..000000000000
--- a/pkgs/applications/virtualization/qemu/canokey-qemu-memcpy.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From 9e59480d941c40b868ebafa5138bbc71ca87f08e Mon Sep 17 00:00:00 2001
-From: Alyssa Ross <hi@alyssa.is>
-Date: Sat, 18 May 2024 09:55:17 +0200
-Subject: [PATCH] Fix build where memcpy is a macro
-
-I got the following compiler error with Clang 16 building for
-x86_64-apple-darwin:
-
-	/tmp/nix-build-canokey-qemu-0-unstable-2023-06-06.drv-0/source/canokey-core/applets/oath/oath.c:44:50: error: too many arguments provided to function-like macro invocation
-	  memcpy(RDATA, (uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}, 7);
-	                                                 ^
-	/nix/store/vw8y07yai2pjv02s1piw3r5cyhmjbddf-Libsystem-1238.60.2/include/secure/_string.h:64:9: note: macro 'memcpy' defined here
-	#define memcpy(dest, src, len)                                  \
-	        ^
-	/tmp/nix-build-canokey-qemu-0-unstable-2023-06-06.drv-0/source/canokey-core/applets/oath/oath.c:44:3: note: parentheses are required around macro argument containing braced initializer list
-	  memcpy(RDATA, (uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}, 7);
-	  ^
-	                (                                                                            )
-	1 error generated.
-
-Link: https://github.com/canokeys/canokey-core/pull/85
----
- canokey-core/applets/oath/oath.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/canokey-core/applets/oath/oath.c b/canokey-core/applets/oath/oath.c
-index bd8361a..2d2c0ef 100644
---- a/canokey-core/applets/oath/oath.c
-+++ b/canokey-core/applets/oath/oath.c
-@@ -41,7 +41,7 @@ int oath_install(uint8_t reset) {
- static int oath_select(const CAPDU *capdu, RAPDU *rapdu) {
-   if (P2 != 0x00) EXCEPT(SW_WRONG_P1P2);
- 
--  memcpy(RDATA, (uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}, 7);
-+  memcpy(RDATA, ((uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}), 7);
-   if (read_attr(OATH_FILE, ATTR_HANDLE, RDATA + 7, HANDLE_LEN) < 0) return -1;
-   LL = 7 + HANDLE_LEN;
- 
--- 
-2.44.0
-
diff --git a/pkgs/applications/virtualization/qemu/canokey-qemu.nix b/pkgs/applications/virtualization/qemu/canokey-qemu.nix
deleted file mode 100644
index be8235b8dda4..000000000000
--- a/pkgs/applications/virtualization/qemu/canokey-qemu.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  unstableGitUpdater,
-}:
-stdenv.mkDerivation rec {
-  pname = "canokey-qemu";
-  version = "0-unstable-2023-06-06";
-  rev = "151568c34f5e92b086b7a3a62a11c43dd39f628b";
-
-  src = fetchFromGitHub {
-    owner = "canokeys";
-    repo = "canokey-qemu";
-    inherit rev;
-    fetchSubmodules = true;
-    hash = "sha256-4V/2UOgGWgL+tFJO/k90bCDjWSVyIpxw3nYi9NU/OxA=";
-  };
-
-  patches = [
-    ./canokey-qemu-memcpy.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace canokey-core/CMakeLists.txt \
-      --replace "COMMAND git describe --always --tags --long --abbrev=8 --dirty >>" "COMMAND echo '$rev' >>"
-  '';
-
-  preConfigure = ''
-    cmakeFlagsArray+=(
-      -DCMAKE_C_FLAGS=${
-        lib.escapeShellArg (
-          [
-            "-Wno-error=unused-but-set-parameter"
-            "-Wno-error=unused-but-set-variable"
-          ]
-          ++ lib.optionals stdenv.cc.isClang [
-            "-Wno-error=documentation"
-          ]
-        )
-      }
-    )
-  '';
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [ cmake ];
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    homepage = "https://github.com/canokeys/canokey-qemu";
-    description = "CanoKey QEMU Virt Card";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ oxalica ];
-    # Uses a four‐year‐old patched vendored version of Mbed TLS for
-    # cryptography that doesn’t build with CMake 4. Doesn’t build with
-    # gurrent versions of `canokey-core`, either. No upstream
-    # development since 2023.
-    broken = true;
-  };
-}
diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
deleted file mode 100644
index 45af6fe007a7..000000000000
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ /dev/null
@@ -1,455 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  python3Packages,
-  zlib,
-  pkg-config,
-  glib,
-  buildPackages,
-  pixman,
-  vde2,
-  alsa-lib,
-  flex,
-  bison,
-  lzo,
-  snappy,
-  libaio,
-  libtasn1,
-  gnutls,
-  curl,
-  dtc,
-  ninja,
-  meson,
-  perl,
-  sigtool,
-  makeWrapper,
-  removeReferencesTo,
-  attr,
-  libcap,
-  libcap_ng,
-  socat,
-  libslirp,
-  libcbor,
-  guestAgentSupport ?
-    (with stdenv.hostPlatform; isLinux || isNetBSD || isOpenBSD || isSunOS || isWindows) && !minimal,
-  numaSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAarch32 && !minimal,
-  numactl,
-  seccompSupport ? stdenv.hostPlatform.isLinux && !minimal,
-  libseccomp,
-  alsaSupport ? lib.hasSuffix "linux" stdenv.hostPlatform.system && !nixosTestRunner && !minimal,
-  pulseSupport ? !stdenv.hostPlatform.isDarwin && !nixosTestRunner && !minimal,
-  libpulseaudio,
-  pipewireSupport ? !stdenv.hostPlatform.isDarwin && !nixosTestRunner && !minimal,
-  pipewire,
-  sdlSupport ? !stdenv.hostPlatform.isDarwin && !nixosTestRunner && !minimal,
-  SDL2,
-  SDL2_image,
-  jackSupport ? !stdenv.hostPlatform.isDarwin && !nixosTestRunner && !minimal,
-  libjack2,
-  gtkSupport ? !stdenv.hostPlatform.isDarwin && !xenSupport && !nixosTestRunner && !minimal,
-  gtk3,
-  gettext,
-  vte,
-  wrapGAppsHook3,
-  vncSupport ? !nixosTestRunner && !minimal,
-  libjpeg,
-  libpng,
-  smartcardSupport ? !nixosTestRunner && !minimal,
-  libcacard,
-  spiceSupport ? true && !nixosTestRunner && !minimal,
-  spice,
-  spice-protocol,
-  ncursesSupport ? !nixosTestRunner && !minimal,
-  ncurses,
-  usbredirSupport ? spiceSupport,
-  usbredir,
-  xenSupport ? false,
-  xen,
-  cephSupport ? false,
-  ceph,
-  glusterfsSupport ? false,
-  glusterfs,
-  libuuid,
-  openGLSupport ? sdlSupport,
-  libgbm,
-  libepoxy,
-  libdrm,
-  rutabagaSupport ?
-    openGLSupport && !minimal && lib.meta.availableOn stdenv.hostPlatform rutabaga_gfx,
-  rutabaga_gfx,
-  virglSupport ? openGLSupport,
-  virglrenderer,
-  libiscsiSupport ? !minimal,
-  libiscsi,
-  smbdSupport ? false,
-  samba,
-  tpmSupport ? !minimal,
-  uringSupport ? stdenv.hostPlatform.isLinux && !userOnly,
-  liburing,
-  fuseSupport ? stdenv.hostPlatform.isLinux && !minimal,
-  fuse3,
-  canokeySupport ? false,
-  canokey-qemu,
-  capstoneSupport ? !minimal,
-  capstone,
-  valgrindSupport ? false,
-  valgrind-light,
-  pluginsSupport ? !stdenv.hostPlatform.isStatic,
-  enableDocs ? !minimal || toolsOnly,
-  enableTools ? !minimal || toolsOnly,
-  enableBlobs ? !minimal || toolsOnly,
-  hostCpuOnly ? false,
-  hostCpuTargets ? (
-    if toolsOnly then
-      [ ]
-    else if xenSupport then
-      [ "i386-softmmu" ]
-    else if hostCpuOnly then
-      (
-        lib.optional stdenv.hostPlatform.isx86_64 "i386-softmmu"
-        ++ [ "${stdenv.hostPlatform.qemuArch}-softmmu" ]
-      )
-    else
-      null
-  ),
-  nixosTestRunner ? false,
-  toolsOnly ? false,
-  userOnly ? false,
-  minimal ? toolsOnly || userOnly,
-  gitUpdater,
-  qemu-utils, # for tests attribute
-}:
-
-assert lib.assertMsg (
-  xenSupport -> hostCpuTargets == [ "i386-softmmu" ]
-) "Xen should not use any other QEMU architecture other than i386.";
-
-let
-  hexagonSupport = hostCpuTargets == null || lib.elem "hexagon" hostCpuTargets;
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname =
-    "qemu"
-    + lib.optionalString xenSupport "-xen"
-    + lib.optionalString hostCpuOnly "-host-cpu-only"
-    + lib.optionalString nixosTestRunner "-for-vm-tests"
-    + lib.optionalString toolsOnly "-utils"
-    + lib.optionalString userOnly "-user";
-  version = "10.2.1";
-
-  src = fetchurl {
-    url = "https://download.qemu.org/qemu-${finalAttrs.version}.tar.xz";
-    hash = "sha256-o3F0d9jiyE1jC//7wg9s0yk+tFqh5trG0MwnaJmRyeE=";
-  };
-
-  depsBuildBuild = [
-    buildPackages.stdenv.cc
-  ]
-  ++ lib.optionals hexagonSupport [ pkg-config ];
-
-  nativeBuildInputs = [
-    makeWrapper
-    removeReferencesTo
-    pkg-config
-    flex
-    bison
-    meson
-    ninja
-    perl
-
-    # For python changes other than simple package additions, ping @dramforever for review.
-    # Don't change `python3Packages` to `python3.pkgs.*`, breaks cross-compilation.
-    python3Packages.distlib
-    # Hooks from the python package are needed to add `$pythonPath` so
-    # `python/scripts/mkvenv.py` can detect `meson` otherwise the vendored meson without patches will be used.
-    python3Packages.python
-  ]
-  ++ lib.optionals gtkSupport [ wrapGAppsHook3 ]
-  ++ lib.optionals enableDocs [
-    python3Packages.sphinx
-    python3Packages.sphinx-rtd-theme
-  ]
-  ++ lib.optionals hexagonSupport [ glib ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    sigtool
-  ]
-  ++ lib.optionals (!userOnly) [ dtc ];
-
-  # gnutls is required for crypto support (luks) in qemu-img
-  buildInputs = [
-    glib
-    gnutls
-    zlib
-  ]
-  ++ lib.optionals (!minimal) [
-    dtc
-    pixman
-    vde2
-    lzo
-    snappy
-    libtasn1
-    libslirp
-    libcbor
-  ]
-  ++ lib.optionals (!userOnly) [ curl ]
-  ++ lib.optionals ncursesSupport [ ncurses ]
-  ++ lib.optionals seccompSupport [ libseccomp ]
-  ++ lib.optionals numaSupport [ numactl ]
-  ++ lib.optionals alsaSupport [ alsa-lib ]
-  ++ lib.optionals pulseSupport [ libpulseaudio ]
-  ++ lib.optionals pipewireSupport [ pipewire ]
-  ++ lib.optionals sdlSupport [
-    SDL2
-    SDL2_image
-  ]
-  ++ lib.optionals jackSupport [ libjack2 ]
-  ++ lib.optionals gtkSupport [
-    gtk3
-    gettext
-    vte
-  ]
-  ++ lib.optionals vncSupport [
-    libjpeg
-    libpng
-  ]
-  ++ lib.optionals smartcardSupport [ libcacard ]
-  ++ lib.optionals spiceSupport [
-    spice-protocol
-    spice
-  ]
-  ++ lib.optionals usbredirSupport [ usbredir ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && !userOnly) [
-    libcap_ng
-    libcap
-    attr
-    libaio
-  ]
-  ++ lib.optionals xenSupport [ xen ]
-  ++ lib.optionals cephSupport [ ceph ]
-  ++ lib.optionals glusterfsSupport [
-    glusterfs
-    libuuid
-  ]
-  ++ lib.optionals openGLSupport [
-    libgbm
-    libepoxy
-    libdrm
-  ]
-  ++ lib.optionals rutabagaSupport [ rutabaga_gfx ]
-  ++ lib.optionals virglSupport [ virglrenderer ]
-  ++ lib.optionals libiscsiSupport [ libiscsi ]
-  ++ lib.optionals smbdSupport [ samba ]
-  ++ lib.optionals uringSupport [ liburing ]
-  ++ lib.optionals fuseSupport [ fuse3 ]
-  ++ lib.optionals canokeySupport [ canokey-qemu ]
-  ++ lib.optionals capstoneSupport [ capstone ]
-  ++ lib.optionals valgrindSupport [ valgrind-light ];
-
-  dontUseMesonConfigure = true; # meson's configurePhase isn't compatible with qemu build
-  dontAddStaticConfigureFlags = true;
-
-  outputs = [ "out" ] ++ lib.optional enableDocs "doc" ++ lib.optional guestAgentSupport "ga";
-  separateDebugInfo = true;
-
-  patches = [
-    ./fix-qemu-ga.patch
-
-    # On macOS, QEMU uses `Rez(1)` and `SetFile(1)` to attach its icon
-    # to the binary. Unfortunately, those commands are proprietary,
-    # deprecated since Xcode 6, and operate on resource forks, which
-    # these days are stored in extended attributes, which aren’t
-    # supported in the Nix store. So we patch out the calls.
-    ./skip-macos-icon.patch
-
-    # Workaround for upstream issue with nested virtualisation: https://gitlab.com/qemu-project/qemu/-/issues/1008
-    (fetchpatch {
-      url = "https://gitlab.com/qemu-project/qemu/-/commit/3e4546d5bd38a1e98d4bd2de48631abf0398a3a2.diff";
-      sha256 = "sha256-oC+bRjEHixv1QEFO9XAm4HHOwoiT+NkhknKGPydnZ5E=";
-      revert = true;
-    })
-  ]
-  ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch;
-
-  postPatch = ''
-    # Otherwise tries to ensure /var/run exists.
-    sed -i "/install_emptydir(get_option('localstatedir') \/ 'run')/d" \
-        qga/meson.build
-  '';
-
-  preConfigure = ''
-    unset CPP # intereferes with dependency calculation
-    # this script isn't marked as executable b/c it's indirectly used by meson. Needed to patch its shebang
-    chmod +x ./scripts/shaderinclude.py
-    patchShebangs .
-    # avoid conflicts with libc++ include for <version>
-    mv VERSION QEMU_VERSION
-    substituteInPlace configure \
-      --replace-fail '$source_path/VERSION' '$source_path/QEMU_VERSION'
-    substituteInPlace meson.build \
-      --replace-fail "'VERSION'" "'QEMU_VERSION'"
-    substituteInPlace docs/conf.py \
-      --replace-fail "'../VERSION'" "'../QEMU_VERSION'"
-    substituteInPlace python/qemu/machine/machine.py \
-      --replace-fail /var/tmp "$TMPDIR"
-  '';
-
-  configureFlags = [
-    "--disable-strip" # We'll strip ourselves after separating debug info.
-    "--enable-gnutls" # auto detection only works when building with --enable-system
-    (lib.enableFeature enableDocs "docs")
-    (lib.enableFeature enableTools "tools")
-    "--localstatedir=/var"
-    "--sysconfdir=/etc"
-    "--cross-prefix=${stdenv.cc.targetPrefix}"
-    (lib.enableFeature guestAgentSupport "guest-agent")
-  ]
-  ++ lib.optional numaSupport "--enable-numa"
-  ++ lib.optional seccompSupport "--enable-seccomp"
-  ++ lib.optional smartcardSupport "--enable-smartcard"
-  ++ lib.optional spiceSupport "--enable-spice"
-  ++ lib.optional usbredirSupport "--enable-usb-redir"
-  ++ lib.optional (hostCpuTargets != null) "--target-list=${lib.concatStringsSep "," hostCpuTargets}"
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "--enable-cocoa"
-    "--enable-hvf"
-  ]
-  ++ lib.optional (stdenv.hostPlatform.isLinux && !userOnly) "--enable-linux-aio"
-  ++ lib.optional gtkSupport "--enable-gtk"
-  ++ lib.optional xenSupport "--enable-xen"
-  ++ lib.optional cephSupport "--enable-rbd"
-  ++ lib.optional glusterfsSupport "--enable-glusterfs"
-  ++ lib.optional openGLSupport "--enable-opengl"
-  ++ lib.optional virglSupport "--enable-virglrenderer"
-  ++ lib.optional tpmSupport "--enable-tpm"
-  ++ lib.optional libiscsiSupport "--enable-libiscsi"
-  ++ lib.optional smbdSupport "--smbd=${samba}/bin/smbd"
-  ++ lib.optional uringSupport "--enable-linux-io-uring"
-  ++ lib.optional fuseSupport "--enable-fuse"
-  ++ lib.optional canokeySupport "--enable-canokey"
-  ++ lib.optional capstoneSupport "--enable-capstone"
-  ++ lib.optional (!pluginsSupport) "--disable-plugins"
-  ++ lib.optional (!enableBlobs) "--disable-install-blobs"
-  ++ lib.optional userOnly "--disable-system"
-  ++ lib.optional stdenv.hostPlatform.isStatic "--static";
-
-  dontWrapGApps = true;
-
-  # QEMU attaches entitlements with codesign and strip removes those,
-  # voiding the entitlements and making it non-operational.
-  # The alternative is to re-sign with entitlements after stripping:
-  # * https://github.com/qemu/qemu/blob/v6.1.0/scripts/entitlement.sh#L25
-  dontStrip = stdenv.hostPlatform.isDarwin;
-
-  postFixup = ''
-    # the .desktop is both invalid and pointless
-    rm -f $out/share/applications/qemu.desktop
-  ''
-  + lib.optionalString guestAgentSupport ''
-    # move qemu-ga (guest agent) to separate output
-    mkdir -p $ga/bin
-    mv $out/bin/qemu-ga $ga/bin/
-    ln -s $ga/bin/qemu-ga $out/bin
-    remove-references-to -t $out $ga/bin/qemu-ga
-  ''
-  + lib.optionalString gtkSupport ''
-    # wrap GTK Binaries
-    for f in $out/bin/qemu-system-*; do
-      wrapGApp $f
-    done
-  ''
-  + lib.optionalString stdenv.hostPlatform.isStatic ''
-    # HACK: Otherwise the result will have the entire buildInputs closure
-    # injected by the pkgsStatic stdenv
-    # <https://github.com/NixOS/nixpkgs/issues/83667>
-    rm -f $out/nix-support/propagated-build-inputs
-  '';
-  preBuild = "cd build";
-
-  # tests can still timeout on slower systems
-  doCheck = false;
-  nativeCheckInputs = [ socat ];
-  preCheck = ''
-    # time limits are a little meagre for a build machine that's
-    # potentially under load.
-    substituteInPlace ../tests/unit/meson.build \
-      --replace 'timeout: slow_tests' 'timeout: 50 * slow_tests'
-    substituteInPlace ../tests/qtest/meson.build \
-      --replace 'timeout: slow_qtests' 'timeout: 50 * slow_qtests'
-    substituteInPlace ../tests/fp/meson.build \
-      --replace 'timeout: 90)' 'timeout: 300)'
-
-    # point tests towards correct binaries
-    substituteInPlace ../tests/unit/test-qga.c \
-      --replace '/bin/bash' "$(type -P bash)" \
-      --replace '/bin/echo' "$(type -P echo)"
-    substituteInPlace ../tests/unit/test-io-channel-command.c \
-      --replace '/bin/socat' "$(type -P socat)"
-
-    # combined with a long package name, some temp socket paths
-    # can end up exceeding max socket name len
-    substituteInPlace ../tests/qtest/bios-tables-test.c \
-      --replace 'qemu-test_acpi_%s_tcg_%s' '%s_%s'
-
-    # get-fsinfo attempts to access block devices, disallowed by sandbox
-    sed -i -e '/\/qga\/get-fsinfo/d' -e '/\/qga\/blacklist/d' \
-      ../tests/unit/test-qga.c
-
-    # xattrs are not allowed in the sandbox
-    substituteInPlace ../tests/qtest/virtio-9p-test.c \
-      --replace-fail mapped-xattr mapped-file
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # skip test that stalls on darwin, perhaps due to subtle differences
-    # in fifo behaviour
-    substituteInPlace ../tests/unit/meson.build \
-      --replace "'test-io-channel-command'" "#'test-io-channel-command'"
-  '';
-
-  # Add a ‘qemu-kvm’ wrapper for compatibility/convenience.
-  postInstall = lib.optionalString (!minimal && !xenSupport) ''
-    ln -s $out/bin/qemu-system-${stdenv.hostPlatform.qemuArch} $out/bin/qemu-kvm
-  '';
-
-  passthru = {
-    qemu-system-i386 = "bin/qemu-system-i386";
-    tests = lib.optionalAttrs (!toolsOnly) {
-      qemu-tests = finalAttrs.finalPackage.overrideAttrs (_: {
-        doCheck = true;
-      });
-      qemu-utils-builds = qemu-utils;
-    };
-    updateScript = gitUpdater {
-      # No nicer place to find latest release.
-      url = "https://gitlab.com/qemu-project/qemu.git";
-      rev-prefix = "v";
-      ignoredVersions = "(alpha|beta|rc).*";
-    };
-  };
-
-  # Builds in ~3h with 2 cores, and ~20m with a big-parallel builder.
-  requiredSystemFeatures = [ "big-parallel" ];
-
-  meta =
-
-    {
-      homepage = "https://www.qemu.org/";
-      description = "Generic and open source machine emulator and virtualizer";
-      license = lib.licenses.gpl2Plus;
-      maintainers = with lib.maintainers; [ qyliss ];
-      teams = lib.optionals xenSupport xen.meta.teams;
-      platforms = lib.platforms.unix;
-    }
-    # toolsOnly: Does not have qemu-kvm and there's no main support tool
-    # userOnly: There's one qemu-<arch> for every architecture
-    // lib.optionalAttrs (!toolsOnly && !userOnly) {
-      mainProgram = "qemu-kvm";
-    }
-    # userOnly: https://qemu.readthedocs.io/en/v9.0.2/user/main.html
-    // lib.optionalAttrs userOnly {
-      platforms = with lib.platforms; (linux ++ freebsd ++ openbsd ++ netbsd);
-      description = "QEMU User space emulator - launch executables compiled for one CPU on another CPU";
-    };
-})
diff --git a/pkgs/applications/virtualization/qemu/fix-qemu-ga.patch b/pkgs/applications/virtualization/qemu/fix-qemu-ga.patch
deleted file mode 100644
index 9a4a7f0d432e..000000000000
--- a/pkgs/applications/virtualization/qemu/fix-qemu-ga.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-diff --git a/qga/commands-posix.c b/qga/commands-posix.c
-index c2bd0b4316..47cee1c351 100644
---- a/qga/commands-posix.c
-+++ b/qga/commands-posix.c
-@@ -246,7 +246,7 @@ void qmp_guest_shutdown(const char *mode, Error **errp)
-         return;
-     }
- 
--    const char *argv[] = {"/sbin/shutdown",
-+    const char *argv[] = {"/run/current-system/sw/bin/shutdown",
- #ifdef CONFIG_SOLARIS
-                           shutdown_flag, "-g0", "-y",
- #elif defined(CONFIG_BSD)
-@@ -257,6 +257,10 @@ void qmp_guest_shutdown(const char *mode, Error **errp)
-                           "hypervisor initiated shutdown", (char *) NULL};
- 
-     ga_run_command(argv, NULL, "shutdown", &local_err);
-+    if (local_err) {
-+        argv[0] = "/sbin/shutdown";
-+        ga_run_command(argv, NULL, "shutdown", &local_err);
-+    }
-     if (local_err) {
-         error_propagate(errp, local_err);
-         return;
-@@ -270,7 +274,7 @@ void qmp_guest_set_time(bool has_time, int64_t time_ns, Error **errp)
-     int ret;
-     Error *local_err = NULL;
-     struct timeval tv;
--    const char *argv[] = {"/sbin/hwclock", has_time ? "-w" : "-s", NULL};
-+    const char *argv[] = {"/run/current-system/sw/bin/hwclock", has_time ? "-w" : "-s", NULL};
- 
-     /* If user has passed a time, validate and set it. */
-     if (has_time) {
-@@ -303,6 +307,11 @@ void qmp_guest_set_time(bool has_time, int64_t time_ns, Error **errp)
-      * hardware clock (RTC). */
-     ga_run_command(argv, NULL, "set hardware clock to system time",
-                    &local_err);
-+    if (local_err) {
-+        argv[0] = "/sbin/hwclock";
-+        ga_run_command(argv, NULL, "set hardware clock to system time",
-+                       &local_err);
-+    }
-     if (local_err) {
-         error_propagate(errp, local_err);
-         return;
diff --git a/pkgs/applications/virtualization/qemu/force-uid0-on-9p.patch b/pkgs/applications/virtualization/qemu/force-uid0-on-9p.patch
deleted file mode 100644
index 9ece10973758..000000000000
--- a/pkgs/applications/virtualization/qemu/force-uid0-on-9p.patch
+++ /dev/null
@@ -1,81 +0,0 @@
-diff --git a/hw/9pfs/9p-local.c b/hw/9pfs/9p-local.c
-index 45e9a1f9b0..494ee00c66 100644
---- a/hw/9pfs/9p-local.c
-+++ b/hw/9pfs/9p-local.c
-@@ -84,6 +84,23 @@ static void unlinkat_preserve_errno(int dirfd, const char *path, int flags)
- 
- #define VIRTFS_META_DIR ".virtfs_metadata"
- 
-+static int is_in_store_path(const char *path)
-+{
-+    static char *store_path = NULL;
-+    static ssize_t store_path_len = -1;
-+
-+    if (store_path_len == -1) {
-+        if ((store_path = getenv("NIX_STORE")) != NULL)
-+            store_path_len = strlen(store_path);
-+        else
-+            store_path_len = 0;
-+    }
-+
-+    if (store_path_len > 0)
-+        return strncmp(path, store_path, store_path_len) == 0;
-+    return 0;
-+}
-+
- static FILE *local_fopenat(int dirfd, const char *name, const char *mode)
- {
-     int fd, o_mode = 0;
-@@ -161,6 +178,8 @@ static int local_lstat(FsContext *fs_ctx, V9fsPath *fs_path, struct stat *stbuf)
-     if (err) {
-         goto err_out;
-     }
-+    stbuf->st_uid = 0;
-+    stbuf->st_gid = 0;
-     if (fs_ctx->export_flags & V9FS_SM_MAPPED) {
-         /* Actual credentials are part of extended attrs */
-         uid_t tmp_uid;
-@@ -280,6 +299,9 @@ static int fchmodat_nofollow(int dirfd, const char *name, mode_t mode)
- {
-     int fd, ret;
- 
-+    if (is_in_store_path(name))
-+        return 0;
-+
-     /* FIXME: this should be handled with fchmodat(AT_SYMLINK_NOFOLLOW).
-      * Unfortunately, the linux kernel doesn't implement it yet. As an
-      * alternative, let's open the file and use fchmod() instead. This
-@@ -661,6 +683,8 @@ static int local_fstat(FsContext *fs_ctx, int fid_type,
-     if (err) {
-         return err;
-     }
-+    stbuf->st_uid = 0;
-+    stbuf->st_gid = 0;
-     if (fs_ctx->export_flags & V9FS_SM_MAPPED) {
-         /* Actual credentials are part of extended attrs */
-         uid_t tmp_uid;
-@@ -795,8 +819,11 @@ static int local_symlink(FsContext *fs_ctx, const char *oldpath,
-         if (err) {
-             goto out;
-         }
--        err = fchownat(dirfd, name, credp->fc_uid, credp->fc_gid,
--                       AT_SYMLINK_NOFOLLOW);
-+        if (is_in_store_path(name))
-+            err = 0;
-+        else
-+            err = fchownat(dirfd, name, credp->fc_uid, credp->fc_gid,
-+                           AT_SYMLINK_NOFOLLOW);
-         if (err == -1) {
-             /*
-              * If we fail to change ownership and if we are
-@@ -911,7 +938,9 @@ static int local_chown(FsContext *fs_ctx, V9fsPath *fs_path, FsCred *credp)
-         goto out;
-     }
- 
--    if ((credp->fc_uid == -1 && credp->fc_gid == -1) ||
-+    if (is_in_store_path(name)) {
-+        ret = 0;
-+    } else if ((credp->fc_uid == -1 && credp->fc_gid == -1) ||
-         (fs_ctx->export_flags & V9FS_SM_PASSTHROUGH) ||
-         (fs_ctx->export_flags & V9FS_SM_NONE)) {
-         ret = fchownat(dirfd, name, credp->fc_uid, credp->fc_gid,
diff --git a/pkgs/applications/virtualization/qemu/skip-macos-icon.patch b/pkgs/applications/virtualization/qemu/skip-macos-icon.patch
deleted file mode 100644
index 4f6f3a9a9e4a..000000000000
--- a/pkgs/applications/virtualization/qemu/skip-macos-icon.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/scripts/entitlement.sh b/scripts/entitlement.sh
-index 0f412949ec..23f56d083a 100755
---- a/scripts/entitlement.sh
-+++ b/scripts/entitlement.sh
-@@ -25,9 +25,5 @@
-   codesign --entitlements "$ENTITLEMENT" --force -s - "$SRC"
- fi
- 
--# Add the QEMU icon to the binary on Mac OS
--Rez -append "$ICON" -o "$SRC"
--SetFile -a C "$SRC"
--
- mv -f "$SRC" "$DST"
- trap '' exit
diff --git a/pkgs/by-name/qe/qemu/binfmt-p-wrapper.c b/pkgs/by-name/qe/qemu/binfmt-p-wrapper.c
new file mode 100644
index 000000000000..f956768862ec
--- /dev/null
+++ b/pkgs/by-name/qe/qemu/binfmt-p-wrapper.c
@@ -0,0 +1,79 @@
+// This is a tiny wrapper that converts the extra arv[0] argument
+// from binfmt-misc with the P flag enabled to QEMU parameters.
+// It also prevents LD_* environment variables from being applied
+// to QEMU itself.
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+#ifndef TARGET_QEMU
+#error "Define TARGET_QEMU to be the path to the qemu-user binary (e.g., -DTARGET_QEMU=\"/full/path/to/qemu-riscv64\")"
+#endif
+
+extern char **environ;
+
+int main(int argc, char *argv[]) {
+    if (argc < 3) {
+        fprintf(stderr, "%s: This should be run as the binfmt interpreter with the P flag\n", argv[0]);
+        fprintf(stderr, "%s: My preconfigured qemu-user binary: %s\n", argv[0], TARGET_QEMU);
+        return 1;
+    }
+
+    size_t environ_count = 0;
+    for (char **cur = environ; *cur != NULL; ++cur) {
+        environ_count++;
+    }
+
+    size_t new_argc = 3;
+    size_t new_argv_alloc = argc + 2 * environ_count + 2; // [ "-E", env ] for each LD_* env + [ "-0", argv0 ]
+    char **new_argv = (char**)malloc((new_argv_alloc + 1) * sizeof(char*));
+    if (!new_argv) {
+        fprintf(stderr, "FATAL: Failed to allocate new argv array\n");
+        abort();
+    }
+
+    new_argv[0] = TARGET_QEMU;
+    new_argv[1] = "-0";
+    new_argv[2] = argv[2];
+
+    // Pass all LD_ env variables as -E and strip them in `new_environ`
+    size_t new_environc = 0;
+    char **new_environ = (char**)malloc((environ_count + 1) * sizeof(char*));
+    if (!new_environ) {
+        fprintf(stderr, "FATAL: Failed to allocate new environ array\n");
+        abort();
+    }
+
+    for (char **cur = environ; *cur != NULL; ++cur) {
+        if (strncmp("LD_", *cur, 3) == 0) {
+            new_argv[new_argc++] = "-E";
+            new_argv[new_argc++] = *cur;
+        } else {
+            new_environ[new_environc++] = *cur;
+        }
+    }
+    new_environ[new_environc] = NULL;
+
+    size_t new_arg_start = new_argc;
+    new_argc += argc - 3 + 2; // [ "--", full_binary_path ]
+
+    if (argc > 3) {
+        memcpy(&new_argv[new_arg_start + 2], &argv[3], (argc - 3) * sizeof(char**));
+    }
+
+    new_argv[new_arg_start] = "--";
+    new_argv[new_arg_start + 1] = argv[1];
+    new_argv[new_argc] = NULL;
+
+#ifdef DEBUG
+    for (size_t i = 0; i < new_argc; ++i) {
+        fprintf(stderr, "argv[%zu] = %s\n", i, new_argv[i]);
+    }
+#endif
+
+    return execve(new_argv[0], new_argv, new_environ);
+}
+
+// vim: et:ts=4:sw=4
diff --git a/pkgs/by-name/qe/qemu/binfmt-p-wrapper.nix b/pkgs/by-name/qe/qemu/binfmt-p-wrapper.nix
new file mode 100644
index 000000000000..57446ecb79c1
--- /dev/null
+++ b/pkgs/by-name/qe/qemu/binfmt-p-wrapper.nix
@@ -0,0 +1,37 @@
+# binfmt preserve-argv[0] wrapper
+#
+# More details in binfmt-p-wrapper.c
+#
+# The wrapper has to be static so LD_* environment variables
+# cannot affect the execution of the wrapper itself.
+
+{
+  lib,
+  stdenv,
+  enableDebug ? false,
+}:
+
+name: emulator:
+
+stdenv.mkDerivation {
+  inherit name;
+
+  src = ./binfmt-p-wrapper.c;
+
+  dontUnpack = true;
+  dontInstall = true;
+
+  buildInputs = [ stdenv.cc.libc.static or null ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p $out/bin
+    $CC -o $out/bin/${name} -static -std=c99 -O2 \
+        -DTARGET_QEMU=\"${emulator}\" \
+        ${lib.optionalString enableDebug "-DDEBUG"} \
+        $src
+
+    runHook postBuild
+  '';
+}
diff --git a/pkgs/by-name/qe/qemu/canokey-qemu-memcpy.patch b/pkgs/by-name/qe/qemu/canokey-qemu-memcpy.patch
new file mode 100644
index 000000000000..578c687f54cf
--- /dev/null
+++ b/pkgs/by-name/qe/qemu/canokey-qemu-memcpy.patch
@@ -0,0 +1,41 @@
+From 9e59480d941c40b868ebafa5138bbc71ca87f08e Mon Sep 17 00:00:00 2001
+From: Alyssa Ross <hi@alyssa.is>
+Date: Sat, 18 May 2024 09:55:17 +0200
+Subject: [PATCH] Fix build where memcpy is a macro
+
+I got the following compiler error with Clang 16 building for
+x86_64-apple-darwin:
+
+	/tmp/nix-build-canokey-qemu-0-unstable-2023-06-06.drv-0/source/canokey-core/applets/oath/oath.c:44:50: error: too many arguments provided to function-like macro invocation
+	  memcpy(RDATA, (uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}, 7);
+	                                                 ^
+	/nix/store/vw8y07yai2pjv02s1piw3r5cyhmjbddf-Libsystem-1238.60.2/include/secure/_string.h:64:9: note: macro 'memcpy' defined here
+	#define memcpy(dest, src, len)                                  \
+	        ^
+	/tmp/nix-build-canokey-qemu-0-unstable-2023-06-06.drv-0/source/canokey-core/applets/oath/oath.c:44:3: note: parentheses are required around macro argument containing braced initializer list
+	  memcpy(RDATA, (uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}, 7);
+	  ^
+	                (                                                                            )
+	1 error generated.
+
+Link: https://github.com/canokeys/canokey-core/pull/85
+---
+ canokey-core/applets/oath/oath.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/canokey-core/applets/oath/oath.c b/canokey-core/applets/oath/oath.c
+index bd8361a..2d2c0ef 100644
+--- a/canokey-core/applets/oath/oath.c
++++ b/canokey-core/applets/oath/oath.c
+@@ -41,7 +41,7 @@ int oath_install(uint8_t reset) {
+ static int oath_select(const CAPDU *capdu, RAPDU *rapdu) {
+   if (P2 != 0x00) EXCEPT(SW_WRONG_P1P2);
+ 
+-  memcpy(RDATA, (uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}, 7);
++  memcpy(RDATA, ((uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}), 7);
+   if (read_attr(OATH_FILE, ATTR_HANDLE, RDATA + 7, HANDLE_LEN) < 0) return -1;
+   LL = 7 + HANDLE_LEN;
+ 
+-- 
+2.44.0
+
diff --git a/pkgs/by-name/qe/qemu/canokey-qemu.nix b/pkgs/by-name/qe/qemu/canokey-qemu.nix
new file mode 100644
index 000000000000..be8235b8dda4
--- /dev/null
+++ b/pkgs/by-name/qe/qemu/canokey-qemu.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  unstableGitUpdater,
+}:
+stdenv.mkDerivation rec {
+  pname = "canokey-qemu";
+  version = "0-unstable-2023-06-06";
+  rev = "151568c34f5e92b086b7a3a62a11c43dd39f628b";
+
+  src = fetchFromGitHub {
+    owner = "canokeys";
+    repo = "canokey-qemu";
+    inherit rev;
+    fetchSubmodules = true;
+    hash = "sha256-4V/2UOgGWgL+tFJO/k90bCDjWSVyIpxw3nYi9NU/OxA=";
+  };
+
+  patches = [
+    ./canokey-qemu-memcpy.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace canokey-core/CMakeLists.txt \
+      --replace "COMMAND git describe --always --tags --long --abbrev=8 --dirty >>" "COMMAND echo '$rev' >>"
+  '';
+
+  preConfigure = ''
+    cmakeFlagsArray+=(
+      -DCMAKE_C_FLAGS=${
+        lib.escapeShellArg (
+          [
+            "-Wno-error=unused-but-set-parameter"
+            "-Wno-error=unused-but-set-variable"
+          ]
+          ++ lib.optionals stdenv.cc.isClang [
+            "-Wno-error=documentation"
+          ]
+        )
+      }
+    )
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/canokeys/canokey-qemu";
+    description = "CanoKey QEMU Virt Card";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ oxalica ];
+    # Uses a four‐year‐old patched vendored version of Mbed TLS for
+    # cryptography that doesn’t build with CMake 4. Doesn’t build with
+    # gurrent versions of `canokey-core`, either. No upstream
+    # development since 2023.
+    broken = true;
+  };
+}
diff --git a/pkgs/by-name/qe/qemu/fix-qemu-ga.patch b/pkgs/by-name/qe/qemu/fix-qemu-ga.patch
new file mode 100644
index 000000000000..9a4a7f0d432e
--- /dev/null
+++ b/pkgs/by-name/qe/qemu/fix-qemu-ga.patch
@@ -0,0 +1,45 @@
+diff --git a/qga/commands-posix.c b/qga/commands-posix.c
+index c2bd0b4316..47cee1c351 100644
+--- a/qga/commands-posix.c
++++ b/qga/commands-posix.c
+@@ -246,7 +246,7 @@ void qmp_guest_shutdown(const char *mode, Error **errp)
+         return;
+     }
+ 
+-    const char *argv[] = {"/sbin/shutdown",
++    const char *argv[] = {"/run/current-system/sw/bin/shutdown",
+ #ifdef CONFIG_SOLARIS
+                           shutdown_flag, "-g0", "-y",
+ #elif defined(CONFIG_BSD)
+@@ -257,6 +257,10 @@ void qmp_guest_shutdown(const char *mode, Error **errp)
+                           "hypervisor initiated shutdown", (char *) NULL};
+ 
+     ga_run_command(argv, NULL, "shutdown", &local_err);
++    if (local_err) {
++        argv[0] = "/sbin/shutdown";
++        ga_run_command(argv, NULL, "shutdown", &local_err);
++    }
+     if (local_err) {
+         error_propagate(errp, local_err);
+         return;
+@@ -270,7 +274,7 @@ void qmp_guest_set_time(bool has_time, int64_t time_ns, Error **errp)
+     int ret;
+     Error *local_err = NULL;
+     struct timeval tv;
+-    const char *argv[] = {"/sbin/hwclock", has_time ? "-w" : "-s", NULL};
++    const char *argv[] = {"/run/current-system/sw/bin/hwclock", has_time ? "-w" : "-s", NULL};
+ 
+     /* If user has passed a time, validate and set it. */
+     if (has_time) {
+@@ -303,6 +307,11 @@ void qmp_guest_set_time(bool has_time, int64_t time_ns, Error **errp)
+      * hardware clock (RTC). */
+     ga_run_command(argv, NULL, "set hardware clock to system time",
+                    &local_err);
++    if (local_err) {
++        argv[0] = "/sbin/hwclock";
++        ga_run_command(argv, NULL, "set hardware clock to system time",
++                       &local_err);
++    }
+     if (local_err) {
+         error_propagate(errp, local_err);
+         return;
diff --git a/pkgs/by-name/qe/qemu/force-uid0-on-9p.patch b/pkgs/by-name/qe/qemu/force-uid0-on-9p.patch
new file mode 100644
index 000000000000..9ece10973758
--- /dev/null
+++ b/pkgs/by-name/qe/qemu/force-uid0-on-9p.patch
@@ -0,0 +1,81 @@
+diff --git a/hw/9pfs/9p-local.c b/hw/9pfs/9p-local.c
+index 45e9a1f9b0..494ee00c66 100644
+--- a/hw/9pfs/9p-local.c
++++ b/hw/9pfs/9p-local.c
+@@ -84,6 +84,23 @@ static void unlinkat_preserve_errno(int dirfd, const char *path, int flags)
+ 
+ #define VIRTFS_META_DIR ".virtfs_metadata"
+ 
++static int is_in_store_path(const char *path)
++{
++    static char *store_path = NULL;
++    static ssize_t store_path_len = -1;
++
++    if (store_path_len == -1) {
++        if ((store_path = getenv("NIX_STORE")) != NULL)
++            store_path_len = strlen(store_path);
++        else
++            store_path_len = 0;
++    }
++
++    if (store_path_len > 0)
++        return strncmp(path, store_path, store_path_len) == 0;
++    return 0;
++}
++
+ static FILE *local_fopenat(int dirfd, const char *name, const char *mode)
+ {
+     int fd, o_mode = 0;
+@@ -161,6 +178,8 @@ static int local_lstat(FsContext *fs_ctx, V9fsPath *fs_path, struct stat *stbuf)
+     if (err) {
+         goto err_out;
+     }
++    stbuf->st_uid = 0;
++    stbuf->st_gid = 0;
+     if (fs_ctx->export_flags & V9FS_SM_MAPPED) {
+         /* Actual credentials are part of extended attrs */
+         uid_t tmp_uid;
+@@ -280,6 +299,9 @@ static int fchmodat_nofollow(int dirfd, const char *name, mode_t mode)
+ {
+     int fd, ret;
+ 
++    if (is_in_store_path(name))
++        return 0;
++
+     /* FIXME: this should be handled with fchmodat(AT_SYMLINK_NOFOLLOW).
+      * Unfortunately, the linux kernel doesn't implement it yet. As an
+      * alternative, let's open the file and use fchmod() instead. This
+@@ -661,6 +683,8 @@ static int local_fstat(FsContext *fs_ctx, int fid_type,
+     if (err) {
+         return err;
+     }
++    stbuf->st_uid = 0;
++    stbuf->st_gid = 0;
+     if (fs_ctx->export_flags & V9FS_SM_MAPPED) {
+         /* Actual credentials are part of extended attrs */
+         uid_t tmp_uid;
+@@ -795,8 +819,11 @@ static int local_symlink(FsContext *fs_ctx, const char *oldpath,
+         if (err) {
+             goto out;
+         }
+-        err = fchownat(dirfd, name, credp->fc_uid, credp->fc_gid,
+-                       AT_SYMLINK_NOFOLLOW);
++        if (is_in_store_path(name))
++            err = 0;
++        else
++            err = fchownat(dirfd, name, credp->fc_uid, credp->fc_gid,
++                           AT_SYMLINK_NOFOLLOW);
+         if (err == -1) {
+             /*
+              * If we fail to change ownership and if we are
+@@ -911,7 +938,9 @@ static int local_chown(FsContext *fs_ctx, V9fsPath *fs_path, FsCred *credp)
+         goto out;
+     }
+ 
+-    if ((credp->fc_uid == -1 && credp->fc_gid == -1) ||
++    if (is_in_store_path(name)) {
++        ret = 0;
++    } else if ((credp->fc_uid == -1 && credp->fc_gid == -1) ||
+         (fs_ctx->export_flags & V9FS_SM_PASSTHROUGH) ||
+         (fs_ctx->export_flags & V9FS_SM_NONE)) {
+         ret = fchownat(dirfd, name, credp->fc_uid, credp->fc_gid,
diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
new file mode 100644
index 000000000000..1b544c0dbb9a
--- /dev/null
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -0,0 +1,455 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  python3Packages,
+  zlib,
+  pkg-config,
+  glib,
+  buildPackages,
+  pixman,
+  vde2,
+  alsa-lib,
+  flex,
+  bison,
+  lzo,
+  snappy,
+  libaio,
+  libtasn1,
+  gnutls,
+  curl,
+  dtc,
+  ninja,
+  meson,
+  perl,
+  makeWrapper,
+  removeReferencesTo,
+  attr,
+  libcap,
+  libcap_ng,
+  socat,
+  libslirp,
+  libcbor,
+  darwin,
+  guestAgentSupport ?
+    (with stdenv.hostPlatform; isLinux || isNetBSD || isOpenBSD || isSunOS || isWindows) && !minimal,
+  numaSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAarch32 && !minimal,
+  numactl,
+  seccompSupport ? stdenv.hostPlatform.isLinux && !minimal,
+  libseccomp,
+  alsaSupport ? lib.hasSuffix "linux" stdenv.hostPlatform.system && !nixosTestRunner && !minimal,
+  pulseSupport ? !stdenv.hostPlatform.isDarwin && !nixosTestRunner && !minimal,
+  libpulseaudio,
+  pipewireSupport ? !stdenv.hostPlatform.isDarwin && !nixosTestRunner && !minimal,
+  pipewire,
+  sdlSupport ? !stdenv.hostPlatform.isDarwin && !nixosTestRunner && !minimal,
+  SDL2,
+  SDL2_image,
+  jackSupport ? !stdenv.hostPlatform.isDarwin && !nixosTestRunner && !minimal,
+  libjack2,
+  gtkSupport ? !stdenv.hostPlatform.isDarwin && !xenSupport && !nixosTestRunner && !minimal,
+  gtk3,
+  gettext,
+  vte,
+  wrapGAppsHook3,
+  vncSupport ? !nixosTestRunner && !minimal,
+  libjpeg,
+  libpng,
+  smartcardSupport ? !nixosTestRunner && !minimal,
+  libcacard,
+  spiceSupport ? true && !nixosTestRunner && !minimal,
+  spice,
+  spice-protocol,
+  ncursesSupport ? !nixosTestRunner && !minimal,
+  ncurses,
+  usbredirSupport ? spiceSupport,
+  usbredir,
+  xenSupport ? false,
+  xen,
+  cephSupport ? false,
+  ceph,
+  glusterfsSupport ? false,
+  glusterfs,
+  libuuid,
+  openGLSupport ? sdlSupport,
+  libgbm,
+  libepoxy,
+  libdrm,
+  rutabagaSupport ?
+    openGLSupport && !minimal && lib.meta.availableOn stdenv.hostPlatform rutabaga_gfx,
+  rutabaga_gfx,
+  virglSupport ? openGLSupport,
+  virglrenderer,
+  libiscsiSupport ? !minimal,
+  libiscsi,
+  smbdSupport ? false,
+  samba,
+  tpmSupport ? !minimal,
+  uringSupport ? stdenv.hostPlatform.isLinux && !userOnly,
+  liburing,
+  fuseSupport ? stdenv.hostPlatform.isLinux && !minimal,
+  fuse3,
+  canokeySupport ? false,
+  canokey-qemu,
+  capstoneSupport ? !minimal,
+  capstone,
+  valgrindSupport ? false,
+  valgrind-light,
+  pluginsSupport ? !stdenv.hostPlatform.isStatic,
+  enableDocs ? !minimal || toolsOnly,
+  enableTools ? !minimal || toolsOnly,
+  enableBlobs ? !minimal || toolsOnly,
+  hostCpuOnly ? false,
+  hostCpuTargets ? (
+    if toolsOnly then
+      [ ]
+    else if xenSupport then
+      [ "i386-softmmu" ]
+    else if hostCpuOnly then
+      (
+        lib.optional stdenv.hostPlatform.isx86_64 "i386-softmmu"
+        ++ [ "${stdenv.hostPlatform.qemuArch}-softmmu" ]
+      )
+    else
+      null
+  ),
+  nixosTestRunner ? false,
+  toolsOnly ? false,
+  userOnly ? false,
+  minimal ? toolsOnly || userOnly,
+  gitUpdater,
+  qemu-utils, # for tests attribute
+}:
+
+assert lib.assertMsg (
+  xenSupport -> hostCpuTargets == [ "i386-softmmu" ]
+) "Xen should not use any other QEMU architecture other than i386.";
+
+let
+  hexagonSupport = hostCpuTargets == null || lib.elem "hexagon" hostCpuTargets;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname =
+    "qemu"
+    + lib.optionalString xenSupport "-xen"
+    + lib.optionalString hostCpuOnly "-host-cpu-only"
+    + lib.optionalString nixosTestRunner "-for-vm-tests"
+    + lib.optionalString toolsOnly "-utils"
+    + lib.optionalString userOnly "-user";
+  version = "10.2.1";
+
+  src = fetchurl {
+    url = "https://download.qemu.org/qemu-${finalAttrs.version}.tar.xz";
+    hash = "sha256-o3F0d9jiyE1jC//7wg9s0yk+tFqh5trG0MwnaJmRyeE=";
+  };
+
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+  ]
+  ++ lib.optionals hexagonSupport [ pkg-config ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    removeReferencesTo
+    pkg-config
+    flex
+    bison
+    meson
+    ninja
+    perl
+
+    # For python changes other than simple package additions, ping @dramforever for review.
+    # Don't change `python3Packages` to `python3.pkgs.*`, breaks cross-compilation.
+    python3Packages.distlib
+    # Hooks from the python package are needed to add `$pythonPath` so
+    # `python/scripts/mkvenv.py` can detect `meson` otherwise the vendored meson without patches will be used.
+    python3Packages.python
+  ]
+  ++ lib.optionals gtkSupport [ wrapGAppsHook3 ]
+  ++ lib.optionals enableDocs [
+    python3Packages.sphinx
+    python3Packages.sphinx-rtd-theme
+  ]
+  ++ lib.optionals hexagonSupport [ glib ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.sigtool
+  ]
+  ++ lib.optionals (!userOnly) [ dtc ];
+
+  # gnutls is required for crypto support (luks) in qemu-img
+  buildInputs = [
+    glib
+    gnutls
+    zlib
+  ]
+  ++ lib.optionals (!minimal) [
+    dtc
+    pixman
+    vde2
+    lzo
+    snappy
+    libtasn1
+    libslirp
+    libcbor
+  ]
+  ++ lib.optionals (!userOnly) [ curl ]
+  ++ lib.optionals ncursesSupport [ ncurses ]
+  ++ lib.optionals seccompSupport [ libseccomp ]
+  ++ lib.optionals numaSupport [ numactl ]
+  ++ lib.optionals alsaSupport [ alsa-lib ]
+  ++ lib.optionals pulseSupport [ libpulseaudio ]
+  ++ lib.optionals pipewireSupport [ pipewire ]
+  ++ lib.optionals sdlSupport [
+    SDL2
+    SDL2_image
+  ]
+  ++ lib.optionals jackSupport [ libjack2 ]
+  ++ lib.optionals gtkSupport [
+    gtk3
+    gettext
+    vte
+  ]
+  ++ lib.optionals vncSupport [
+    libjpeg
+    libpng
+  ]
+  ++ lib.optionals smartcardSupport [ libcacard ]
+  ++ lib.optionals spiceSupport [
+    spice-protocol
+    spice
+  ]
+  ++ lib.optionals usbredirSupport [ usbredir ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && !userOnly) [
+    libcap_ng
+    libcap
+    attr
+    libaio
+  ]
+  ++ lib.optionals xenSupport [ xen ]
+  ++ lib.optionals cephSupport [ ceph ]
+  ++ lib.optionals glusterfsSupport [
+    glusterfs
+    libuuid
+  ]
+  ++ lib.optionals openGLSupport [
+    libgbm
+    libepoxy
+    libdrm
+  ]
+  ++ lib.optionals rutabagaSupport [ rutabaga_gfx ]
+  ++ lib.optionals virglSupport [ virglrenderer ]
+  ++ lib.optionals libiscsiSupport [ libiscsi ]
+  ++ lib.optionals smbdSupport [ samba ]
+  ++ lib.optionals uringSupport [ liburing ]
+  ++ lib.optionals fuseSupport [ fuse3 ]
+  ++ lib.optionals canokeySupport [ canokey-qemu ]
+  ++ lib.optionals capstoneSupport [ capstone ]
+  ++ lib.optionals valgrindSupport [ valgrind-light ];
+
+  dontUseMesonConfigure = true; # meson's configurePhase isn't compatible with qemu build
+  dontAddStaticConfigureFlags = true;
+
+  outputs = [ "out" ] ++ lib.optional enableDocs "doc" ++ lib.optional guestAgentSupport "ga";
+  separateDebugInfo = true;
+
+  patches = [
+    ./fix-qemu-ga.patch
+
+    # On macOS, QEMU uses `Rez(1)` and `SetFile(1)` to attach its icon
+    # to the binary. Unfortunately, those commands are proprietary,
+    # deprecated since Xcode 6, and operate on resource forks, which
+    # these days are stored in extended attributes, which aren’t
+    # supported in the Nix store. So we patch out the calls.
+    ./skip-macos-icon.patch
+
+    # Workaround for upstream issue with nested virtualisation: https://gitlab.com/qemu-project/qemu/-/issues/1008
+    (fetchpatch {
+      url = "https://gitlab.com/qemu-project/qemu/-/commit/3e4546d5bd38a1e98d4bd2de48631abf0398a3a2.diff";
+      sha256 = "sha256-oC+bRjEHixv1QEFO9XAm4HHOwoiT+NkhknKGPydnZ5E=";
+      revert = true;
+    })
+  ]
+  ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch;
+
+  postPatch = ''
+    # Otherwise tries to ensure /var/run exists.
+    sed -i "/install_emptydir(get_option('localstatedir') \/ 'run')/d" \
+        qga/meson.build
+  '';
+
+  preConfigure = ''
+    unset CPP # intereferes with dependency calculation
+    # this script isn't marked as executable b/c it's indirectly used by meson. Needed to patch its shebang
+    chmod +x ./scripts/shaderinclude.py
+    patchShebangs .
+    # avoid conflicts with libc++ include for <version>
+    mv VERSION QEMU_VERSION
+    substituteInPlace configure \
+      --replace-fail '$source_path/VERSION' '$source_path/QEMU_VERSION'
+    substituteInPlace meson.build \
+      --replace-fail "'VERSION'" "'QEMU_VERSION'"
+    substituteInPlace docs/conf.py \
+      --replace-fail "'../VERSION'" "'../QEMU_VERSION'"
+    substituteInPlace python/qemu/machine/machine.py \
+      --replace-fail /var/tmp "$TMPDIR"
+  '';
+
+  configureFlags = [
+    "--disable-strip" # We'll strip ourselves after separating debug info.
+    "--enable-gnutls" # auto detection only works when building with --enable-system
+    (lib.enableFeature enableDocs "docs")
+    (lib.enableFeature enableTools "tools")
+    "--localstatedir=/var"
+    "--sysconfdir=/etc"
+    "--cross-prefix=${stdenv.cc.targetPrefix}"
+    (lib.enableFeature guestAgentSupport "guest-agent")
+  ]
+  ++ lib.optional numaSupport "--enable-numa"
+  ++ lib.optional seccompSupport "--enable-seccomp"
+  ++ lib.optional smartcardSupport "--enable-smartcard"
+  ++ lib.optional spiceSupport "--enable-spice"
+  ++ lib.optional usbredirSupport "--enable-usb-redir"
+  ++ lib.optional (hostCpuTargets != null) "--target-list=${lib.concatStringsSep "," hostCpuTargets}"
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--enable-cocoa"
+    "--enable-hvf"
+  ]
+  ++ lib.optional (stdenv.hostPlatform.isLinux && !userOnly) "--enable-linux-aio"
+  ++ lib.optional gtkSupport "--enable-gtk"
+  ++ lib.optional xenSupport "--enable-xen"
+  ++ lib.optional cephSupport "--enable-rbd"
+  ++ lib.optional glusterfsSupport "--enable-glusterfs"
+  ++ lib.optional openGLSupport "--enable-opengl"
+  ++ lib.optional virglSupport "--enable-virglrenderer"
+  ++ lib.optional tpmSupport "--enable-tpm"
+  ++ lib.optional libiscsiSupport "--enable-libiscsi"
+  ++ lib.optional smbdSupport "--smbd=${samba}/bin/smbd"
+  ++ lib.optional uringSupport "--enable-linux-io-uring"
+  ++ lib.optional fuseSupport "--enable-fuse"
+  ++ lib.optional canokeySupport "--enable-canokey"
+  ++ lib.optional capstoneSupport "--enable-capstone"
+  ++ lib.optional (!pluginsSupport) "--disable-plugins"
+  ++ lib.optional (!enableBlobs) "--disable-install-blobs"
+  ++ lib.optional userOnly "--disable-system"
+  ++ lib.optional stdenv.hostPlatform.isStatic "--static";
+
+  dontWrapGApps = true;
+
+  # QEMU attaches entitlements with codesign and strip removes those,
+  # voiding the entitlements and making it non-operational.
+  # The alternative is to re-sign with entitlements after stripping:
+  # * https://github.com/qemu/qemu/blob/v6.1.0/scripts/entitlement.sh#L25
+  dontStrip = stdenv.hostPlatform.isDarwin;
+
+  postFixup = ''
+    # the .desktop is both invalid and pointless
+    rm -f $out/share/applications/qemu.desktop
+  ''
+  + lib.optionalString guestAgentSupport ''
+    # move qemu-ga (guest agent) to separate output
+    mkdir -p $ga/bin
+    mv $out/bin/qemu-ga $ga/bin/
+    ln -s $ga/bin/qemu-ga $out/bin
+    remove-references-to -t $out $ga/bin/qemu-ga
+  ''
+  + lib.optionalString gtkSupport ''
+    # wrap GTK Binaries
+    for f in $out/bin/qemu-system-*; do
+      wrapGApp $f
+    done
+  ''
+  + lib.optionalString stdenv.hostPlatform.isStatic ''
+    # HACK: Otherwise the result will have the entire buildInputs closure
+    # injected by the pkgsStatic stdenv
+    # <https://github.com/NixOS/nixpkgs/issues/83667>
+    rm -f $out/nix-support/propagated-build-inputs
+  '';
+  preBuild = "cd build";
+
+  # tests can still timeout on slower systems
+  doCheck = false;
+  nativeCheckInputs = [ socat ];
+  preCheck = ''
+    # time limits are a little meagre for a build machine that's
+    # potentially under load.
+    substituteInPlace ../tests/unit/meson.build \
+      --replace 'timeout: slow_tests' 'timeout: 50 * slow_tests'
+    substituteInPlace ../tests/qtest/meson.build \
+      --replace 'timeout: slow_qtests' 'timeout: 50 * slow_qtests'
+    substituteInPlace ../tests/fp/meson.build \
+      --replace 'timeout: 90)' 'timeout: 300)'
+
+    # point tests towards correct binaries
+    substituteInPlace ../tests/unit/test-qga.c \
+      --replace '/bin/bash' "$(type -P bash)" \
+      --replace '/bin/echo' "$(type -P echo)"
+    substituteInPlace ../tests/unit/test-io-channel-command.c \
+      --replace '/bin/socat' "$(type -P socat)"
+
+    # combined with a long package name, some temp socket paths
+    # can end up exceeding max socket name len
+    substituteInPlace ../tests/qtest/bios-tables-test.c \
+      --replace 'qemu-test_acpi_%s_tcg_%s' '%s_%s'
+
+    # get-fsinfo attempts to access block devices, disallowed by sandbox
+    sed -i -e '/\/qga\/get-fsinfo/d' -e '/\/qga\/blacklist/d' \
+      ../tests/unit/test-qga.c
+
+    # xattrs are not allowed in the sandbox
+    substituteInPlace ../tests/qtest/virtio-9p-test.c \
+      --replace-fail mapped-xattr mapped-file
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # skip test that stalls on darwin, perhaps due to subtle differences
+    # in fifo behaviour
+    substituteInPlace ../tests/unit/meson.build \
+      --replace "'test-io-channel-command'" "#'test-io-channel-command'"
+  '';
+
+  # Add a ‘qemu-kvm’ wrapper for compatibility/convenience.
+  postInstall = lib.optionalString (!minimal && !xenSupport) ''
+    ln -s $out/bin/qemu-system-${stdenv.hostPlatform.qemuArch} $out/bin/qemu-kvm
+  '';
+
+  passthru = {
+    qemu-system-i386 = "bin/qemu-system-i386";
+    tests = lib.optionalAttrs (!toolsOnly) {
+      qemu-tests = finalAttrs.finalPackage.overrideAttrs (_: {
+        doCheck = true;
+      });
+      qemu-utils-builds = qemu-utils;
+    };
+    updateScript = gitUpdater {
+      # No nicer place to find latest release.
+      url = "https://gitlab.com/qemu-project/qemu.git";
+      rev-prefix = "v";
+      ignoredVersions = "(alpha|beta|rc).*";
+    };
+  };
+
+  # Builds in ~3h with 2 cores, and ~20m with a big-parallel builder.
+  requiredSystemFeatures = [ "big-parallel" ];
+
+  meta =
+
+    {
+      homepage = "https://www.qemu.org/";
+      description = "Generic and open source machine emulator and virtualizer";
+      license = lib.licenses.gpl2Plus;
+      maintainers = with lib.maintainers; [ qyliss ];
+      teams = lib.optionals xenSupport xen.meta.teams;
+      platforms = lib.platforms.unix;
+    }
+    # toolsOnly: Does not have qemu-kvm and there's no main support tool
+    # userOnly: There's one qemu-<arch> for every architecture
+    // lib.optionalAttrs (!toolsOnly && !userOnly) {
+      mainProgram = "qemu-kvm";
+    }
+    # userOnly: https://qemu.readthedocs.io/en/v9.0.2/user/main.html
+    // lib.optionalAttrs userOnly {
+      platforms = with lib.platforms; (linux ++ freebsd ++ openbsd ++ netbsd);
+      description = "QEMU User space emulator - launch executables compiled for one CPU on another CPU";
+    };
+})
diff --git a/pkgs/by-name/qe/qemu/skip-macos-icon.patch b/pkgs/by-name/qe/qemu/skip-macos-icon.patch
new file mode 100644
index 000000000000..4f6f3a9a9e4a
--- /dev/null
+++ b/pkgs/by-name/qe/qemu/skip-macos-icon.patch
@@ -0,0 +1,14 @@
+diff --git a/scripts/entitlement.sh b/scripts/entitlement.sh
+index 0f412949ec..23f56d083a 100755
+--- a/scripts/entitlement.sh
++++ b/scripts/entitlement.sh
+@@ -25,9 +25,5 @@
+   codesign --entitlements "$ENTITLEMENT" --force -s - "$SRC"
+ fi
+ 
+-# Add the QEMU icon to the binary on Mac OS
+-Rez -append "$ICON" -o "$SRC"
+-SetFile -a C "$SRC"
+-
+ mv -f "$SRC" "$DST"
+ trap '' exit
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b328b7bbf56..b6c58ad80689 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10317,10 +10317,6 @@ with pkgs;
 
   eiskaltdcpp = libsForQt5.callPackage ../applications/networking/p2p/eiskaltdcpp { };
 
-  qemu = callPackage ../applications/virtualization/qemu {
-    inherit (darwin) sigtool;
-  };
-
   qemu-python-utils = python3Packages.toPythonApplication (
     python3Packages.qemu.override {
       fuseSupport = true;
@@ -10339,7 +10335,7 @@ with pkgs;
 
   canokey-qemu = callPackage ../applications/virtualization/qemu/canokey-qemu.nix { };
 
-  wrapQemuBinfmtP = callPackage ../applications/virtualization/qemu/binfmt-p-wrapper.nix { };
+  wrapQemuBinfmtP = callPackage ../by-name/qe/qemu/binfmt-p-wrapper.nix { };
 
   qmediathekview = libsForQt5.callPackage ../applications/video/qmediathekview { };
 
