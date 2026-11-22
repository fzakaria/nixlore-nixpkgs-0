From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lvm2: migrate to by-name and remove common.nix
Date: Sun, 22 Nov 2026 21:45:57 +0000
Message-ID: <591869.patch.0111599cfec3@nixpkgs.nixlore.dev>
In-Reply-To: <591869@nixpkgs.nixlore.dev>
References: <591869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591869/commits/0111599cfec35d089d2afefc820492747077d201
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lv/lvm2/fix-blkdeactivate.patch  |  49 ++++
 pkgs/by-name/lv/lvm2/fix-stdio-usage.patch    |  68 +++++
 pkgs/by-name/lv/lvm2/package.nix              | 251 +++++++++++++++++
 pkgs/os-specific/linux/lvm2/2_03.nix          |   4 -
 pkgs/os-specific/linux/lvm2/common.nix        | 253 ------------------
 .../linux/lvm2/fix-blkdeactivate.patch        |  49 ----
 .../linux/lvm2/fix-stdio-usage.patch          |  68 -----
 pkgs/top-level/all-packages.nix               |   2 -
 8 files changed, 368 insertions(+), 376 deletions(-)
 create mode 100644 pkgs/by-name/lv/lvm2/fix-blkdeactivate.patch
 create mode 100644 pkgs/by-name/lv/lvm2/fix-stdio-usage.patch
 create mode 100644 pkgs/by-name/lv/lvm2/package.nix
 delete mode 100644 pkgs/os-specific/linux/lvm2/2_03.nix
 delete mode 100644 pkgs/os-specific/linux/lvm2/common.nix
 delete mode 100644 pkgs/os-specific/linux/lvm2/fix-blkdeactivate.patch
 delete mode 100644 pkgs/os-specific/linux/lvm2/fix-stdio-usage.patch

diff --git a/pkgs/by-name/lv/lvm2/fix-blkdeactivate.patch b/pkgs/by-name/lv/lvm2/fix-blkdeactivate.patch
new file mode 100644
index 000000000000..3dd68b79000a
--- /dev/null
+++ b/pkgs/by-name/lv/lvm2/fix-blkdeactivate.patch
@@ -0,0 +1,49 @@
+--- a/scripts/blkdeactivate.sh.in
++++ b/scripts/blkdeactivate.sh.in
+@@ -34,11 +34,11 @@ TOOL=blkdeactivate
+ DEV_DIR="/dev"
+ SYS_BLK_DIR="/sys/block"
+ 
+-MDADM="/sbin/mdadm"
+-MOUNTPOINT="/usr/bin/mountpoint"
+-MPATHD="/sbin/multipathd"
+-UMOUNT="/bin/umount"
+-VDO="/bin/vdo"
++MDADM="@mdadm@/bin/mdadm"
++MOUNTPOINT="@util_linux@/bin/mountpoint"
++MPATHD="@multipath_tools@/bin/multipathd"
++UMOUNT="@util_linux@/bin/umount"
++VDO="@vdo@/bin/vdo"
+ 
+ sbindir="@SBINDIR@"
+ DMSETUP="$sbindir/dmsetup"
+@@ -48,7 +48,7 @@ if "$UMOUNT" --help | grep -- "--all-targets" >"$DEV_DIR/null"; then
+ 	UMOUNT_OPTS="--all-targets "
+ else
+ 	UMOUNT_OPTS=""
+-	FINDMNT="/bin/findmnt -r --noheadings -u -o TARGET"
++	FINDMNT="@util_linux@/bin/findmnt -r --noheadings -u -o TARGET"
+ 	FINDMNT_READ="read -r mnt"
+ fi
+ DMSETUP_OPTS=""
+@@ -57,10 +57,10 @@ MDADM_OPTS=""
+ MPATHD_OPTS=""
+ VDO_OPTS=""
+ 
+-LSBLK="/bin/lsblk -r --noheadings -o TYPE,KNAME,NAME,MOUNTPOINT"
++LSBLK="@util_linux@/bin/lsblk -r --noheadings -o TYPE,KNAME,NAME,MOUNTPOINT"
+ LSBLK_VARS="local devtype local kname local name local mnt"
+ LSBLK_READ="read -r devtype kname name mnt"
+-SORT_MNT="/bin/sort -r -u -k 4"
++SORT_MNT="@coreutils@/bin/sort -r -u -k 4"
+ 
+ # Do not show tool errors by default (only done/skipping summary
+ # message provided by this script) and no verbose mode by default.
+@@ -102,6 +102,7 @@ declare -A SKIP_VG_LIST=()
+ # (list is an associative array!)
+ #
+ declare -A SKIP_UMOUNT_LIST=(["/"]=1 \
++                             ["/nix"]=1 ["/nix/store"]=1 \
+                              ["/lib"]=1 ["/lib64"]=1 \
+                              ["/bin"]=1 ["/sbin"]=1 \
+                              ["/var"]=1 ["/var/log"]=1 \
diff --git a/pkgs/by-name/lv/lvm2/fix-stdio-usage.patch b/pkgs/by-name/lv/lvm2/fix-stdio-usage.patch
new file mode 100644
index 000000000000..7b9989bc2590
--- /dev/null
+++ b/pkgs/by-name/lv/lvm2/fix-stdio-usage.patch
@@ -0,0 +1,68 @@
+diff --git a/lib/commands/toolcontext.c b/lib/commands/toolcontext.c
+index 56dc1f856..011ec2700 100644
+--- a/lib/commands/toolcontext.c
++++ b/lib/commands/toolcontext.c
+@@ -1660,6 +1660,7 @@ struct cmd_context *create_toolcontext(unsigned is_clvmd,
+ 	/* FIXME Make this configurable? */
+ 	reset_lvm_errno(1);
+ 
++#ifdef __GLIBC__
+ 	/* Set in/out stream buffering before glibc */
+ 	if (set_buffering
+ 	    && !cmd->running_on_valgrind /* Skipping within valgrind execution. */
+@@ -1704,7 +1705,7 @@ struct cmd_context *create_toolcontext(unsigned is_clvmd,
+ 	} else if (!set_buffering)
+ 		/* Without buffering, must not use stdin/stdout */
+ 		init_silent(1);
+-
++#endif
+ 	/*
+ 	 * Environment variable LVM_SYSTEM_DIR overrides this below.
+ 	 */
+@@ -2038,6 +2039,7 @@ void destroy_toolcontext(struct cmd_context *cmd)
+ 	if (cmd->cft_def_hash)
+ 		dm_hash_destroy(cmd->cft_def_hash);
+ 
++#ifdef __GLIBC__
+ 	if (!cmd->running_on_valgrind && cmd->linebuffer) {
+ 		int flags;
+ 		/* Reset stream buffering to defaults */
+@@ -2061,6 +2063,7 @@ void destroy_toolcontext(struct cmd_context *cmd)
+ 
+ 		free(cmd->linebuffer);
+ 	}
++#endif
+ 
+ 	destroy_config_context(cmd);
+ 
+diff --git a/tools/lvmcmdline.c b/tools/lvmcmdline.c
+index 1b2f7f47c..e0674d42d 100644
+--- a/tools/lvmcmdline.c
++++ b/tools/lvmcmdline.c
+@@ -3378,7 +3378,7 @@ static int _check_standard_fds(void)
+ 	int err = is_valid_fd(STDERR_FILENO);
+ 
+ 	if (!is_valid_fd(STDIN_FILENO) &&
+-	    !(stdin = fopen(_PATH_DEVNULL, "r"))) {
++	    !freopen(_PATH_DEVNULL, "r", stdin)) {
+ 		if (err)
+ 			perror("stdin stream open");
+ 		else
+@@ -3388,7 +3388,7 @@ static int _check_standard_fds(void)
+ 	}
+ 
+ 	if (!is_valid_fd(STDOUT_FILENO) &&
+-	    !(stdout = fopen(_PATH_DEVNULL, "w"))) {
++	    !freopen(_PATH_DEVNULL, "w", stdout)) {
+ 		if (err)
+ 			perror("stdout stream open");
+ 		/* else no stdout */
+@@ -3396,7 +3396,7 @@ static int _check_standard_fds(void)
+ 	}
+ 
+ 	if (!is_valid_fd(STDERR_FILENO) &&
+-	    !(stderr = fopen(_PATH_DEVNULL, "w"))) {
++	    !freopen(_PATH_DEVNULL, "w", stderr)) {
+ 		printf("stderr stream open: %s\n",
+ 		       strerror(errno));
+ 		return 0;
diff --git a/pkgs/by-name/lv/lvm2/package.nix b/pkgs/by-name/lv/lvm2/package.nix
new file mode 100644
index 000000000000..95b3836eb453
--- /dev/null
+++ b/pkgs/by-name/lv/lvm2/package.nix
@@ -0,0 +1,251 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  coreutils,
+  libuuid,
+  libaio,
+  bash,
+  bashNonInteractive,
+  replaceVars,
+  enableCmdlib ? false,
+  enableDmeventd ? false,
+  udevSupport ? !stdenv.hostPlatform.isStatic,
+  udev,
+  udevCheckHook,
+  onlyLib ? stdenv.hostPlatform.isStatic,
+  # Otherwise we have an infinite recursion during static compilation
+  enableUtilLinux ? !stdenv.hostPlatform.isStatic,
+  # break the cyclic dependency:
+  # util-linux (non-minimal) depends (optionally, but on by default) on systemd,
+  # systemd (optionally, but on by default) on cryptsetup and cryptsetup depends on lvm2
+  util-linuxMinimal,
+  enableVDO ? false,
+  vdo,
+  enableMdadm ? false,
+  mdadm,
+  enableMultipath ? false,
+  multipath-tools,
+  nixosTests,
+  buildFHSEnv,
+}:
+
+# configure: error: --enable-dmeventd requires --enable-cmdlib to be used as well
+assert enableDmeventd -> enableCmdlib;
+
+stdenv.mkDerivation rec {
+  pname =
+    "lvm2"
+    + lib.optionalString enableDmeventd "-with-dmeventd"
+    + lib.optionalString enableVDO "-with-vdo";
+  version = "2.03.41";
+
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    urls = [
+      "https://mirrors.kernel.org/sourceware/lvm2/LVM2.${version}.tgz"
+      "ftp://sourceware.org/pub/lvm2/LVM2.${version}.tgz"
+    ];
+    hash = "sha256-1YARuEXfjsE4FsoT6mw51Ms9A4zS19OHrN9Wga19Zjc=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ pkg-config ] ++ lib.optionals udevSupport [ udevCheckHook ];
+  buildInputs = [
+    libaio
+    bash
+  ]
+  ++ lib.optionals udevSupport [
+    udev
+  ]
+  ++ lib.optionals (!onlyLib) [
+    libuuid
+  ]
+  ++ lib.optionals enableVDO [
+    vdo
+  ];
+
+  configureFlags = [
+    "--disable-readline"
+    "--enable-pkgconfig"
+    "--with-default-locking-dir=/run/lock/lvm"
+    "--with-default-run-dir=/run/lvm"
+    "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
+    "--with-systemd-run=/run/current-system/systemd/bin/systemd-run"
+    "--with-default-profile-subdir=profile.d"
+  ]
+  ++ lib.optionals (!onlyLib) (
+    if enableCmdlib then
+      [
+        "--bindir=${placeholder "out"}/bin"
+        "--sbindir=${placeholder "out"}/bin"
+      ]
+    else
+      [
+        "--bindir=${placeholder "bin"}/bin"
+        "--sbindir=${placeholder "bin"}/bin"
+        "--libdir=${placeholder "lib"}/lib"
+        "--with-libexecdir=${placeholder "lib"}/libexec"
+      ]
+  )
+  ++ lib.optional enableCmdlib "--enable-cmdlib"
+  ++ lib.optionals enableDmeventd [
+    "--enable-dmeventd"
+    "--with-dmeventd-pidfile=/run/dmeventd/pid"
+    "--with-default-dm-run-dir=/run/dmeventd"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "ac_cv_func_malloc_0_nonnull=yes"
+    "ac_cv_func_realloc_0_nonnull=yes"
+  ]
+  ++ lib.optionals udevSupport [
+    "--enable-udev_rules"
+    "--enable-udev_sync"
+  ]
+  ++ lib.optionals enableVDO [
+    "--enable-vdo"
+    "--with-vdo-format=${vdo}/bin/vdoformat"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isStatic [
+    "--enable-static_link"
+  ];
+
+  preConfigure = ''
+    sed -i /DEFAULT_SYS_DIR/d Makefile.in
+    sed -i /DEFAULT_PROFILE_DIR/d conf/Makefile.in
+
+    substituteInPlace make.tmpl.in --replace "@systemdsystemunitdir@" "$out/lib/systemd/system"
+    substituteInPlace libdm/make.tmpl.in --replace "@systemdsystemunitdir@" "$out/lib/systemd/system"
+
+    substituteInPlace scripts/blk_availability_systemd_red_hat.service.in \
+      --replace '/usr/bin/true' '${coreutils}/bin/true'
+  '';
+
+  postConfigure = ''
+    sed -i 's|^#define LVM_CONFIGURE_LINE.*$|#define LVM_CONFIGURE_LINE "<removed>"|g' ./include/configure.h
+  '';
+
+  patches = [
+    # fixes paths to and checks for tools
+    (replaceVars ./fix-blkdeactivate.patch (
+      let
+        optionalTool = cond: pkg: if cond then pkg else "/run/current-system/sw";
+      in
+      {
+        inherit coreutils;
+        util_linux = optionalTool enableUtilLinux util-linuxMinimal;
+        mdadm = optionalTool enableMdadm mdadm;
+        multipath_tools = optionalTool enableMultipath multipath-tools;
+        vdo = optionalTool enableVDO vdo;
+        SBINDIR = null; # part of original source code in the patch's context
+      }
+    ))
+    ./fix-stdio-usage.patch
+  ];
+
+  doCheck = false; # requires root
+  doInstallCheck = true;
+
+  makeFlags =
+    lib.optionals udevSupport [
+      "SYSTEMD_GENERATOR_DIR=${placeholder "out"}/lib/systemd/system-generators"
+    ]
+    ++ lib.optionals onlyLib [
+      "libdm.device-mapper"
+    ];
+
+  enableParallelBuilding = true;
+
+  # To prevent make install from failing.
+  installFlags = [
+    "OWNER="
+    "GROUP="
+    "confdir=$(out)/etc"
+  ];
+
+  # Install systemd stuff.
+  installTargets = [
+    "install"
+  ]
+  ++ lib.optionals udevSupport [
+    "install_systemd_generators"
+    "install_systemd_units"
+    "install_tmpfiles_configuration"
+  ];
+
+  installPhase = lib.optionalString onlyLib ''
+    make -C libdm install_${if stdenv.hostPlatform.isStatic then "static" else "dynamic"}
+    make -C libdm install_include
+    make -C libdm install_pkgconfig
+  '';
+
+  # only split bin and lib out from out if cmdlib isn't enabled
+  outputs = [
+    "out"
+  ]
+  ++ lib.optionals (!onlyLib) [
+    "dev"
+    "man"
+    "scripts"
+  ]
+  ++ lib.optionals (!onlyLib && !enableCmdlib) [
+    "bin"
+    "lib"
+  ];
+
+  postInstall =
+    lib.optionalString (!onlyLib) ''
+      moveToOutput bin/fsadm $scripts
+      moveToOutput bin/blkdeactivate $scripts
+      moveToOutput bin/lvmdump $scripts
+      moveToOutput bin/lvm_import_vdo $scripts
+      moveToOutput bin/lvmpersist $scripts
+      moveToOutput libexec/lvresize_fs_helper $scripts
+    ''
+    + lib.optionalString (!enableCmdlib) ''
+      moveToOutput lib/libdevmapper.so $lib
+    '';
+
+  outputChecks = lib.optionalAttrs (!stdenv.hostPlatform.isStatic && !enableVDO) {
+    out.disallowedRequisites = [
+      bash
+      bashNonInteractive
+    ];
+    lib.disallowedRequisites = [
+      bash
+      bashNonInteractive
+    ];
+  };
+
+  passthru.tests = {
+    installer = nixosTests.installer.lvm;
+    lvm2 = lib.recurseIntoAttrs nixosTests.lvm2;
+
+    # https://github.com/NixOS/nixpkgs/issues/369732
+    lvm2-fhs-env = buildFHSEnv {
+      name = "lvm2-fhs-env-test";
+      targetPkgs = p: [ p.lvm2 ];
+    };
+  };
+
+  meta = {
+    changelog = "https://gitlab.com/lvmteam/lvm2/-/blob/v${
+      lib.replaceString "." "_" version
+    }/WHATS_NEW";
+    homepage = "http://sourceware.org/lvm2/";
+    description = "Tools to support Logical Volume Management (LVM) on Linux";
+    platforms = lib.platforms.linux;
+    license = with lib.licenses; [
+      gpl2Only
+      bsd2
+      lgpl21
+    ];
+    maintainers = with lib.maintainers; [
+      raskin
+      ajs124
+    ];
+  };
+}
diff --git a/pkgs/os-specific/linux/lvm2/2_03.nix b/pkgs/os-specific/linux/lvm2/2_03.nix
deleted file mode 100644
index 83397f3b492e..000000000000
--- a/pkgs/os-specific/linux/lvm2/2_03.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./common.nix {
-  version = "2.03.41";
-  hash = "sha256-1YARuEXfjsE4FsoT6mw51Ms9A4zS19OHrN9Wga19Zjc=";
-}
diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
deleted file mode 100644
index c1cecd54c6ba..000000000000
--- a/pkgs/os-specific/linux/lvm2/common.nix
+++ /dev/null
@@ -1,253 +0,0 @@
-{ version, hash }:
-
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  coreutils,
-  libuuid,
-  libaio,
-  bash,
-  bashNonInteractive,
-  replaceVars,
-  enableCmdlib ? false,
-  enableDmeventd ? false,
-  udevSupport ? !stdenv.hostPlatform.isStatic,
-  udev,
-  udevCheckHook,
-  onlyLib ? stdenv.hostPlatform.isStatic,
-  # Otherwise we have an infinite recursion during static compilation
-  enableUtilLinux ? !stdenv.hostPlatform.isStatic,
-  # break the cyclic dependency:
-  # util-linux (non-minimal) depends (optionally, but on by default) on systemd,
-  # systemd (optionally, but on by default) on cryptsetup and cryptsetup depends on lvm2
-  util-linuxMinimal,
-  enableVDO ? false,
-  vdo,
-  enableMdadm ? false,
-  mdadm,
-  enableMultipath ? false,
-  multipath-tools,
-  nixosTests,
-  buildFHSEnv,
-}:
-
-# configure: error: --enable-dmeventd requires --enable-cmdlib to be used as well
-assert enableDmeventd -> enableCmdlib;
-
-stdenv.mkDerivation rec {
-  pname =
-    "lvm2"
-    + lib.optionalString enableDmeventd "-with-dmeventd"
-    + lib.optionalString enableVDO "-with-vdo";
-  inherit version;
-
-  __structuredAttrs = true;
-
-  src = fetchurl {
-    urls = [
-      "https://mirrors.kernel.org/sourceware/lvm2/LVM2.${version}.tgz"
-      "ftp://sourceware.org/pub/lvm2/LVM2.${version}.tgz"
-    ];
-    inherit hash;
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [ pkg-config ] ++ lib.optionals udevSupport [ udevCheckHook ];
-  buildInputs = [
-    libaio
-    bash
-  ]
-  ++ lib.optionals udevSupport [
-    udev
-  ]
-  ++ lib.optionals (!onlyLib) [
-    libuuid
-  ]
-  ++ lib.optionals enableVDO [
-    vdo
-  ];
-
-  configureFlags = [
-    "--disable-readline"
-    "--enable-pkgconfig"
-    "--with-default-locking-dir=/run/lock/lvm"
-    "--with-default-run-dir=/run/lvm"
-    "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
-    "--with-systemd-run=/run/current-system/systemd/bin/systemd-run"
-    "--with-default-profile-subdir=profile.d"
-  ]
-  ++ lib.optionals (!onlyLib) (
-    if enableCmdlib then
-      [
-        "--bindir=${placeholder "out"}/bin"
-        "--sbindir=${placeholder "out"}/bin"
-      ]
-    else
-      [
-        "--bindir=${placeholder "bin"}/bin"
-        "--sbindir=${placeholder "bin"}/bin"
-        "--libdir=${placeholder "lib"}/lib"
-        "--with-libexecdir=${placeholder "lib"}/libexec"
-      ]
-  )
-  ++ lib.optional enableCmdlib "--enable-cmdlib"
-  ++ lib.optionals enableDmeventd [
-    "--enable-dmeventd"
-    "--with-dmeventd-pidfile=/run/dmeventd/pid"
-    "--with-default-dm-run-dir=/run/dmeventd"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "ac_cv_func_malloc_0_nonnull=yes"
-    "ac_cv_func_realloc_0_nonnull=yes"
-  ]
-  ++ lib.optionals udevSupport [
-    "--enable-udev_rules"
-    "--enable-udev_sync"
-  ]
-  ++ lib.optionals enableVDO [
-    "--enable-vdo"
-    "--with-vdo-format=${vdo}/bin/vdoformat"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isStatic [
-    "--enable-static_link"
-  ];
-
-  preConfigure = ''
-    sed -i /DEFAULT_SYS_DIR/d Makefile.in
-    sed -i /DEFAULT_PROFILE_DIR/d conf/Makefile.in
-
-    substituteInPlace make.tmpl.in --replace "@systemdsystemunitdir@" "$out/lib/systemd/system"
-    substituteInPlace libdm/make.tmpl.in --replace "@systemdsystemunitdir@" "$out/lib/systemd/system"
-
-    substituteInPlace scripts/blk_availability_systemd_red_hat.service.in \
-      --replace '/usr/bin/true' '${coreutils}/bin/true'
-  '';
-
-  postConfigure = ''
-    sed -i 's|^#define LVM_CONFIGURE_LINE.*$|#define LVM_CONFIGURE_LINE "<removed>"|g' ./include/configure.h
-  '';
-
-  patches = [
-    # fixes paths to and checks for tools
-    (replaceVars ./fix-blkdeactivate.patch (
-      let
-        optionalTool = cond: pkg: if cond then pkg else "/run/current-system/sw";
-      in
-      {
-        inherit coreutils;
-        util_linux = optionalTool enableUtilLinux util-linuxMinimal;
-        mdadm = optionalTool enableMdadm mdadm;
-        multipath_tools = optionalTool enableMultipath multipath-tools;
-        vdo = optionalTool enableVDO vdo;
-        SBINDIR = null; # part of original source code in the patch's context
-      }
-    ))
-    ./fix-stdio-usage.patch
-  ];
-
-  doCheck = false; # requires root
-  doInstallCheck = true;
-
-  makeFlags =
-    lib.optionals udevSupport [
-      "SYSTEMD_GENERATOR_DIR=${placeholder "out"}/lib/systemd/system-generators"
-    ]
-    ++ lib.optionals onlyLib [
-      "libdm.device-mapper"
-    ];
-
-  enableParallelBuilding = true;
-
-  # To prevent make install from failing.
-  installFlags = [
-    "OWNER="
-    "GROUP="
-    "confdir=$(out)/etc"
-  ];
-
-  # Install systemd stuff.
-  installTargets = [
-    "install"
-  ]
-  ++ lib.optionals udevSupport [
-    "install_systemd_generators"
-    "install_systemd_units"
-    "install_tmpfiles_configuration"
-  ];
-
-  installPhase = lib.optionalString onlyLib ''
-    make -C libdm install_${if stdenv.hostPlatform.isStatic then "static" else "dynamic"}
-    make -C libdm install_include
-    make -C libdm install_pkgconfig
-  '';
-
-  # only split bin and lib out from out if cmdlib isn't enabled
-  outputs = [
-    "out"
-  ]
-  ++ lib.optionals (!onlyLib) [
-    "dev"
-    "man"
-    "scripts"
-  ]
-  ++ lib.optionals (!onlyLib && !enableCmdlib) [
-    "bin"
-    "lib"
-  ];
-
-  postInstall =
-    lib.optionalString (!onlyLib) ''
-      moveToOutput bin/fsadm $scripts
-      moveToOutput bin/blkdeactivate $scripts
-      moveToOutput bin/lvmdump $scripts
-      moveToOutput bin/lvm_import_vdo $scripts
-      moveToOutput bin/lvmpersist $scripts
-      moveToOutput libexec/lvresize_fs_helper $scripts
-    ''
-    + lib.optionalString (!enableCmdlib) ''
-      moveToOutput lib/libdevmapper.so $lib
-    '';
-
-  outputChecks = lib.optionalAttrs (!stdenv.hostPlatform.isStatic && !enableVDO) {
-    out.disallowedRequisites = [
-      bash
-      bashNonInteractive
-    ];
-    lib.disallowedRequisites = [
-      bash
-      bashNonInteractive
-    ];
-  };
-
-  passthru.tests = {
-    installer = nixosTests.installer.lvm;
-    lvm2 = lib.recurseIntoAttrs nixosTests.lvm2;
-
-    # https://github.com/NixOS/nixpkgs/issues/369732
-    lvm2-fhs-env = buildFHSEnv {
-      name = "lvm2-fhs-env-test";
-      targetPkgs = p: [ p.lvm2 ];
-    };
-  };
-
-  meta = {
-    changelog = "https://gitlab.com/lvmteam/lvm2/-/blob/v${
-      lib.replaceString "." "_" version
-    }/WHATS_NEW";
-    homepage = "http://sourceware.org/lvm2/";
-    description = "Tools to support Logical Volume Management (LVM) on Linux";
-    platforms = lib.platforms.linux;
-    license = with lib.licenses; [
-      gpl2Only
-      bsd2
-      lgpl21
-    ];
-    maintainers = with lib.maintainers; [
-      raskin
-      ajs124
-    ];
-  };
-}
diff --git a/pkgs/os-specific/linux/lvm2/fix-blkdeactivate.patch b/pkgs/os-specific/linux/lvm2/fix-blkdeactivate.patch
deleted file mode 100644
index 3dd68b79000a..000000000000
--- a/pkgs/os-specific/linux/lvm2/fix-blkdeactivate.patch
+++ /dev/null
@@ -1,49 +0,0 @@
---- a/scripts/blkdeactivate.sh.in
-+++ b/scripts/blkdeactivate.sh.in
-@@ -34,11 +34,11 @@ TOOL=blkdeactivate
- DEV_DIR="/dev"
- SYS_BLK_DIR="/sys/block"
- 
--MDADM="/sbin/mdadm"
--MOUNTPOINT="/usr/bin/mountpoint"
--MPATHD="/sbin/multipathd"
--UMOUNT="/bin/umount"
--VDO="/bin/vdo"
-+MDADM="@mdadm@/bin/mdadm"
-+MOUNTPOINT="@util_linux@/bin/mountpoint"
-+MPATHD="@multipath_tools@/bin/multipathd"
-+UMOUNT="@util_linux@/bin/umount"
-+VDO="@vdo@/bin/vdo"
- 
- sbindir="@SBINDIR@"
- DMSETUP="$sbindir/dmsetup"
-@@ -48,7 +48,7 @@ if "$UMOUNT" --help | grep -- "--all-targets" >"$DEV_DIR/null"; then
- 	UMOUNT_OPTS="--all-targets "
- else
- 	UMOUNT_OPTS=""
--	FINDMNT="/bin/findmnt -r --noheadings -u -o TARGET"
-+	FINDMNT="@util_linux@/bin/findmnt -r --noheadings -u -o TARGET"
- 	FINDMNT_READ="read -r mnt"
- fi
- DMSETUP_OPTS=""
-@@ -57,10 +57,10 @@ MDADM_OPTS=""
- MPATHD_OPTS=""
- VDO_OPTS=""
- 
--LSBLK="/bin/lsblk -r --noheadings -o TYPE,KNAME,NAME,MOUNTPOINT"
-+LSBLK="@util_linux@/bin/lsblk -r --noheadings -o TYPE,KNAME,NAME,MOUNTPOINT"
- LSBLK_VARS="local devtype local kname local name local mnt"
- LSBLK_READ="read -r devtype kname name mnt"
--SORT_MNT="/bin/sort -r -u -k 4"
-+SORT_MNT="@coreutils@/bin/sort -r -u -k 4"
- 
- # Do not show tool errors by default (only done/skipping summary
- # message provided by this script) and no verbose mode by default.
-@@ -102,6 +102,7 @@ declare -A SKIP_VG_LIST=()
- # (list is an associative array!)
- #
- declare -A SKIP_UMOUNT_LIST=(["/"]=1 \
-+                             ["/nix"]=1 ["/nix/store"]=1 \
-                              ["/lib"]=1 ["/lib64"]=1 \
-                              ["/bin"]=1 ["/sbin"]=1 \
-                              ["/var"]=1 ["/var/log"]=1 \
diff --git a/pkgs/os-specific/linux/lvm2/fix-stdio-usage.patch b/pkgs/os-specific/linux/lvm2/fix-stdio-usage.patch
deleted file mode 100644
index 7b9989bc2590..000000000000
--- a/pkgs/os-specific/linux/lvm2/fix-stdio-usage.patch
+++ /dev/null
@@ -1,68 +0,0 @@
-diff --git a/lib/commands/toolcontext.c b/lib/commands/toolcontext.c
-index 56dc1f856..011ec2700 100644
---- a/lib/commands/toolcontext.c
-+++ b/lib/commands/toolcontext.c
-@@ -1660,6 +1660,7 @@ struct cmd_context *create_toolcontext(unsigned is_clvmd,
- 	/* FIXME Make this configurable? */
- 	reset_lvm_errno(1);
- 
-+#ifdef __GLIBC__
- 	/* Set in/out stream buffering before glibc */
- 	if (set_buffering
- 	    && !cmd->running_on_valgrind /* Skipping within valgrind execution. */
-@@ -1704,7 +1705,7 @@ struct cmd_context *create_toolcontext(unsigned is_clvmd,
- 	} else if (!set_buffering)
- 		/* Without buffering, must not use stdin/stdout */
- 		init_silent(1);
--
-+#endif
- 	/*
- 	 * Environment variable LVM_SYSTEM_DIR overrides this below.
- 	 */
-@@ -2038,6 +2039,7 @@ void destroy_toolcontext(struct cmd_context *cmd)
- 	if (cmd->cft_def_hash)
- 		dm_hash_destroy(cmd->cft_def_hash);
- 
-+#ifdef __GLIBC__
- 	if (!cmd->running_on_valgrind && cmd->linebuffer) {
- 		int flags;
- 		/* Reset stream buffering to defaults */
-@@ -2061,6 +2063,7 @@ void destroy_toolcontext(struct cmd_context *cmd)
- 
- 		free(cmd->linebuffer);
- 	}
-+#endif
- 
- 	destroy_config_context(cmd);
- 
-diff --git a/tools/lvmcmdline.c b/tools/lvmcmdline.c
-index 1b2f7f47c..e0674d42d 100644
---- a/tools/lvmcmdline.c
-+++ b/tools/lvmcmdline.c
-@@ -3378,7 +3378,7 @@ static int _check_standard_fds(void)
- 	int err = is_valid_fd(STDERR_FILENO);
- 
- 	if (!is_valid_fd(STDIN_FILENO) &&
--	    !(stdin = fopen(_PATH_DEVNULL, "r"))) {
-+	    !freopen(_PATH_DEVNULL, "r", stdin)) {
- 		if (err)
- 			perror("stdin stream open");
- 		else
-@@ -3388,7 +3388,7 @@ static int _check_standard_fds(void)
- 	}
- 
- 	if (!is_valid_fd(STDOUT_FILENO) &&
--	    !(stdout = fopen(_PATH_DEVNULL, "w"))) {
-+	    !freopen(_PATH_DEVNULL, "w", stdout)) {
- 		if (err)
- 			perror("stdout stream open");
- 		/* else no stdout */
-@@ -3396,7 +3396,7 @@ static int _check_standard_fds(void)
- 	}
- 
- 	if (!is_valid_fd(STDERR_FILENO) &&
--	    !(stderr = fopen(_PATH_DEVNULL, "w"))) {
-+	    !freopen(_PATH_DEVNULL, "w", stderr)) {
- 		printf("stderr stream open: %s\n",
- 		       strerror(errno));
- 		return 0;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ddfedb5435fb..7f1fea4525b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7215,8 +7215,6 @@ with pkgs;
 
   kmod = callPackage ../os-specific/linux/kmod { };
 
-  lvm2 = callPackage ../os-specific/linux/lvm2/2_03.nix { };
-
   lvm2_dmeventd = lvm2.override {
     enableDmeventd = true;
     enableCmdlib = true;
