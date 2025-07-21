From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu-applesilicon: init at 0-unstable-2025-09-12
Date: Mon, 21 Jul 2025 17:34:40 +0000
Message-ID: <427208.patch.9aabaed1073f@nixpkgs.nixlore.dev>
In-Reply-To: <427208@nixpkgs.nixlore.dev>
References: <427208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427208/commits/9aabaed1073f78e3325c16b040f0b85fd4046f31
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qe/qemu-applesilicon/fix-qemu-ga.patch    |  45 ++
 .../qemu-applesilicon/force-uid0-on-9p.patch  |  81 +++
 pkgs/by-name/qe/qemu-applesilicon/package.nix | 491 ++++++++++++++++++
 .../qemu-applesilicon/skip-macos-icon.patch   |  14 +
 4 files changed, 631 insertions(+)
 create mode 100644 pkgs/by-name/qe/qemu-applesilicon/fix-qemu-ga.patch
 create mode 100644 pkgs/by-name/qe/qemu-applesilicon/force-uid0-on-9p.patch
 create mode 100644 pkgs/by-name/qe/qemu-applesilicon/package.nix
 create mode 100644 pkgs/by-name/qe/qemu-applesilicon/skip-macos-icon.patch

diff --git a/pkgs/by-name/qe/qemu-applesilicon/fix-qemu-ga.patch b/pkgs/by-name/qe/qemu-applesilicon/fix-qemu-ga.patch
new file mode 100644
index 000000000000..9a4a7f0d432e
--- /dev/null
+++ b/pkgs/by-name/qe/qemu-applesilicon/fix-qemu-ga.patch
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
diff --git a/pkgs/by-name/qe/qemu-applesilicon/force-uid0-on-9p.patch b/pkgs/by-name/qe/qemu-applesilicon/force-uid0-on-9p.patch
new file mode 100644
index 000000000000..33c4ffff6fe5
--- /dev/null
+++ b/pkgs/by-name/qe/qemu-applesilicon/force-uid0-on-9p.patch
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
++    int store_path_len = -1;
++
++    if (store_path_len == -1) {
++        if ((store_path = getenv("NIX_STORE")) != NULL)
++            store_path_len = strlen(store_path);
++        else
++            store_path_len = 0;
++    }
++
++    if (store_path_len > 0)
++        return strncmp(path, store_path, strlen(store_path)) == 0;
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
diff --git a/pkgs/by-name/qe/qemu-applesilicon/package.nix b/pkgs/by-name/qe/qemu-applesilicon/package.nix
new file mode 100644
index 000000000000..edf8a332240a
--- /dev/null
+++ b/pkgs/by-name/qe/qemu-applesilicon/package.nix
@@ -0,0 +1,491 @@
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
+  apple-sdk_13,
+  darwinMinVersionHook,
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
+  canokeySupport ? !minimal,
+  canokey-qemu,
+  capstone,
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
+  lzfse,
+  nettle,
+  libssh,
+  fetchFromGitHub,
+  darwin,
+}:
+
+assert lib.assertMsg (
+  xenSupport -> hostCpuTargets == [ "i386-softmmu" ]
+) "Xen should not use any other QEMU architecture other than i386.";
+
+let
+  hexagonSupport = hostCpuTargets == null || lib.elem "hexagon" hostCpuTargets;
+
+  # needed in buildInputs and depsBuildBuild
+  # check log for warnings eg: `warning: 'hv_vm_config_get_max_ipa_size' is only available on macOS 13.0`
+  # to indicate if min version needs to get bumped.
+  darwinSDK = [
+    apple-sdk_13
+    (darwinMinVersionHook "13")
+  ];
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
+  version = "0-unstable-2025-09-12";
+
+  src = fetchFromGitHub {
+    owner = "ChefKissInc";
+    repo = "QEMUAppleSilicon";
+    rev = "cb75d54aad7bc056d39339b36fde2859bb38e556";
+    hash = "sha256-+YXMIC8J68rXRaWTrJAl7TDKAihHkhxaCnOlJzHSEcA=";
+    leaveDotGit = true;
+    nativeBuildInputs = [
+      meson
+    ];
+    postFetch = ''
+      cd $out
+      git reset
+
+      # Only fetch required submodules
+      git submodule update --init
+
+      for prj in subprojects/*.wrap; do
+        meson subprojects download "$(basename "$prj" .wrap)"
+        rm -rf subprojects/$(basename "$prj" .wrap)/.git
+      done
+
+      find . -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
+
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+  ]
+  ++ lib.optionals stdenv.buildPlatform.isDarwin darwinSDK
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
+    # Don't change this to python3 and python3.pkgs.*, breaks cross-compilation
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
+    # Required by qemu-applesilicon
+    capstone
+    ncurses
+    lzfse
+    nettle
+    libssh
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
+  ++ lib.optionals stdenv.hostPlatform.isDarwin darwinSDK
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
+  ++ lib.optionals canokeySupport [ canokey-qemu ];
+
+  dontUseMesonConfigure = true; # meson's configurePhase isn't compatible with qemu build
+  dontAddStaticConfigureFlags = true;
+
+  outputs = [ "out" ] ++ lib.optional enableDocs "doc" ++ lib.optional guestAgentSupport "ga";
+  # On aarch64-linux we would shoot over the Hydra's 2G output limit.
+  separateDebugInfo = !(stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux);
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
+    cp VERSION QEMU_VERSION
+    substituteInPlace configure \
+      --replace '$source_path/VERSION' '$source_path/QEMU_VERSION'
+    substituteInPlace meson.build \
+      --replace "'VERSION'" "'QEMU_VERSION'"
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
+    # Required by qemu-applesilicon
+    "--enable-lzfse"
+    "--enable-slirp"
+    "--enable-capstone"
+    "--enable-curses"
+    "--enable-libssh"
+    "--enable-virtfs"
+    "--enable-zstd"
+    "--enable-nettle"
+    "--enable-gnutls"
+    "--enable-sdl"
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
+  ++ lib.optional canokeySupport "--enable-canokey"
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
+  meta = {
+    homepage = "https://github.com/ChefKissInc/QEMUAppleSilicon";
+    description = "Apple Silicon devices emulated on QEMU, currently only iPhone 11";
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl21Only
+    ];
+    maintainers = with lib.maintainers; [ onny ];
+    platforms = lib.platforms.unix;
+  }
+  # toolsOnly: Does not have qemu-kvm and there's no main support tool
+  # userOnly: There's one qemu-<arch> for every architecture
+  // lib.optionalAttrs (!toolsOnly && !userOnly) {
+    mainProgram = "qemu-kvm";
+  }
+  # userOnly: https://qemu.readthedocs.io/en/v9.0.2/user/main.html
+  // lib.optionalAttrs userOnly {
+    platforms = with lib.platforms; (linux ++ freebsd ++ openbsd ++ netbsd);
+    description = "Apple Silicon devices emulated on QEMU - user space, currently only iPhone 11";
+  };
+})
diff --git a/pkgs/by-name/qe/qemu-applesilicon/skip-macos-icon.patch b/pkgs/by-name/qe/qemu-applesilicon/skip-macos-icon.patch
new file mode 100644
index 000000000000..4f6f3a9a9e4a
--- /dev/null
+++ b/pkgs/by-name/qe/qemu-applesilicon/skip-macos-icon.patch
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
