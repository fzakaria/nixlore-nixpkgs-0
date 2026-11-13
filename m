From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {linuxPackages.,}linux-gpib: move to pkgs/by-name, inline common.nix
Date: Fri, 13 Nov 2026 21:32:41 +0000
Message-ID: <587854.patch.ec7b9c8793a2@nixpkgs.nixlore.dev>
In-Reply-To: <587854@nixpkgs.nixlore.dev>
References: <587854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587854/commits/ec7b9c8793a24a33f407ca9f13465ebd283b8814
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Migrate `linux-gpib` to `pkgs/by-name/li/linux-gpib/package.nix` and remove its manual entry in `all-packages.nix`.
- Move `kernel.nix` alongside it in `pkgs/by-name/li/linux-gpib/` and update the path in `linux-kernels.nix`.
- Inline `common.nix` into both derivations and modernize to `finalAttrs`.
---
 .../science/electronics/linux-gpib/common.nix | 29 -----------
 .../science/electronics/linux-gpib/kernel.nix | 31 -----------
 .../science/electronics/linux-gpib/user.nix   | 36 -------------
 pkgs/by-name/li/linux-gpib/kernel.nix         | 47 +++++++++++++++++
 pkgs/by-name/li/linux-gpib/package.nix        | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/linux-kernels.nix              |  2 +-
 7 files changed, 100 insertions(+), 99 deletions(-)
 delete mode 100644 pkgs/applications/science/electronics/linux-gpib/common.nix
 delete mode 100644 pkgs/applications/science/electronics/linux-gpib/kernel.nix
 delete mode 100644 pkgs/applications/science/electronics/linux-gpib/user.nix
 create mode 100644 pkgs/by-name/li/linux-gpib/kernel.nix
 create mode 100644 pkgs/by-name/li/linux-gpib/package.nix

diff --git a/pkgs/applications/science/electronics/linux-gpib/common.nix b/pkgs/applications/science/electronics/linux-gpib/common.nix
deleted file mode 100644
index 3c5a18d94021..000000000000
--- a/pkgs/applications/science/electronics/linux-gpib/common.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  pname,
-  fetchurl,
-  lib,
-}:
-rec {
-  version = "4.3.7";
-  inherit pname;
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/linux-gpib/linux-gpib%20for%203.x.x%20and%202.6.x%20kernels/${version}/linux-gpib-${version}.tar.gz";
-    hash = "sha256-s/+BJgaGXIW1iwEqQhim/juC0XfIwKvHlcsi20HzrWg=";
-  };
-
-  unpackPhase = ''
-    tar xf $src
-    tar xf linux-gpib-${version}/${pname}-${version}.tar.gz
-  '';
-
-  sourceRoot = "${pname}-${version}";
-
-  meta = {
-    description = "Support package for GPIB (IEEE 488) hardware";
-    homepage = "https://linux-gpib.sourceforge.io/";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ fsagbuya ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/science/electronics/linux-gpib/kernel.nix b/pkgs/applications/science/electronics/linux-gpib/kernel.nix
deleted file mode 100644
index 9529f2ee1713..000000000000
--- a/pkgs/applications/science/electronics/linux-gpib/kernel.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  kernel,
-  pahole,
-}:
-
-stdenv.mkDerivation (
-  import ./common.nix {
-    inherit fetchurl lib;
-    pname = "linux-gpib-kernel";
-  }
-  // {
-
-    postPatch = ''
-      sed -i 's@/sbin/depmod -A@@g' Makefile
-    '';
-
-    buildInputs = [ pahole ] ++ kernel.moduleBuildDependencies;
-
-    makeFlags = [
-      "LINUX_SRCDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-      "LINUX_SSRCDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source"
-    ];
-
-    installFlags = [
-      "INSTALL_MOD_PATH=$(out)"
-    ];
-  }
-)
diff --git a/pkgs/applications/science/electronics/linux-gpib/user.nix b/pkgs/applications/science/electronics/linux-gpib/user.nix
deleted file mode 100644
index 25b8e27e73cf..000000000000
--- a/pkgs/applications/science/electronics/linux-gpib/user.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoconf,
-  libtool,
-  bison,
-  flex,
-  automake,
-  udevCheckHook,
-}:
-
-stdenv.mkDerivation (
-  import ./common.nix {
-    inherit fetchurl lib;
-    pname = "linux-gpib-user";
-  }
-  // {
-
-    nativeBuildInputs = [
-      autoconf
-      libtool
-      bison
-      flex
-      automake
-      udevCheckHook
-    ];
-
-    configureFlags = [
-      "--sysconfdir=$(out)/etc"
-      "--prefix=$(out)"
-    ];
-
-    doInstallCheck = true;
-  }
-)
diff --git a/pkgs/by-name/li/linux-gpib/kernel.nix b/pkgs/by-name/li/linux-gpib/kernel.nix
new file mode 100644
index 000000000000..95f6d2ac8cc3
--- /dev/null
+++ b/pkgs/by-name/li/linux-gpib/kernel.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  kernel,
+  pahole,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "linux-gpib-kernel";
+  version = "4.3.7";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/linux-gpib/linux-gpib%20for%203.x.x%20and%202.6.x%20kernels/${finalAttrs.version}/linux-gpib-${finalAttrs.version}.tar.gz";
+    hash = "sha256-s/+BJgaGXIW1iwEqQhim/juC0XfIwKvHlcsi20HzrWg=";
+  };
+
+  unpackPhase = ''
+    tar xf $src
+    tar xf linux-gpib-${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz
+  '';
+
+  sourceRoot = "${finalAttrs.pname}-${finalAttrs.version}";
+
+  postPatch = ''
+    sed -i 's@/sbin/depmod -A@@g' Makefile
+  '';
+
+  buildInputs = [ pahole ] ++ kernel.moduleBuildDependencies;
+
+  makeFlags = [
+    "LINUX_SRCDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "LINUX_SSRCDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source"
+  ];
+
+  installFlags = [
+    "INSTALL_MOD_PATH=$(out)"
+  ];
+
+  meta = {
+    description = "Support package for GPIB (IEEE 488) hardware";
+    homepage = "https://linux-gpib.sourceforge.io/";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ fsagbuya ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/li/linux-gpib/package.nix b/pkgs/by-name/li/linux-gpib/package.nix
new file mode 100644
index 000000000000..4d9033fd1806
--- /dev/null
+++ b/pkgs/by-name/li/linux-gpib/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoconf,
+  libtool,
+  bison,
+  flex,
+  automake,
+  udevCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "linux-gpib-user";
+  version = "4.3.7";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/linux-gpib/linux-gpib%20for%203.x.x%20and%202.6.x%20kernels/${finalAttrs.version}/linux-gpib-${finalAttrs.version}.tar.gz";
+    hash = "sha256-s/+BJgaGXIW1iwEqQhim/juC0XfIwKvHlcsi20HzrWg=";
+  };
+
+  unpackPhase = ''
+    tar xf $src
+    tar xf linux-gpib-${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz
+  '';
+
+  sourceRoot = "${finalAttrs.pname}-${finalAttrs.version}";
+
+  nativeBuildInputs = [
+    autoconf
+    libtool
+    bison
+    flex
+    automake
+    udevCheckHook
+  ];
+
+  configureFlags = [
+    "--sysconfdir=$(out)/etc"
+    "--prefix=$(out)"
+  ];
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "Support package for GPIB (IEEE 488) hardware";
+    homepage = "https://linux-gpib.sourceforge.io/";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ fsagbuya ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9b276a288da..7a83b159d081 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2263,8 +2263,6 @@ with pkgs;
 
   licensee = callPackage ../tools/package-management/licensee { };
 
-  linux-gpib = callPackage ../applications/science/electronics/linux-gpib/user.nix { };
-
   liquidctl = with python3Packages; toPythonApplication liquidctl;
 
   madlang = haskell.lib.compose.justStaticExecutables haskellPackages.madlang;
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index a9a8f547c23e..e1a964e428fc 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -350,7 +350,7 @@ in
 
         lenovo-legion-module = callPackage ../os-specific/linux/lenovo-legion { };
 
-        linux-gpib = callPackage ../applications/science/electronics/linux-gpib/kernel.nix { };
+        linux-gpib = callPackage ../by-name/li/linux-gpib/kernel.nix { };
 
         liquidtux = callPackage ../os-specific/linux/liquidtux { };
 
