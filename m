From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drbd: migrate to by-name
Date: Tue, 21 Apr 2026 14:31:16 +0000
Message-ID: <512105.patch.cdb15d6b9f1a@nixpkgs.nixlore.dev>
In-Reply-To: <512105@nixpkgs.nixlore.dev>
References: <512105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512105/commits/cdb15d6b9f1a7614feec27f847e5a93eb1c2c247
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linuxPackages.drbd: migrate to by-name
---
 pkgs/by-name/dr/drbd/driver.nix        |  61 +++++++++++
 pkgs/by-name/dr/drbd/package.nix       | 140 +++++++++++++++++++++++++
 pkgs/os-specific/linux/drbd/driver.nix |  61 -----------
 pkgs/os-specific/linux/drbd/utils.nix  | 140 -------------------------
 pkgs/top-level/all-packages.nix        |   2 -
 pkgs/top-level/linux-kernels.nix       |   2 +-
 6 files changed, 202 insertions(+), 204 deletions(-)
 create mode 100644 pkgs/by-name/dr/drbd/driver.nix
 create mode 100644 pkgs/by-name/dr/drbd/package.nix
 delete mode 100644 pkgs/os-specific/linux/drbd/driver.nix
 delete mode 100644 pkgs/os-specific/linux/drbd/utils.nix

diff --git a/pkgs/by-name/dr/drbd/driver.nix b/pkgs/by-name/dr/drbd/driver.nix
new file mode 100644
index 000000000000..612dfc0c4fa2
--- /dev/null
+++ b/pkgs/by-name/dr/drbd/driver.nix
@@ -0,0 +1,61 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  kernel,
+  kernelModuleMakeFlags,
+  nixosTests,
+  flex,
+  coccinelle,
+  python3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "drbd";
+  version = "9.2.16";
+
+  src = fetchurl {
+    url = "https://pkg.linbit.com//downloads/drbd/9/drbd-${finalAttrs.version}.tar.gz";
+    hash = "sha256-2ff9XtSlUnJG5y6qrRYGTgQiZdEnzywKaKR96ItF8Zw=";
+  };
+
+  hardeningDisable = [ "pic" ];
+
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [
+    flex
+    coccinelle
+    python3
+  ];
+
+  enableParallelBuilding = true;
+
+  makeFlags = kernelModuleMakeFlags ++ [
+    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "KVER=${kernel.version}"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "M=$(sourceRoot)"
+    "SPAAS=false"
+  ];
+
+  installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
+
+  postPatch = ''
+    patchShebangs .
+    substituteInPlace Makefile --replace 'SHELL=/bin/bash' 'SHELL=${builtins.getEnv "SHELL"}'
+  '';
+
+  passthru.tests.drbd-driver = nixosTests.drbd-driver;
+
+  meta = {
+    homepage = "https://github.com/LINBIT/drbd";
+    description = "LINBIT DRBD kernel module";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ birkb ];
+    longDescription = ''
+      DRBD is a software-based, shared-nothing, replicated storage solution
+      mirroring the content of block devices (hard disks, partitions, logical volumes, and so on) between hosts.
+    '';
+    broken = kernel.kernelOlder "5.11";
+  };
+})
diff --git a/pkgs/by-name/dr/drbd/package.nix b/pkgs/by-name/dr/drbd/package.nix
new file mode 100644
index 000000000000..1f571f590584
--- /dev/null
+++ b/pkgs/by-name/dr/drbd/package.nix
@@ -0,0 +1,140 @@
+{
+  lib,
+  stdenv,
+  docbook_xml_dtd_44,
+  docbook_xml_dtd_45,
+  docbook_xsl,
+  asciidoctor,
+  fetchurl,
+  flex,
+  kmod,
+  libxslt,
+  nixosTests,
+  perl,
+  perlPackages,
+  systemd,
+  keyutils,
+  udevCheckHook,
+  gettext,
+  versionCheckHook,
+
+  # drbd-utils are compiled twice, once with forOCF = true to extract
+  # its OCF definitions for use in the ocf-resource-agents derivation,
+  # then again with forOCF = false, where the ocf-resource-agents is
+  # provided as the OCF_ROOT.
+  forOCF ? false,
+  ocf-resource-agents,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "drbd";
+  version = "9.34.0";
+
+  src = fetchurl {
+    url = "https://pkg.linbit.com/downloads/drbd/utils/drbd-utils-${finalAttrs.version}.tar.gz";
+    hash = "sha256-cGPmRRBWtsUbGrKeGjMyETEobRGu6jy59JFFizymPas=";
+  };
+
+  nativeBuildInputs = [
+    flex
+    libxslt
+    docbook_xsl
+    asciidoctor
+    keyutils
+    udevCheckHook
+    gettext
+    perl
+    perlPackages.Po4a
+  ];
+
+  buildInputs = [
+    gettext
+  ];
+
+  strictDeps = true;
+
+  configureFlags = [
+    "--libdir=${placeholder "out"}/lib"
+    "--sbindir=${placeholder "out"}/bin"
+    "--localstatedir=/var"
+    "--sysconfdir=/etc"
+    "--without-distro"
+  ];
+
+  makeFlags = [
+    "SOURCE_DATE_EPOCH=1"
+    "WANT_DRBD_REPRODUCIBLE_BUILD=1"
+  ]
+  ++ lib.optional (!forOCF) "OCF_ROOT=${ocf-resource-agents}/usr/lib/ocf}";
+
+  installFlags = [
+    "prefix="
+    "DESTDIR=${placeholder "out"}"
+    "localstatedir=/var"
+    "DRBD_LIB_DIR=/var/lib"
+    "INITDIR=/etc/init.d"
+    "udevrulesdir=/etc/udev/rules.d"
+    "sysconfdir=/etc"
+    "sbindir=/bin"
+    "datadir="
+    "LIBDIR=/lib/drbd"
+    "mandir=/share/man"
+  ];
+
+  postPatch = ''
+    patchShebangs .
+    substituteInPlace user/v84/drbdadm_usage_cnt.c \
+      --replace '"/lib/drbd");' \
+                '"${placeholder "out"}/lib/drbd");'
+    substituteInPlace user/v9/drbdsetup_linux.c \
+      --replace 'ret = system("/sbin/modprobe drbd");' \
+                'ret = system("${kmod}/bin/modprobe drbd");'
+    substituteInPlace user/v84/drbdsetup.c \
+      --replace 'system("/sbin/modprobe drbd")' \
+                'system("${kmod}/bin/modprobe drbd")'
+    substituteInPlace documentation/ra2refentry.xsl \
+      --replace "http://www.oasis-open.org/docbook/xml/4.4/docbookx.dtd" \
+                "${docbook_xml_dtd_44}/xml/dtd/docbook/docbookx.dtd"
+    function patch_docbook45() {
+      substituteInPlace $1 \
+        --replace "http://www.oasis-open.org/docbook/xml/4.5/docbookx.dtd" \
+                  "${docbook_xml_dtd_45}/xml/dtd/docbook/docbookx.dtd"
+    }
+    patch_docbook45 documentation/v9/drbd.conf.xml.in
+    patch_docbook45 documentation/v9/drbdsetup.xml.in
+    patch_docbook45 documentation/v84/drbdsetup.xml
+    patch_docbook45 documentation/v84/drbd.conf.xml
+    substituteInPlace user/v9/drbdtool_common.c \
+      --replace 'add_component_to_path("/lib/drbd");' \
+                'add_component_to_path("${placeholder "out"}/lib/drbd");'
+  '';
+
+  preConfigure = ''
+    export PATH=${systemd}/sbin:$PATH
+  '';
+
+  enableParallelBuilding = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = [ "${placeholder "out"}/bin/drbdadm" ];
+  versionCheckProgramArg = "--version";
+
+  passthru.tests.drbd = nixosTests.drbd;
+
+  meta = {
+    homepage = "https://linbit.com/drbd/";
+    description = "Distributed Replicated Block Device, a distributed storage system for Linux (userspace utilities)";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      ryantm
+      astro
+      birkb
+    ];
+    longDescription = ''
+      DRBD is a software-based, shared-nothing, replicated storage solution
+      mirroring the content of block devices (hard disks, partitions, logical volumes etc.) between hosts.
+    '';
+  };
+})
diff --git a/pkgs/os-specific/linux/drbd/driver.nix b/pkgs/os-specific/linux/drbd/driver.nix
deleted file mode 100644
index 612dfc0c4fa2..000000000000
--- a/pkgs/os-specific/linux/drbd/driver.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  kernel,
-  kernelModuleMakeFlags,
-  nixosTests,
-  flex,
-  coccinelle,
-  python3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "drbd";
-  version = "9.2.16";
-
-  src = fetchurl {
-    url = "https://pkg.linbit.com//downloads/drbd/9/drbd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-2ff9XtSlUnJG5y6qrRYGTgQiZdEnzywKaKR96ItF8Zw=";
-  };
-
-  hardeningDisable = [ "pic" ];
-
-  nativeBuildInputs = kernel.moduleBuildDependencies ++ [
-    flex
-    coccinelle
-    python3
-  ];
-
-  enableParallelBuilding = true;
-
-  makeFlags = kernelModuleMakeFlags ++ [
-    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "KVER=${kernel.version}"
-    "INSTALL_MOD_PATH=${placeholder "out"}"
-    "M=$(sourceRoot)"
-    "SPAAS=false"
-  ];
-
-  installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
-
-  postPatch = ''
-    patchShebangs .
-    substituteInPlace Makefile --replace 'SHELL=/bin/bash' 'SHELL=${builtins.getEnv "SHELL"}'
-  '';
-
-  passthru.tests.drbd-driver = nixosTests.drbd-driver;
-
-  meta = {
-    homepage = "https://github.com/LINBIT/drbd";
-    description = "LINBIT DRBD kernel module";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ birkb ];
-    longDescription = ''
-      DRBD is a software-based, shared-nothing, replicated storage solution
-      mirroring the content of block devices (hard disks, partitions, logical volumes, and so on) between hosts.
-    '';
-    broken = kernel.kernelOlder "5.11";
-  };
-})
diff --git a/pkgs/os-specific/linux/drbd/utils.nix b/pkgs/os-specific/linux/drbd/utils.nix
deleted file mode 100644
index 1f571f590584..000000000000
--- a/pkgs/os-specific/linux/drbd/utils.nix
+++ /dev/null
@@ -1,140 +0,0 @@
-{
-  lib,
-  stdenv,
-  docbook_xml_dtd_44,
-  docbook_xml_dtd_45,
-  docbook_xsl,
-  asciidoctor,
-  fetchurl,
-  flex,
-  kmod,
-  libxslt,
-  nixosTests,
-  perl,
-  perlPackages,
-  systemd,
-  keyutils,
-  udevCheckHook,
-  gettext,
-  versionCheckHook,
-
-  # drbd-utils are compiled twice, once with forOCF = true to extract
-  # its OCF definitions for use in the ocf-resource-agents derivation,
-  # then again with forOCF = false, where the ocf-resource-agents is
-  # provided as the OCF_ROOT.
-  forOCF ? false,
-  ocf-resource-agents,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "drbd";
-  version = "9.34.0";
-
-  src = fetchurl {
-    url = "https://pkg.linbit.com/downloads/drbd/utils/drbd-utils-${finalAttrs.version}.tar.gz";
-    hash = "sha256-cGPmRRBWtsUbGrKeGjMyETEobRGu6jy59JFFizymPas=";
-  };
-
-  nativeBuildInputs = [
-    flex
-    libxslt
-    docbook_xsl
-    asciidoctor
-    keyutils
-    udevCheckHook
-    gettext
-    perl
-    perlPackages.Po4a
-  ];
-
-  buildInputs = [
-    gettext
-  ];
-
-  strictDeps = true;
-
-  configureFlags = [
-    "--libdir=${placeholder "out"}/lib"
-    "--sbindir=${placeholder "out"}/bin"
-    "--localstatedir=/var"
-    "--sysconfdir=/etc"
-    "--without-distro"
-  ];
-
-  makeFlags = [
-    "SOURCE_DATE_EPOCH=1"
-    "WANT_DRBD_REPRODUCIBLE_BUILD=1"
-  ]
-  ++ lib.optional (!forOCF) "OCF_ROOT=${ocf-resource-agents}/usr/lib/ocf}";
-
-  installFlags = [
-    "prefix="
-    "DESTDIR=${placeholder "out"}"
-    "localstatedir=/var"
-    "DRBD_LIB_DIR=/var/lib"
-    "INITDIR=/etc/init.d"
-    "udevrulesdir=/etc/udev/rules.d"
-    "sysconfdir=/etc"
-    "sbindir=/bin"
-    "datadir="
-    "LIBDIR=/lib/drbd"
-    "mandir=/share/man"
-  ];
-
-  postPatch = ''
-    patchShebangs .
-    substituteInPlace user/v84/drbdadm_usage_cnt.c \
-      --replace '"/lib/drbd");' \
-                '"${placeholder "out"}/lib/drbd");'
-    substituteInPlace user/v9/drbdsetup_linux.c \
-      --replace 'ret = system("/sbin/modprobe drbd");' \
-                'ret = system("${kmod}/bin/modprobe drbd");'
-    substituteInPlace user/v84/drbdsetup.c \
-      --replace 'system("/sbin/modprobe drbd")' \
-                'system("${kmod}/bin/modprobe drbd")'
-    substituteInPlace documentation/ra2refentry.xsl \
-      --replace "http://www.oasis-open.org/docbook/xml/4.4/docbookx.dtd" \
-                "${docbook_xml_dtd_44}/xml/dtd/docbook/docbookx.dtd"
-    function patch_docbook45() {
-      substituteInPlace $1 \
-        --replace "http://www.oasis-open.org/docbook/xml/4.5/docbookx.dtd" \
-                  "${docbook_xml_dtd_45}/xml/dtd/docbook/docbookx.dtd"
-    }
-    patch_docbook45 documentation/v9/drbd.conf.xml.in
-    patch_docbook45 documentation/v9/drbdsetup.xml.in
-    patch_docbook45 documentation/v84/drbdsetup.xml
-    patch_docbook45 documentation/v84/drbd.conf.xml
-    substituteInPlace user/v9/drbdtool_common.c \
-      --replace 'add_component_to_path("/lib/drbd");' \
-                'add_component_to_path("${placeholder "out"}/lib/drbd");'
-  '';
-
-  preConfigure = ''
-    export PATH=${systemd}/sbin:$PATH
-  '';
-
-  enableParallelBuilding = true;
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgram = [ "${placeholder "out"}/bin/drbdadm" ];
-  versionCheckProgramArg = "--version";
-
-  passthru.tests.drbd = nixosTests.drbd;
-
-  meta = {
-    homepage = "https://linbit.com/drbd/";
-    description = "Distributed Replicated Block Device, a distributed storage system for Linux (userspace utilities)";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      ryantm
-      astro
-      birkb
-    ];
-    longDescription = ''
-      DRBD is a software-based, shared-nothing, replicated storage solution
-      mirroring the content of block devices (hard disks, partitions, logical volumes etc.) between hosts.
-    '';
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af50d8cea080..4f2b40617728 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8278,8 +8278,6 @@ with pkgs;
 
   dmraid = callPackage ../os-specific/linux/dmraid { lvm2 = lvm2_dmeventd; };
 
-  drbd = callPackage ../os-specific/linux/drbd/utils.nix { };
-
   # unstable until the first 1.x release
   fwts = callPackage ../os-specific/linux/fwts { };
 
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index fe8ebd43504f..1c674c91fda0 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -619,7 +619,7 @@ in
 
         hpuefi-mod = callPackage ../os-specific/linux/hpuefi-mod { };
 
-        drbd = callPackage ../os-specific/linux/drbd/driver.nix { };
+        drbd = callPackage ../by-name/dr/drbd/driver.nix { };
 
         nullfsvfs = callPackage ../os-specific/linux/nullfsvfs { };
 
