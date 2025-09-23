From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcp: init at 7.1.0
Date: Tue, 23 Sep 2025 22:21:56 +0000
Message-ID: <445654.patch.15deaac47018@nixpkgs.nixlore.dev>
In-Reply-To: <445654@nixpkgs.nixlore.dev>
References: <445654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445654/commits/15deaac47018d7cc479ab073ef2bdb0a0b7b73de
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcp/package.nix               | 362 ++++++++++++++++++
 ...etect-NixOS-and-build-manpages-on-it.patch |  45 +++
 ...02-Move-pmlogctl-lockfile-to-run-pcp.patch | 146 +++++++
 ...stall-files-under-var-and-etc-in-out.patch | 109 ++++++
 ...rary-with-variables-for-library-path.patch | 111 ++++++
 .../0005-Find-SoQt-using-pkg-config.patch     |  39 ++
 .../0006-pmview-install-desktop-files.patch   |  28 ++
 .../patches/0007-Handle-modern-macOS.patch    |  35 ++
 ...nstall-macOS-applications-to-bin-dir.patch |  81 ++++
 pkgs/top-level/aliases.nix                    |   1 -
 10 files changed, 956 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/pc/pcp/package.nix
 create mode 100644 pkgs/by-name/pc/pcp/patches/0001-Detect-NixOS-and-build-manpages-on-it.patch
 create mode 100644 pkgs/by-name/pc/pcp/patches/0002-Move-pmlogctl-lockfile-to-run-pcp.patch
 create mode 100644 pkgs/by-name/pc/pcp/patches/0003-Install-files-under-var-and-etc-in-out.patch
 create mode 100644 pkgs/by-name/pc/pcp/patches/0004-Replace-find_library-with-variables-for-library-path.patch
 create mode 100644 pkgs/by-name/pc/pcp/patches/0005-Find-SoQt-using-pkg-config.patch
 create mode 100644 pkgs/by-name/pc/pcp/patches/0006-pmview-install-desktop-files.patch
 create mode 100644 pkgs/by-name/pc/pcp/patches/0007-Handle-modern-macOS.patch
 create mode 100644 pkgs/by-name/pc/pcp/patches/0008-Install-macOS-applications-to-bin-dir.patch

diff --git a/pkgs/by-name/pc/pcp/package.nix b/pkgs/by-name/pc/pcp/package.nix
new file mode 100644
index 000000000000..7f150b44d9f9
--- /dev/null
+++ b/pkgs/by-name/pc/pcp/package.nix
@@ -0,0 +1,362 @@
+# TODO:
+# - split each PMDA into its own package, into a set `pcpPackages`
+# - package qt applets separately
+# - fix darwin libpcp not found error
+
+{
+  fetchFromGitHub,
+  stdenv,
+  lib,
+
+  # Build inputs
+  autoreconfHook,
+  pkg-config,
+  bison,
+  flex,
+
+  # Used at runtime in shell scripts
+  which,
+  gawk,
+  gnused,
+
+  # Secure sockets
+  openssl,
+  cyrus_sasl,
+
+  # Web
+  libuv,
+  zlib,
+
+  # Curses -- atop
+  readline,
+  ncurses,
+
+  # Linux PMDAs and support
+  avahi, # zeroconf
+  libbpf,
+  libelf,
+  clang,
+  libllvm,
+  bpftrace,
+  libpfm,
+  systemd,
+  bpftools,
+
+  # Darwin PMDAs and support
+  fixDarwinDylibNames,
+  apple-sdk_14,
+  cctools,
+  clang_20,
+
+  # Python PMDAs, API, dstat, pcp ps, etc.
+  withPython ? true,
+  python3,
+  makeWrapper,
+
+  # Perl PMDAs
+  withPerl ? false,
+  perl,
+
+  # pmchart, pmgadgets, etc
+  withQt ? true,
+  qtPackages ? kdePackages,
+  kdePackages,
+
+  nixosTests,
+}:
+
+let
+  inherit (stdenv.hostPlatform) isDarwin isLinux;
+  libExt = stdenv.hostPlatform.extensions.sharedLibrary;
+
+  libc = if isDarwin then "/usr/lib/libSystem.B.dylib" else "${stdenv.cc.libc}/lib/libc.so.6";
+
+  pythonDeps =
+    scopedPkgs:
+    with scopedPkgs;
+    [
+      # To build Python API
+      setuptools
+
+      openpyxl # pcp2xlsx
+      pyarrow # pcp2arrow
+      setuptools
+
+      requests # InfluxDB support
+      six # json
+      jsonpointer # json
+      lxml # libvirt
+      psycopg2 # postgresql
+      pymongo # mongodb
+    ]
+    ++ lib.optionals isLinux [
+      bcc # bcc TODO -- nixpkgs package doesn't have the library?
+      rtslib-fb # LIO
+      libvirt # libvirt TODO -- broken on darwin
+    ]
+    # mssql (SQL Server) PMDA -- Upgrade script looks for perl
+    ++ lib.optional withPerl pyodbc;
+
+  perlDeps =
+    scopedPkgs: with scopedPkgs; [
+      NetSNMP # SNMP
+      DBI # oracle, mysql
+      DBDmysql # mysql
+      LWP # nginx, activemg
+    ];
+
+  wrappedPython = python3.withPackages pythonDeps;
+  wrappedPerl = perl.withPackages perlDeps;
+
+  # Maps the name of a PCP Qt program to a shell expression for its path.
+  getGuiExe =
+    name:
+    if isDarwin then "$out/Applications/${name}.app/Contents/MacOS/${name}" else "$out/bin/${name}";
+
+  # List of all Qt programs in PCP.
+  guiExes = lib.map getGuiExe [
+    "pmchart"
+    "pmview"
+    "pmquery"
+    "pmtime"
+    "pmdumptext"
+  ];
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pcp";
+  version = "7.1.0";
+
+  outputs = [
+    # TODO: cycle detected on Darwin, references 'dev' from 'out'
+    # "doc"
+    # "man"
+    "out"
+    # "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "performancecopilot";
+    repo = "pcp";
+    tag = finalAttrs.version;
+    hash = "sha256-hxvWCUB4xl+8YR4FMdrZwi9a3uL8gNFU5x9hLMTaWdA=";
+  };
+
+  patches = [
+    ./patches/0001-Detect-NixOS-and-build-manpages-on-it.patch
+    ./patches/0002-Move-pmlogctl-lockfile-to-run-pcp.patch
+    ./patches/0003-Install-files-under-var-and-etc-in-out.patch
+    ./patches/0004-Replace-find_library-with-variables-for-library-path.patch
+
+    # pmview has been disabled by default upstream, these patches reenable it
+    # note that pmview requires SoQt, which is Qt5-only
+    ./patches/0005-Find-SoQt-using-pkg-config.patch
+    ./patches/0006-pmview-install-desktop-files.patch
+
+    # Fixes for building on macOS
+    ./patches/0007-Handle-modern-macOS.patch
+    ./patches/0008-Install-macOS-applications-to-bin-dir.patch
+  ];
+
+  # Remove a few hardcoded references to FHS paths in the build and install process
+  postPatch = ''
+    # Remove vendored bpftool
+    rm -rf vendor/{github.com/libbpf/bpftool,GNUmakefile}
+
+    substituteInPlace GNUmakefile \
+      --replace-fail "/usr/lib/tmpfiles.d" "$out/lib/tmpfiles.d" \
+      --replace-fail " vendor" ""
+
+    ${lib.optionalString isLinux ''
+      substituteInPlace src/include/builddefs.in \
+        --replace-fail "BPFTOOL =" "BPFTOOL = ${lib.getExe' bpftools "bpftool"} #"
+    ''}
+
+    # Replace `/var/tmp` with `/tmp` throughout build scripts
+    substituteInPlace scripts/* src/pmdas/*/mk.rewrite \
+      src/pmdas/linux/add_{snmp,netstat}_field src/libpcp/src/check-errorcodes \
+      --replace-quiet "tmp=/var/tmp" "tmp=/tmp"
+
+    ${lib.optionalString withPython ''
+      # Replace Python C library placeholders with their full paths
+      substituteInPlace src/python/pcp/{mmv,pmapi,pmda,pmgui,pmi}.py \
+        --subst-var-by c "${libc}" \
+        --subst-var-by pcp "$out/lib/libpcp${libExt}" \
+        --subst-var-by pcp_mmv "$out/lib/libpcp_mmv${libExt}" \
+        --subst-var-by pcp_pmda "$out/lib/libpcp_pmda${libExt}" \
+        --subst-var-by pcp_gui "$out/lib/libpcp_gui${libExt}" \
+        --subst-var-by pcp_import "$out/lib/libpcp_import${libExt}"
+    ''}
+  '';
+
+  preConfigure = ''
+    export AR="$(which ar)"
+    ${lib.optionalString isLinux ''
+      export SYSTEMD_TMPFILESDIR="$out/lib/tmpfiles.d"
+      export SYSTEMD_SYSUSERSDIR="$out/lib/sysusers.d"
+      export SYSTEMD_SYSTEMUNITDIR="$out/lib/systemd/system"
+    ''}
+  '';
+
+  configureFlags = [
+    # By default it tries to find gmake
+    "--with-make=make"
+
+    # By default these are subdirectories of prefix (aka $out). Patch #0003
+    # makes them install in $out, while keeping code references as the runtime
+    # directories
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
+  ];
+
+  nativeBuildInputs = [
+    (autoreconfHook.override (lib.optionalAttrs isDarwin { libtool = cctools; }))
+    pkg-config
+    bison
+    flex
+  ]
+  ++ lib.optionals isLinux [
+    clang # bpf
+    libllvm # bpf -- for llvm-strip command
+  ]
+  ++ lib.optionals isDarwin [
+    fixDarwinDylibNames
+    # TODO: drop when default clang is updated
+    # Newer clang needed to avoid compiler crash (!)
+    # https://github.com/llvm/llvm-project/issues/153514
+    clang_20
+  ]
+  ++ lib.optional withPython makeWrapper
+  ++ lib.optional withQt qtPackages.wrapQtAppsHook;
+
+  # needed to compile BPF
+  hardeningDisable = lib.optional isLinux "zerocallusedregs";
+
+  buildInputs = builtins.concatLists [
+    [
+      which
+      gawk
+      gnused
+
+      openssl
+      cyrus_sasl
+
+      readline
+      ncurses
+
+      libuv
+      zlib
+
+      # TODO: postfix? -- needs qshape
+    ]
+
+    # TODO: drop when default SDK is updated
+    # Newer SDK needed for macOS NFS changes (13+) and Qt6 (14+)
+    (lib.optional isDarwin apple-sdk_14)
+
+    (lib.optionals isLinux [
+      avahi
+
+      libbpf # bpf
+      libelf # bpf
+      bpftrace # bpftrace
+      libpfm # perfevent
+      systemd # systemd
+    ])
+
+    (lib.optional withPython wrappedPython)
+    (lib.optional withPerl wrappedPerl)
+
+    # pmchart, pmgadgets, pmview, etc
+    (lib.optionals withQt (
+      with qtPackages;
+      [
+        qtbase
+        qtsvg
+        qt3d
+      ]
+    ))
+  ];
+
+  makeFlags = lib.optional isDarwin "LDFLAGS=-Wl,-install_name,$(out)/lib/libpcp.dylib";
+
+  # Environment variables for installation -- see `install-sh` script for docs.
+  # The `DIST_TMPFILES` option in particular generates a `tmpfiles.d` file that
+  # automatically sets up the structure of `/var/lib/pcp`.
+  preInstall = ''
+    export NO_CHOWN=true
+    ${lib.optionalString isLinux ''
+      export DIST_TMPFILES="$out/lib/tmpfiles.d/pcp.conf"
+    ''}
+  '';
+
+  # Only wrap necessary binaries
+  dontWrapQtApps = true;
+
+  postFixup = ''
+    ${lib.optionalString withPython ''
+      wrapProgram $out/bin/pmpython \
+        --prefix PYTHONPATH : "$out/${python3.sitePackages}"
+    ''}
+
+    ${lib.optionalString withQt ''
+      # Wrap Qt apps.
+      ${lib.concatMapStringsSep "\n" (path: ''
+        if [ -x "${path}" ]; then
+          wrapQtApp "${path}"
+        fi
+      '') guiExes}
+
+      ${lib.optionalString (!isDarwin) ''
+        # Symlink the app icon directory for `.desktop` files.
+        mkdir -p "$out/share/icons/hicolor/48x48"
+        ln -s "$out/share/pcp-gui/pixmaps" "$out/share/icons/hicolor/48x48/apps"
+      ''}
+    ''}
+
+    ${lib.optionalString false ''
+      # Build a list of arguments to `install_name_tool` that change references
+      # to all libraries in `$out/lib` to be the full path.
+      args=""
+      for lib in "$out"/lib/*.dylib; do
+        args="$args -change $(basename "$lib") $(realpath "$lib")"
+      done
+      # args="-add_rpath $out/lib"
+      # for lib in "$out"/lib/libpcp*.dylib; do
+      #   lib="$(basename "$lib")"
+      #   args="$args -change "$lib" "@rpath/$lib""
+      # done
+
+      echo "args: $args"
+
+      # Find all executables, that aren't in /var, and that have lines in the
+      # output of `otool -L $file` that DON'T start with / or @ (so basically
+      # all broken files), and run `install_name_tool` for each one, using the
+      # previously built arguments.
+      find "$out/" -type f -executable \
+        -not -path '*var/lib/pcp*' \
+        -exec sh -c "otool -L '{}' | grep -q $'^\t[^/@]'" \; -print0 | \
+      xargs -0 -I'{}' sh -c "install_name_tool $args '{}' || true"
+    ''}
+  '';
+
+  passthru = {
+    tests = { inherit (nixosTests) pcp; };
+    interpreters = lib.listToAttrs (
+      lib.concatLists [
+        (lib.optional withPython (lib.nameValuePair "python" wrappedPython))
+        (lib.optional withPerl (lib.nameValuePair "perl" wrappedPerl))
+      ]
+    );
+  };
+
+  meta = {
+    description = "System performance analysis toolkit";
+    mainProgram = "pcp";
+    homepage = "https://pcp.io";
+    changelog = "https://github.com/performancecopilot/pcp/blob/${finalAttrs.version}/CHANGELOG";
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ andre4ik3 ];
+  };
+})
diff --git a/pkgs/by-name/pc/pcp/patches/0001-Detect-NixOS-and-build-manpages-on-it.patch b/pkgs/by-name/pc/pcp/patches/0001-Detect-NixOS-and-build-manpages-on-it.patch
new file mode 100644
index 000000000000..d4014a994fcd
--- /dev/null
+++ b/pkgs/by-name/pc/pcp/patches/0001-Detect-NixOS-and-build-manpages-on-it.patch
@@ -0,0 +1,45 @@
+From e73d491b6d46bde9e8124e07fde3bd5d3457145a Mon Sep 17 00:00:00 2001
+From: andre4ik3 <andre4ik3@fastmail.com>
+Date: Wed, 4 Feb 2026 03:22:10 +0000
+Subject: [PATCH 1/8] Detect NixOS and build manpages on it
+
+---
+ configure.ac | 14 +++++++++++++-
+ 1 file changed, 13 insertions(+), 1 deletion(-)
+
+diff --git a/configure.ac b/configure.ac
+index 0a4283b9e1..987da3acc8 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -273,8 +273,16 @@ then
+     test -f /etc/gentoo-release && target_distro=gentoo
+     test -f /etc/mandriva-release && target_distro=mandriva
+     test -f /etc/arch-release && target_distro=arch
++    test -n "$NIX_STORE" && target_distro=nixos
+     CFLAGS="-fPIC -fno-strict-aliasing -D_GNU_SOURCE"; export CFLAGS
+-    pcp_platform_paths='/usr/bin/X11:/usr/local/bin'
++
++    if test $target_distro = nixos
++    then
++        pcp_platform_paths='/run/current-system/sw/bin'
++    else
++        pcp_platform_paths='/usr/bin/X11:/usr/local/bin'
++    fi
++
+     pcp_ps_all_flags=-efw
+ elif test $target_os = darwin
+ then
+@@ -3532,6 +3540,10 @@ else
+ 	have_manpages=true
+ 	have_gzipped_manpages=true
+ 	need_old_tbl_header=true
++    elif test $target_distro = nixos
++    then
++	have_manpages=true
++	have_gzipped_manpages=true
+     fi
+ fi
+ 
+-- 
+2.52.0
+
diff --git a/pkgs/by-name/pc/pcp/patches/0002-Move-pmlogctl-lockfile-to-run-pcp.patch b/pkgs/by-name/pc/pcp/patches/0002-Move-pmlogctl-lockfile-to-run-pcp.patch
new file mode 100644
index 000000000000..ebd25d7555c2
--- /dev/null
+++ b/pkgs/by-name/pc/pcp/patches/0002-Move-pmlogctl-lockfile-to-run-pcp.patch
@@ -0,0 +1,146 @@
+From 656dc378839aba8dfbd308196a281b11ad515195 Mon Sep 17 00:00:00 2001
+From: andre4ik3 <andre4ik3@fastmail.com>
+Date: Wed, 4 Feb 2026 03:22:10 +0000
+Subject: [PATCH 2/8] Move pmlogctl lockfile to /run/pcp
+
+---
+ src/ctl-tools/ctl-tools.sh | 46 +++++++++++++++++++-------------------
+ 1 file changed, 23 insertions(+), 23 deletions(-)
+
+diff --git a/src/ctl-tools/ctl-tools.sh b/src/ctl-tools/ctl-tools.sh
+index 742b5ef786..f8f8fa747e 100755
+--- a/src/ctl-tools/ctl-tools.sh
++++ b/src/ctl-tools/ctl-tools.sh
+@@ -76,30 +76,30 @@ _lock()
+ {
+     $SHOWME && return
+ 
+-    # can assume $__dir is writeable ... if we get this far we're running
++    # can assume $__lockfile is writeable ... if we get this far we're running
+     # as root ...
+     #
+-    __dir="$PCP_ETC_DIR/pcp/${IAM}"
++    __lockfile="$PCP_RUN_DIR/${IAM}.lock"
+     # demand mutual exclusion
+     #
+     rm -f $tmp/stamp $tmp/out
+     __delay=200		# 1/10 of a second, so max wait is 20 sec
+     while [ $__delay -gt 0 ]
+     do
+-	if pmlock -i "$$ $prog" -v "$__dir/lock" >>$tmp/out 2>&1
++	if pmlock -i "$$ $prog" -v "$__lockfile" >>$tmp/out 2>&1
+ 	then
+ 	    break
+ 	else
+ 	    [ -f $tmp/stamp ] || touch -t `pmdate -30M %Y%m%d%H%M` $tmp/stamp
+-	    find $tmp/stamp -newer "$__dir/lock" -print 2>/dev/null >$tmp/tmp
++	    find $tmp/stamp -newer "$__lockfile" -print 2>/dev/null >$tmp/tmp
+ 	    if [ -s $tmp/tmp ]
+ 	    then
+-		if [ -f "$__dir/lock" ]
++		if [ -f "$__lockfile" ]
+ 		then
+-		    _warning "removing lock file older than 30 minutes (PID `cat $__dir/lock`)"
+-		    LC_TIME=POSIX ls -l "$__dir/lock"
+-		    [ -s  "$__dir/lock" ] && cat "$__dir/lock"
+-		    rm -f "$__dir/lock"
++		    _warning "removing lock file older than 30 minutes (PID `cat $__lockfile`)"
++		    LC_TIME=POSIX ls -l "$__lockfile"
++		    [ -s  "$__lockfile" ] && cat "$__lockfile"
++		    rm -f "$__lockfile"
+ 		else
+ 		    # there is a small timing window here where pmlock
+ 		    # might fail, but the lock file has been removed by
+@@ -117,20 +117,20 @@ _lock()
+     then
+ 	# failed to gain mutex lock
+ 	#
+-	if [ -f "$__dir/lock" ]
++	if [ -f "$__lockfile" ]
+ 	then
+ 	    _warning "is another $prog job running concurrently?"
+-	    LC_TIME=POSIX ls -l "$__dir/lock"
+-	    [ -s "$__dir/lock" ] && cat "$__dir/lock"
++	    LC_TIME=POSIX ls -l "$__lockfile"
++	    [ -s "$__lockfile" ] && cat "$__lockfile"
+ 	else
+ 	    _error "`cat $tmp/out`"
+ 	fi
+-	_error "failed to acquire exclusive lock ($__dir/lock) ..."
++	_error "failed to acquire exclusive lock ($__lockfile) ..."
+ 	return 1
+     else
+ 	if $VERY_VERBOSE
+ 	then
+-	    echo >&2 "Lock acquired `cat $__dir/lock` `ls -l $__dir/lock`"
++	    echo >&2 "Lock acquired `cat $__lockfile` `ls -l $__lockfile`"
+ 	fi
+     fi
+ 
+@@ -140,10 +140,10 @@ _lock()
+ _unlock()
+ {
+     $SHOWME && return
+-    __dir="$PCP_ETC_DIR/pcp/${IAM}"
+-    if [ -f "$__dir/lock" ]
++    __lockfile="$PCP_RUN_DIR/${IAM}.lock"
++    if [ -f "$__lockfile" ]
+     then
+-	rm -f "$__dir/lock"
++	rm -f "$__lockfile"
+ 	$VERY_VERBOSE && echo >&2 "Lock released"
+     fi
+ }
+@@ -646,7 +646,7 @@ _get_pid()
+ 
+ # do what ${IAM}_check does to a control line in terms of variable
+ # expansion
+-# 
++#
+ _expand_control()
+ {
+     sed \
+@@ -1084,7 +1084,7 @@ found == 0 && $3 == "'"$host"'" && $6 == "'"$dir"'"	{ print NR >>"'$tmp/match'";
+ 		    printf >&2 "$fmt" "$host" "$archive" "$class" "$pid" "$state" "$ident"
+ 		    if [ "$state" = dead ]
+ 		    then
+-			_diagnose >&2 "$host" "$dir" 
++			_diagnose >&2 "$host" "$dir"
+ 		    fi
+ 		done
+ 	    else
+@@ -1097,7 +1097,7 @@ found == 0 && $3 == "'"$host"'" && $6 == "'"$dir"'"	{ print NR >>"'$tmp/match'";
+ 		    printf "$fmt" "$host" "$rules" "$evals" "$class" "$pid" "$state" "$ident"
+ 		    if [ "$state" = dead ]
+ 		    then
+-			_diagnose "$host" "$dir" 
++			_diagnose "$host" "$dir"
+ 		    fi
+ 		done
+ 	    fi
+@@ -1267,7 +1267,7 @@ _do_cond_create()
+ 	echo 0 >$tmp/condition-true
+ 	# if no -p, then we're going to use all the class policy files,
+ 	# unless none exist in which case we'll use the default policy.
+-	# 
++	#
+ 	# Need to ignore backup packaging files.
+ 	#
+ 	if [ "$__POLICY" = $tmp/policy ]
+@@ -1530,11 +1530,11 @@ _do_create()
+     do
+ 	if [ -n "$IDENT" ]
+ 	then
+-	    # -i from command line ... 
++	    # -i from command line ...
+ 	    #
+ 	    ident="$IDENT"
+ 	else
+-	    # -c from command line ... 
++	    # -c from command line ...
+ 	    #
+ 	    _get_policy_section "$POLICY" ident >$tmp/tmp
+ 	    if [ -s $tmp/tmp ]
+-- 
+2.52.0
+
diff --git a/pkgs/by-name/pc/pcp/patches/0003-Install-files-under-var-and-etc-in-out.patch b/pkgs/by-name/pc/pcp/patches/0003-Install-files-under-var-and-etc-in-out.patch
new file mode 100644
index 000000000000..f4cc9d2ec440
--- /dev/null
+++ b/pkgs/by-name/pc/pcp/patches/0003-Install-files-under-var-and-etc-in-out.patch
@@ -0,0 +1,109 @@
+From 2bc042d0f8ea4f5f197a822a2c1339756608e912 Mon Sep 17 00:00:00 2001
+From: andre4ik3 <andre4ik3@fastmail.com>
+Date: Wed, 4 Feb 2026 03:22:10 +0000
+Subject: [PATCH 3/8] Install files under `/var` and `/etc` in $out
+
+---
+ install-sh | 36 ++++++++++++++++++++++++++----------
+ 1 file changed, 26 insertions(+), 10 deletions(-)
+
+diff --git a/install-sh b/install-sh
+index 245792c141..fb1bf81ff7 100755
+--- a/install-sh
++++ b/install-sh
+@@ -96,6 +96,7 @@ _symlink()
+     __target="$1"
+     __symlink="$2"
+ 
++    __symlink=`_varcheck "$__symlink"`
+     $RM -f "$__symlink"
+     __dir=`dirname "$__symlink" | sed -e 's;//*;/;g'`
+     [ ! -d "$__dir" ] && mkdir -p "$__dir"
+@@ -127,6 +128,13 @@ _tmpfiles()
+     __target=`echo "$1" | sed -e "s;^$DIST_ROOT;;" -e 's;//*;/;g'`
+     __symlink=`echo "$2" | sed -e "s;^$DIST_ROOT;;" -e 's;//*;/;g'`
+ 
++    # Skip linking things inside the store -- they are already linked
++    echo "$__target" | grep ^$out >/dev/null 2>&1
++    if [ $? -eq 0 -a $CHECK = "true" ]
++    then
++        return
++    fi
++
+     __rel=`echo "$__symlink" | sed -e 's;^/;;'`	# remove leading slash
+     __dlist=`dirname "$__target" | sed -e 's;/; ;g'`
+     __tpath=""
+@@ -139,14 +147,20 @@ _tmpfiles()
+ 
+ _varcheck()
+ {
+-    __target=`echo "$1" | sed -e "s;^$DIST_ROOT;;"`
+-
+-    echo "$__target" | grep ^/var >/dev/null 2>&1
+-    if [ $? -eq 0 -a $CHECK = "true" ]
++    # Rewrite installing things in `/var` and `/etc` to be in `$out` -- only
++    # during installation (not at runtime)
++    echo "$1" | grep ^/var >/dev/null 2>&1
++    if [ $? -eq 0 ]
+     then
+-	echo "ERROR: attempted /var install below $__target"
+-	_usage
+-	exit 1
++	echo "$1" | sed -e "s;^/var;$out/var;"
++    else
++        echo "$1" | grep ^/etc >/dev/null 2>&1
++        if [ $? -eq 0 ]
++        then
++            echo "$1" | sed -e "s;^/etc;$out/etc;"
++        else
++            echo "$1"
++        fi
+     fi
+ }
+ 
+@@ -241,6 +255,7 @@ then
+     # first usage
+     #
+     $tflag && _usage
++    dir=`_varcheck "$dir"`
+     $MKDIR -p "$dir"
+     status=$?
+     if [ $status -eq 0 ]
+@@ -265,7 +280,7 @@ then
+     else
+ 	target=`echo "$DIST_ROOT/$1" | sed -e 's;//*;/;g'`
+     fi
+-    _varcheck "$target"
++    target=`_varcheck "$target"`
+     _symlink "$symlink" "$target"
+ else
+     list=""
+@@ -296,7 +311,7 @@ else
+ 		destfile="$destfile.exe"
+ 	    fi
+ 	fi
+-	_varcheck "$dir"
++	dir=`_varcheck "$dir"`
+ 	[ ! -d "$dir" ] && mkdir -p "$dir"
+ 	if [ -d "$dir/$destfile" ]
+ 	then
+@@ -338,6 +353,7 @@ else
+ 		list="$list $1"
+ 	    else
+ 		dir=`echo "$DIST_ROOT/$1" | sed -e 's;//*;/;g'`
++		dir=`_varcheck "$dir"`
+ 	    fi
+ 	    shift
+ 	done
+@@ -363,7 +379,7 @@ else
+ 		fi
+ 	    fi
+ 
+-	    _varcheck "$dir"
++	    dir=`_varcheck "$dir"`
+ 	    [ ! -d "$dir" ] && mkdir -p "$dir"
+ 	    $RM -f "$dir/$f"
+ 	    $CP "$f" "$dir/$f"
+-- 
+2.52.0
+
diff --git a/pkgs/by-name/pc/pcp/patches/0004-Replace-find_library-with-variables-for-library-path.patch b/pkgs/by-name/pc/pcp/patches/0004-Replace-find_library-with-variables-for-library-path.patch
new file mode 100644
index 000000000000..b27d97efd5d2
--- /dev/null
+++ b/pkgs/by-name/pc/pcp/patches/0004-Replace-find_library-with-variables-for-library-path.patch
@@ -0,0 +1,111 @@
+From f4b0ed0f2a45ae98645ba4f5fb5208568129a9fe Mon Sep 17 00:00:00 2001
+From: andre4ik3 <andre4ik3@fastmail.com>
+Date: Wed, 4 Feb 2026 03:22:11 +0000
+Subject: [PATCH 4/8] Replace `find_library` with variables for library paths
+
+---
+ src/python/pcp/mmv.py   | 2 +-
+ src/python/pcp/pmapi.py | 6 ++----
+ src/python/pcp/pmda.py  | 3 +--
+ src/python/pcp/pmgui.py | 5 ++---
+ src/python/pcp/pmi.py   | 3 +--
+ 5 files changed, 7 insertions(+), 12 deletions(-)
+
+diff --git a/src/python/pcp/mmv.py b/src/python/pcp/mmv.py
+index 57bb7e2292..0d76a37176 100644
+--- a/src/python/pcp/mmv.py
++++ b/src/python/pcp/mmv.py
+@@ -78,7 +78,7 @@ from ctypes import Structure, POINTER
+ from ctypes import c_int, c_uint, c_long, c_char, c_char_p, c_double, c_void_p
+ 
+ # Performance Co-Pilot MMV library (C)
+-LIBPCP_MMV = ctypes.CDLL(ctypes.util.find_library("pcp_mmv"))
++LIBPCP_MMV = ctypes.CDLL("@pcp_mmv@")
+ 
+ ##############################################################################
+ #
+diff --git a/src/python/pcp/pmapi.py b/src/python/pcp/pmapi.py
+index 0d98a12121..c9955487de 100644
+--- a/src/python/pcp/pmapi.py
++++ b/src/python/pcp/pmapi.py
+@@ -109,16 +109,14 @@ from ctypes import c_char, c_int, c_uint, c_long, c_char_p, c_void_p
+ from ctypes import c_float, c_double, c_int32, c_uint32, c_int64, c_uint64
+ from ctypes import CDLL, POINTER, CFUNCTYPE, Structure, Union
+ from ctypes import addressof, pointer, sizeof, cast, byref
+-from ctypes.util import find_library
+ 
+ 
+ ##############################################################################
+ #
+ # dynamic library loads
+ #
+-LIBPCP = CDLL(find_library("pcp"))
+-libc_name = "c" if sys.platform != "win32" else "msvcrt"
+-LIBC = CDLL(find_library(libc_name))
++LIBPCP = CDLL("@pcp@")
++LIBC = CDLL("@c@")
+ 
+ 
+ ##############################################################################
+diff --git a/src/python/pcp/pmda.py b/src/python/pcp/pmda.py
+index 70b5a23a83..a094896ffe 100644
+--- a/src/python/pcp/pmda.py
++++ b/src/python/pcp/pmda.py
+@@ -28,12 +28,11 @@ import cpmda
+ from pcp.pmapi import pmContext as PCP
+ from pcp.pmapi import pmInDom, pmDesc, pmUnits, pmErr, pmLabelSet
+ 
+-from ctypes.util import find_library
+ from ctypes import CDLL, c_int, c_long, c_char_p, c_void_p
+ from ctypes import addressof, byref, POINTER, Structure
+ 
+ ## Performance Co-Pilot PMDA library (C)
+-LIBPCP_PMDA = CDLL(find_library("pcp_pmda"))
++LIBPCP_PMDA = CDLL("@pcp_pmda@")
+ 
+ 
+ ###
+diff --git a/src/python/pcp/pmgui.py b/src/python/pcp/pmgui.py
+index c4f58ed0f1..0c0bd7b56d 100644
+--- a/src/python/pcp/pmgui.py
++++ b/src/python/pcp/pmgui.py
+@@ -30,7 +30,6 @@ from cpmapi import PM_ERR_IPC
+ # for interfacing with libpcp - the client-side C API
+ from ctypes import CDLL, Structure, POINTER, cast, byref
+ from ctypes import c_void_p, c_char_p, c_int, c_long
+-from ctypes.util import find_library
+ 
+ 
+ ##############################################################################
+@@ -38,8 +37,8 @@ from ctypes.util import find_library
+ # dynamic library loads
+ #
+ 
+-LIBPCP_GUI = CDLL(find_library("pcp_gui"))
+-LIBC = CDLL(find_library("c"))
++LIBPCP_GUI = CDLL("@pcp_gui@")
++LIBC = CDLL("@c@")
+ 
+ 
+ ##############################################################################
+diff --git a/src/python/pcp/pmi.py b/src/python/pcp/pmi.py
+index 7b884c6e50..2ce358430e 100644
+--- a/src/python/pcp/pmi.py
++++ b/src/python/pcp/pmi.py
+@@ -52,12 +52,11 @@ from pcp.pmapi import pmID, pmInDom, pmUnits, pmResult, pmResult_v2
+ from cpmi import pmiErrSymDict, PMI_MAXERRMSGLEN
+ from ctypes import c_int, c_uint, c_longlong, c_char_p
+ from ctypes import cast, create_string_buffer, POINTER, CDLL
+-from ctypes.util import find_library
+ from datetime import datetime, timedelta, tzinfo
+ from math import modf
+ 
+ # Performance Co-Pilot PMI library (C)
+-LIBPCP_IMPORT = CDLL(find_library("pcp_import"))
++LIBPCP_IMPORT = CDLL("@pcp_import@")
+ 
+ ##
+ # PMI Log Import Services
+-- 
+2.52.0
+
diff --git a/pkgs/by-name/pc/pcp/patches/0005-Find-SoQt-using-pkg-config.patch b/pkgs/by-name/pc/pcp/patches/0005-Find-SoQt-using-pkg-config.patch
new file mode 100644
index 000000000000..bfd7b5c78301
--- /dev/null
+++ b/pkgs/by-name/pc/pcp/patches/0005-Find-SoQt-using-pkg-config.patch
@@ -0,0 +1,39 @@
+From 0c7828dbf0e308e59fecded9fa7336fb65e24366 Mon Sep 17 00:00:00 2001
+From: andre4ik3 <andre4ik3@fastmail.com>
+Date: Wed, 4 Feb 2026 03:22:11 +0000
+Subject: [PATCH 5/8] Find SoQt using pkg-config
+
+---
+ configure.ac | 14 ++++++++++----
+ 1 file changed, 10 insertions(+), 4 deletions(-)
+
+diff --git a/configure.ac b/configure.ac
+index 987da3acc8..80961b358a 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -1662,12 +1662,18 @@ AC_SUBST(qmake)
+ 
+ enable_qt3d=false
+ AS_IF([test "x$do_qt3d" != "xno"], [
+-    if test -f /usr/include/Coin3/Inventor/Qt/SoQt.h -o -f /usr/include/Inventor/Qt/SoQt.h
++    PKG_CHECK_MODULES([SOQT], [SoQt], [enable_qt3d=$enable_qt], [enable_qt3d=false])
++
++    if test "$enable_qt3d" = "true"
+     then
+-	enable_qt3d=$enable_qt
+-    elif test x"$do_qt3d" = x"yes"
++        AC_SUBST(SOQT_CFLAGS)
++        AC_SUBST(SOQT_LIBS)
++	AC_DEFINE(HAVE_QT3D, [1], [3D scene graph API])
++    fi
++
++    if test "$do_qt3d" != "check" -a "$enable_qt3d" != "true"
+     then
+-	AC_MSG_ERROR([cannot enable support for 3D scene graph API])
++        AC_MSG_ERROR([cannot enable support for 3D scene graph API])
+     fi
+ ])
+ AC_SUBST(enable_qt3d)
+-- 
+2.52.0
+
diff --git a/pkgs/by-name/pc/pcp/patches/0006-pmview-install-desktop-files.patch b/pkgs/by-name/pc/pcp/patches/0006-pmview-install-desktop-files.patch
new file mode 100644
index 000000000000..071f2a95f002
--- /dev/null
+++ b/pkgs/by-name/pc/pcp/patches/0006-pmview-install-desktop-files.patch
@@ -0,0 +1,28 @@
+From 930e99cc8d8ec7d04cf8312fffeafb287c005c50 Mon Sep 17 00:00:00 2001
+From: andre4ik3 <andre4ik3@fastmail.com>
+Date: Wed, 4 Feb 2026 03:22:11 +0000
+Subject: [PATCH 6/8] pmview: install desktop files
+
+---
+ src/pmview/GNUmakefile | 5 -----
+ 1 file changed, 5 deletions(-)
+
+diff --git a/src/pmview/GNUmakefile b/src/pmview/GNUmakefile
+index f9412f7cb4..220c44c618 100644
+--- a/src/pmview/GNUmakefile
++++ b/src/pmview/GNUmakefile
+@@ -66,11 +66,6 @@ $(XMLFILE): $(XMLFILE).in
+ 
+ install: default $(SUBDIRS)
+ 	$(SUBDIRS_MAKERULE)
+-	$(INSTALL) -m 755 $(BINARY) $(PCP_BIN_DIR)/$(COMMAND)
+-
+-# skip this stuff for the moment
+-futures: default
+-	$(SUBDIRS_MAKERULE)
+ ifeq ($(WINDOW),win)
+ 	$(INSTALL) -m 755 $(BINARY) $(PCP_BIN_DIR)/$(COMMAND)
+ endif
+-- 
+2.52.0
+
diff --git a/pkgs/by-name/pc/pcp/patches/0007-Handle-modern-macOS.patch b/pkgs/by-name/pc/pcp/patches/0007-Handle-modern-macOS.patch
new file mode 100644
index 000000000000..049d61cc611d
--- /dev/null
+++ b/pkgs/by-name/pc/pcp/patches/0007-Handle-modern-macOS.patch
@@ -0,0 +1,35 @@
+From fb8a74347740b38cc81d4601932f98bdecfb5ed9 Mon Sep 17 00:00:00 2001
+From: andre4ik3 <andre4ik3@fastmail.com>
+Date: Wed, 4 Feb 2026 03:22:12 +0000
+Subject: [PATCH 7/8] Handle modern macOS
+
+---
+ src/pmdas/pmcd/src/objstyle | 12 ++++++++++++
+ 1 file changed, 12 insertions(+)
+
+diff --git a/src/pmdas/pmcd/src/objstyle b/src/pmdas/pmcd/src/objstyle
+index 32ef783786..3537b4aada 100755
+--- a/src/pmdas/pmcd/src/objstyle
++++ b/src/pmdas/pmcd/src/objstyle
+@@ -61,6 +61,18 @@ done
+ # dummy.o: ELF 64-bit LSB relocatable, IA-64 (Intel 64 bit architecture), version 1 (SYSV), not stripped
+ #
+ 
++# Handle modern macOS
++# dummy.o: Mach-O 64-bit arm64 object, flags:<|SUBSECTIONS_VIA_SYMBOLS>
++if [ "$(uname -s)" = "Darwin" ]; then
++  if [ "$(arch)" = "arm64" ]; then
++    echo "arm64+x86_64"
++  else
++    arch | sed "s/x86-64/x86_64/"
++  fi
++  rm -f dummy.[co]
++  exit
++fi
++
+ if [ -n "$magic" ]
+ then
+     file -m $magic dummy.o
+-- 
+2.52.0
+
diff --git a/pkgs/by-name/pc/pcp/patches/0008-Install-macOS-applications-to-bin-dir.patch b/pkgs/by-name/pc/pcp/patches/0008-Install-macOS-applications-to-bin-dir.patch
new file mode 100644
index 000000000000..0f48f90426c6
--- /dev/null
+++ b/pkgs/by-name/pc/pcp/patches/0008-Install-macOS-applications-to-bin-dir.patch
@@ -0,0 +1,81 @@
+From 15db7f3198b15884a4b144768e3e0eb916162f6f Mon Sep 17 00:00:00 2001
+From: andre4ik3 <andre4ik3@fastmail.com>
+Date: Wed, 4 Feb 2026 03:22:12 +0000
+Subject: [PATCH 8/8] Install macOS applications to bin dir
+
+---
+ src/pmchart/GNUmakefile   | 2 +-
+ src/pmgadgets/GNUmakefile | 2 +-
+ src/pmquery/GNUmakefile   | 2 +-
+ src/pmtime/GNUmakefile    | 2 +-
+ src/pmview/GNUmakefile    | 2 +-
+ 5 files changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/src/pmchart/GNUmakefile b/src/pmchart/GNUmakefile
+index 529d8640b0..3312f45e70 100644
+--- a/src/pmchart/GNUmakefile
++++ b/src/pmchart/GNUmakefile
+@@ -37,7 +37,7 @@ build-me:: $(SUBDIRS)
+ 	$(SUBDIRS_MAKERULE)
+ 
+ ifeq ($(WINDOW),mac)
+-PKG_MAC_DIR = /usr/local/Cellar/pcp/$(PACKAGE_VERSION)/$(COMMAND).app/Contents
++PKG_MAC_DIR = $(PCP_BIN_DIR)/../Applications/$(COMMAND).app/Contents
+ wrappers: $(WRAPPER) $(XMLFILE)
+ else
+ wrappers:
+diff --git a/src/pmgadgets/GNUmakefile b/src/pmgadgets/GNUmakefile
+index 2bbb62dd8e..2d8d21966c 100644
+--- a/src/pmgadgets/GNUmakefile
++++ b/src/pmgadgets/GNUmakefile
+@@ -25,7 +25,7 @@ build-me:: $(SUBDIRS)
+ 	$(SUBDIRS_MAKERULE)
+ 
+ ifeq ($(WINDOW),mac)
+-PKG_MAC_DIR = /Library/PCP/$(COMMAND).app/Contents
++PKG_MAC_DIR = $(PCP_BIN_DIR)/../Applications/$(COMMAND).app/Contents
+ PKG_SUB_DIR = $(PKG_MAC_DIR)/MacOS
+ wrappers: $(WRAPPER) $(SCRIPTS)
+ else
+diff --git a/src/pmquery/GNUmakefile b/src/pmquery/GNUmakefile
+index d5a316682b..63a5519a90 100644
+--- a/src/pmquery/GNUmakefile
++++ b/src/pmquery/GNUmakefile
+@@ -24,7 +24,7 @@ build-me:: images wrappers
+ 	$(LNMAKE)
+ 
+ ifeq ($(WINDOW),mac)
+-PKG_MAC_DIR = /usr/local/Cellar/pcp/$(PACKAGE_VERSION)/$(COMMAND).app/Contents
++PKG_MAC_DIR = $(PCP_BIN_DIR)/../Applications/$(COMMAND).app/Contents
+ PKG_SUB_DIR = $(PKG_MAC_DIR)/MacOS
+ wrappers: $(WRAPPER) $(SCRIPTS) $(XMLFILE)
+ else
+diff --git a/src/pmtime/GNUmakefile b/src/pmtime/GNUmakefile
+index 8287e3be7f..264299fd22 100644
+--- a/src/pmtime/GNUmakefile
++++ b/src/pmtime/GNUmakefile
+@@ -26,7 +26,7 @@ build-me: images wrappers
+ 	$(LNMAKE)
+ 
+ ifeq ($(WINDOW),mac)
+-PKG_MAC_DIR = /usr/local/Cellar/pcp/$(PACKAGE_VERSION)/$(COMMAND).app/Contents
++PKG_MAC_DIR = $(PCP_BIN_DIR)/../Applications/$(COMMAND).app/Contents
+ wrappers: $(WRAPPER) $(XMLFILE)
+ else
+ wrappers:
+diff --git a/src/pmview/GNUmakefile b/src/pmview/GNUmakefile
+index 220c44c618..3323699803 100644
+--- a/src/pmview/GNUmakefile
++++ b/src/pmview/GNUmakefile
+@@ -53,7 +53,7 @@ lex.o:	gram.h
+ 
+ ifeq ($(WINDOW),mac)
+ MACBUILD = $(COMMAND).app/Contents
+-PKG_MAC_DIR = /usr/local/Cellar/pcp/$(PACKAGE_VERSION)/$(COMMAND).app/Contents
++PKG_MAC_DIR = $(PCP_BIN_DIR)/../Applications/$(COMMAND).app/Contents
+ wrappers: $(WRAPPER)
+ else
+ wrappers:
+-- 
+2.52.0
+
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 309fcbee2c81..c06450aa1561 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1395,7 +1395,6 @@ mapAliases {
   patchelfStable = throw "'patchelfStable' has been renamed to/replaced by 'patchelf'"; # Converted to throw 2025-10-27
   path-of-building = lib.warnOnInstantiate "'path-of-building' has been replaced by 'rusty-path-of-building'" rusty-path-of-building; # Added 2025-10-30
   paup = throw "'paup' has been renamed to/replaced by 'paup-cli'"; # Converted to throw 2025-10-27
-  pcp = throw "'pcp' has been removed because the upstream repo was archived and it hasn't been updated since 2021"; # Added 2025-09-23
   pcre16 = throw "'pcre16' has been removed because it is obsolete. Consider migrating to 'pcre2' instead."; # Added 2025-05-29
   pcsctools = throw "'pcsctools' has been renamed to/replaced by 'pcsc-tools'"; # Converted to throw 2025-10-27
   pdf2djvu = throw "pdf2djvu has been removed because it was broken and archived upstream"; # added 2025-12-06
