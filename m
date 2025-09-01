From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] perf: extract from linuxPackages; deduplicate
Date: Mon, 01 Sep 2025 15:11:06 +0000
Message-ID: <439229.patch.8b2610a9ee7d@nixpkgs.nixlore.dev>
In-Reply-To: <439229@nixpkgs.nixlore.dev>
References: <439229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439229/commits/8b2610a9ee7dfc6565d1ed466a2d14983394f5a4
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no reason for us to be packaging old versions of perf.  You
don't need to match it with a kernel version.  Let's build it from the
latest kernel sources, so it'll get kept up to date.
---
 pkgs/by-name/ho/hotspot/package.nix           |   4 +-
 pkgs/by-name/pe/perf/package.nix              | 175 +++++++++++++++
 .../os-specific/linux/kernel/perf/default.nix | 211 ------------------
 .../linux/kernel/perf/fix-dmesg-path.diff     |  11 -
 pkgs/top-level/all-packages.nix               |   5 -
 pkgs/top-level/linux-kernels.nix              |   3 +-
 6 files changed, 178 insertions(+), 231 deletions(-)
 create mode 100644 pkgs/by-name/pe/perf/package.nix
 delete mode 100644 pkgs/os-specific/linux/kernel/perf/default.nix
 delete mode 100644 pkgs/os-specific/linux/kernel/perf/fix-dmesg-path.diff

diff --git a/pkgs/by-name/ho/hotspot/package.nix b/pkgs/by-name/ho/hotspot/package.nix
index c58566cd3ae9..3c96d445611e 100644
--- a/pkgs/by-name/ho/hotspot/package.nix
+++ b/pkgs/by-name/ho/hotspot/package.nix
@@ -10,7 +10,7 @@
   kddockwidgets,
   kdePackages,
   libelf,
-  linuxPackages,
+  perf,
   qt6,
   rustc-demangle,
   zstd,
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
   qtWrapperArgs = [
     "--suffix PATH : ${
       lib.makeBinPath [
-        linuxPackages.perf
+        perf
         binutils
       ]
     }"
diff --git a/pkgs/by-name/pe/perf/package.nix b/pkgs/by-name/pe/perf/package.nix
new file mode 100644
index 000000000000..5dfcad3dd75b
--- /dev/null
+++ b/pkgs/by-name/pe/perf/package.nix
@@ -0,0 +1,175 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  linux_latest,
+  elfutils,
+  python3,
+  newt,
+  slang,
+  asciidoc,
+  xmlto,
+  makeWrapper,
+  docbook_xsl,
+  docbook_xml_dtd_45,
+  libxslt,
+  flex,
+  bison,
+  pkg-config,
+  libunwind,
+  binutils-unwrapped,
+  libiberty,
+  audit,
+  libbfd,
+  libopcodes,
+  libpfm,
+  libtraceevent,
+  openssl,
+  systemtap-unwrapped,
+  numactl,
+  zlib,
+  babeltrace,
+  withGtk ? false,
+  gtk2,
+  withZstd ? true,
+  zstd,
+  withLibcap ? true,
+  libcap,
+  buildPackages,
+}:
+let
+  d3-flame-graph-templates = stdenv.mkDerivation rec {
+    pname = "d3-flame-graph-templates";
+    version = "4.1.3";
+
+    src = fetchurl {
+      url = "https://registry.npmjs.org/d3-flame-graph/-/d3-flame-graph-${version}.tgz";
+      sha256 = "sha256-W5/Vh5jarXUV224aIiTB2TnBFYT3naEIcG2945QjY8Q=";
+    };
+
+    installPhase = ''
+      install -D -m 0755 -t $out/share/d3-flame-graph/ ./dist/templates/*
+    '';
+  };
+in
+
+stdenv.mkDerivation {
+  pname = "perf-linux";
+  inherit (linux_latest) version src;
+
+  strictDeps = true;
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
+  postPatch = ''
+    # Linux scripts
+    patchShebangs scripts
+    patchShebangs tools/perf/check-headers.sh
+    # perf-specific scripts
+    patchShebangs tools/perf/pmu-events
+    cd tools/perf
+
+    for x in util/build-id.c util/dso.c; do
+      substituteInPlace $x --replace /usr/lib/debug /run/current-system/sw/lib/debug
+    done
+
+    substituteInPlace scripts/python/flamegraph.py \
+      --replace "/usr/share/d3-flame-graph/d3-flamegraph-base.html" \
+      "${d3-flame-graph-templates}/share/d3-flame-graph/d3-flamegraph-base.html"
+
+    patchShebangs pmu-events/jevents.py
+  '';
+
+  makeFlags = [
+    "prefix=$(out)"
+    "WERROR=0"
+    "ASCIIDOC8=1"
+    "ARCH=${stdenv.hostPlatform.linuxArch}"
+    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+  ]
+  ++ lib.optional (!withGtk) "NO_GTK2=1"
+  ++ lib.optional (!withZstd) "NO_LIBZSTD=1"
+  ++ lib.optional (!withLibcap) "NO_LIBCAP=1";
+
+  hardeningDisable = [ "format" ];
+
+  # perf refers both to newt and slang
+  nativeBuildInputs = [
+    asciidoc
+    xmlto
+    docbook_xsl
+    docbook_xml_dtd_45
+    libxslt
+    flex
+    bison
+    libiberty
+    audit
+    makeWrapper
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    elfutils
+    newt
+    slang
+    libtraceevent
+    libunwind
+    zlib
+    openssl
+    numactl
+    python3
+    babeltrace
+    libbfd
+    libopcodes
+    libpfm
+    python3.pkgs.setuptools
+  ]
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform systemtap-unwrapped) systemtap-unwrapped
+  ++ lib.optional withGtk gtk2
+  ++ lib.optional withZstd zstd
+  ++ lib.optional withLibcap libcap;
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=cpp"
+    "-Wno-error=bool-compare"
+    "-Wno-error=deprecated-declarations"
+    "-Wno-error=stringop-truncation"
+  ];
+
+  doCheck = false; # requires "sparse"
+
+  installTargets = [
+    "install-tools" # don't install tests, as those depend on perl
+    "install-man"
+  ];
+
+  # TODO: Add completions based on perf-completion.sh
+  postInstall = ''
+    # Same as perf. Remove.
+    rm -f $out/bin/trace
+  '';
+
+  separateDebugInfo = true;
+
+  preFixup = ''
+    # Pull in 'objdump' into PATH to make annotations work.
+    # The embedded Python interpreter will search PATH to calculate the Python path configuration(Should be fixed by upstream).
+    # Add python.interpreter to PATH for now.
+    wrapProgram $out/bin/perf \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          binutils-unwrapped
+          python3
+        ]
+      }
+  '';
+
+  meta = with lib; {
+    homepage = "https://perf.wiki.kernel.org/";
+    description = "Linux tools to profile with performance counters";
+    mainProgram = "perf";
+    maintainers = with maintainers; [ tobim ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/os-specific/linux/kernel/perf/default.nix b/pkgs/os-specific/linux/kernel/perf/default.nix
deleted file mode 100644
index e5743bc6b4eb..000000000000
--- a/pkgs/os-specific/linux/kernel/perf/default.nix
+++ /dev/null
@@ -1,211 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  kernel,
-  elfutils,
-  python3,
-  newt,
-  slang,
-  asciidoc,
-  xmlto,
-  makeWrapper,
-  docbook_xsl,
-  docbook_xml_dtd_45,
-  libxslt,
-  flex,
-  bison,
-  pkg-config,
-  libunwind,
-  binutils-unwrapped,
-  libiberty,
-  audit,
-  libbfd,
-  libbfd_2_38,
-  libopcodes,
-  libopcodes_2_38,
-  libpfm,
-  libtraceevent,
-  openssl,
-  systemtap-unwrapped,
-  numactl,
-  zlib,
-  babeltrace,
-  withGtk ? false,
-  gtk2,
-  withZstd ? true,
-  zstd,
-  withLibcap ? true,
-  libcap,
-  buildPackages,
-}:
-let
-  d3-flame-graph-templates = stdenv.mkDerivation rec {
-    pname = "d3-flame-graph-templates";
-    version = "4.1.3";
-
-    src = fetchurl {
-      url = "https://registry.npmjs.org/d3-flame-graph/-/d3-flame-graph-${version}.tgz";
-      sha256 = "sha256-W5/Vh5jarXUV224aIiTB2TnBFYT3naEIcG2945QjY8Q=";
-    };
-
-    installPhase = ''
-      install -D -m 0755 -t $out/share/d3-flame-graph/ ./dist/templates/*
-    '';
-  };
-in
-
-stdenv.mkDerivation {
-  pname = "perf-linux";
-  inherit (kernel) version src;
-
-  strictDeps = true;
-
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-
-  patches =
-    lib.optionals (lib.versionAtLeast kernel.version "5.10" && lib.versionOlder kernel.version "6.13")
-      [
-        # fix wrong path to dmesg
-        ./fix-dmesg-path.diff
-      ];
-
-  postPatch = ''
-    # Linux scripts
-    patchShebangs scripts
-    patchShebangs tools/perf/check-headers.sh
-  ''
-  + lib.optionalString (lib.versionAtLeast kernel.version "6.3") ''
-    # perf-specific scripts
-    patchShebangs tools/perf/pmu-events
-  ''
-  + ''
-    cd tools/perf
-
-    for x in util/build-id.c util/dso.c; do
-      substituteInPlace $x --replace /usr/lib/debug /run/current-system/sw/lib/debug
-    done
-
-  ''
-  + lib.optionalString (lib.versionAtLeast kernel.version "5.8") ''
-    substituteInPlace scripts/python/flamegraph.py \
-      --replace "/usr/share/d3-flame-graph/d3-flamegraph-base.html" \
-      "${d3-flame-graph-templates}/share/d3-flame-graph/d3-flamegraph-base.html"
-
-  ''
-  + lib.optionalString (lib.versionAtLeast kernel.version "6.0") ''
-    patchShebangs pmu-events/jevents.py
-  '';
-
-  makeFlags = [
-    "prefix=$(out)"
-    "WERROR=0"
-    "ASCIIDOC8=1"
-    "ARCH=${stdenv.hostPlatform.linuxArch}"
-    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
-  ]
-  ++ lib.optional (!withGtk) "NO_GTK2=1"
-  ++ lib.optional (!withZstd) "NO_LIBZSTD=1"
-  ++ lib.optional (!withLibcap) "NO_LIBCAP=1";
-
-  hardeningDisable = [ "format" ];
-
-  # perf refers both to newt and slang
-  nativeBuildInputs = [
-    asciidoc
-    xmlto
-    docbook_xsl
-    docbook_xml_dtd_45
-    libxslt
-    flex
-    bison
-    libiberty
-    audit
-    makeWrapper
-    pkg-config
-    python3
-  ];
-
-  buildInputs = [
-    elfutils
-    newt
-    slang
-    libtraceevent
-    libunwind
-    zlib
-    openssl
-    numactl
-    python3
-    babeltrace
-  ]
-  ++ (
-    if (lib.versionAtLeast kernel.version "5.19") then
-      [
-        libbfd
-        libopcodes
-      ]
-    else
-      [
-        libbfd_2_38
-        libopcodes_2_38
-      ]
-  )
-  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform systemtap-unwrapped) systemtap-unwrapped
-  ++ lib.optional withGtk gtk2
-  ++ lib.optional withZstd zstd
-  ++ lib.optional withLibcap libcap
-  ++ lib.optional (lib.versionAtLeast kernel.version "5.8") libpfm
-  ++ lib.optional (lib.versionAtLeast kernel.version "6.0") python3.pkgs.setuptools
-  # Python 3.12 no longer includes distutils, not needed for 6.0 and newer.
-  ++
-    lib.optional
-      (!(lib.versionAtLeast kernel.version "6.0") && lib.versionAtLeast python3.version "3.12")
-      [
-        python3.pkgs.distutils
-        python3.pkgs.packaging
-      ];
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=cpp"
-    "-Wno-error=bool-compare"
-    "-Wno-error=deprecated-declarations"
-    "-Wno-error=stringop-truncation"
-  ];
-
-  doCheck = false; # requires "sparse"
-
-  installTargets = [
-    "install-tools" # don't install tests, as those depend on perl
-    "install-man"
-  ];
-
-  # TODO: Add completions based on perf-completion.sh
-  postInstall = ''
-    # Same as perf. Remove.
-    rm -f $out/bin/trace
-  '';
-
-  separateDebugInfo = true;
-
-  preFixup = ''
-    # Pull in 'objdump' into PATH to make annotations work.
-    # The embedded Python interpreter will search PATH to calculate the Python path configuration(Should be fixed by upstream).
-    # Add python.interpreter to PATH for now.
-    wrapProgram $out/bin/perf \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          binutils-unwrapped
-          python3
-        ]
-      }
-  '';
-
-  meta = with lib; {
-    homepage = "https://perf.wiki.kernel.org/";
-    description = "Linux tools to profile with performance counters";
-    mainProgram = "perf";
-    maintainers = with maintainers; [ tobim ];
-    platforms = platforms.linux;
-    broken = kernel.kernelOlder "5";
-  };
-}
diff --git a/pkgs/os-specific/linux/kernel/perf/fix-dmesg-path.diff b/pkgs/os-specific/linux/kernel/perf/fix-dmesg-path.diff
deleted file mode 100644
index 0bc3300a2eaf..000000000000
--- a/pkgs/os-specific/linux/kernel/perf/fix-dmesg-path.diff
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/tools/perf/util/evsel.c	2023-10-20 15:50:53.011023294 +0200
-+++ b/tools/perf/util/evsel.c	2023-10-20 15:51:03.205997633 +0200
-@@ -3076,7 +3076,7 @@
- 
- 	return scnprintf(msg, size,
- 	"The sys_perf_event_open() syscall returned with %d (%s) for event (%s).\n"
--	"/bin/dmesg | grep -i perf may provide additional information.\n",
-+	"\"dmesg | grep -i perf\" may provide additional information.\n",
- 			 err, str_error_r(err, sbuf, sizeof(sbuf)), evsel__name(evsel));
- }
- 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 71847f21ff66..de8710a06189 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5683,10 +5683,6 @@ with pkgs;
     );
   buildRustCrateHelpers = callPackage ../build-support/rust/build-rust-crate/helpers.nix { };
 
-  cargo-flamegraph = callPackage ../by-name/ca/cargo-flamegraph/package.nix {
-    inherit (linuxPackages) perf;
-  };
-
   defaultCrateOverrides = callPackage ../build-support/rust/default-crate-overrides.nix { };
 
   inherit (callPackages ../development/tools/rust/cargo-pgrx { })
@@ -7126,7 +7122,6 @@ with pkgs;
   pycritty = with python3Packages; toPythonApplication pycritty;
 
   qtcreator = qt6Packages.callPackage ../development/tools/qtcreator {
-    inherit (linuxPackages) perf;
     llvmPackages = llvmPackages_21;
     stdenv = llvmPackages_21.stdenv;
   };
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 26829450d243..65442b19ceec 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -584,8 +584,6 @@ in
 
         netatop = callPackage ../os-specific/linux/netatop { };
 
-        perf = callPackage ../os-specific/linux/kernel/perf { };
-
         prl-tools = callPackage ../os-specific/linux/prl-tools { };
 
         isgx = callPackage ../os-specific/linux/isgx { };
@@ -714,6 +712,7 @@ in
         xmm7360-pci = throw "Support for the XMM7360 WWAN card was added to the iosm kmod in mainline kernel version 5.18";
         amdgpu-pro = throw "amdgpu-pro was removed due to lack of maintenance"; # Added 2024-06-16
         kvdo = throw "kvdo was removed, because it was added to mainline in kernel version 6.9"; # Added 2024-07-08
+        perf = lib.warnOnInstantiate "linuxPackages.perf is now perf" pkgs.perf; # Added 2025-08-28
         system76-power = lib.warnOnInstantiate "kernelPackages.system76-power is now pkgs.system76-power" pkgs.system76-power; # Added 2024-10-16
         system76-scheduler = lib.warnOnInstantiate "kernelPackages.system76-scheduler is now pkgs.system76-scheduler" pkgs.system76-scheduler; # Added 2024-10-16
         tuxedo-keyboard = self.tuxedo-drivers; # Added 2024-09-28
