From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] intel-oneapi-toolkit: init at 2026.0.0.198, replace old variants
Date: Mon, 04 May 2026 22:41:56 +0000
Message-ID: <516662.patch.860f348d085a@nixpkgs.nixlore.dev>
In-Reply-To: <516662@nixpkgs.nixlore.dev>
References: <516662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516662/commits/860f348d085a77bfb24e30c1239818e47f30ec0d
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/intel-oneapi/base.nix           | 203 ------------------
 .../libraries/intel-oneapi/default.nix        |  13 +-
 .../libraries/intel-oneapi/hpc.nix            |  83 -------
 .../libraries/intel-oneapi/toolkit.nix        | 203 ++++++++++++++++++
 4 files changed, 214 insertions(+), 288 deletions(-)
 delete mode 100644 pkgs/development/libraries/intel-oneapi/base.nix
 delete mode 100644 pkgs/development/libraries/intel-oneapi/hpc.nix
 create mode 100644 pkgs/development/libraries/intel-oneapi/toolkit.nix

diff --git a/pkgs/development/libraries/intel-oneapi/base.nix b/pkgs/development/libraries/intel-oneapi/base.nix
deleted file mode 100644
index f3b272b3b9f3..000000000000
--- a/pkgs/development/libraries/intel-oneapi/base.nix
+++ /dev/null
@@ -1,203 +0,0 @@
-{
-  lib,
-  callPackage,
-  fetchurl,
-  zlib,
-  rdma-core,
-  libpsm2,
-  ucx,
-  numactl,
-  level-zero,
-  libdrm,
-  elfutils,
-  libxxf86vm,
-  libxrandr,
-  libxfixes,
-  libxext,
-  libxdamage,
-  libxcomposite,
-  libx11,
-  libxcb,
-  glib,
-  nss,
-  nspr,
-  dbus,
-  at-spi2-atk,
-  cups,
-  gtk3,
-  pango,
-  cairo,
-  libgbm,
-  expat,
-  libxkbcommon,
-  eudev,
-  alsa-lib,
-  ncurses5,
-  bzip2,
-  gdbm,
-  libxcrypt-legacy,
-  freetype,
-  gtk2,
-  gdk-pixbuf,
-  fontconfig,
-  libuuid,
-  sqlite,
-  libffi,
-  # The list of components to install;
-  # Either [ "all" ], [ "default" ], or a custom list of components.
-  # If you want to install all default components plus an extra one, pass [ "default" <your extra components here> ]
-  # Note that changing this will also change the `buildInputs` of the derivation.
-  # The default value is not "default" because some of the components in the defualt set are currently broken.
-  components ? [
-    "intel.oneapi.lin.advisor"
-    "intel.oneapi.lin.dpcpp-cpp-compiler"
-    "intel.oneapi.lin.dpcpp_dbg"
-    "intel.oneapi.lin.vtune"
-    "intel.oneapi.lin.mkl.devel"
-  ],
-  intel-oneapi,
-}:
-intel-oneapi.mkIntelOneApi (finalAttrs: {
-  pname = "intel-oneapi-base-toolkit";
-
-  src = fetchurl {
-    url = "https://registrationcenter-download.intel.com/akdlm/IRC_NAS/6caa93ca-e10a-4cc5-b210-68f385feea9e/intel-oneapi-base-toolkit-2025.3.1.36_offline.sh";
-    hash = "sha256-xXV6FP4t1ChSi/bcDFpkmMexNejPTtk2Nay/PmSpCFA=";
-  };
-
-  versionYear = "2025";
-  versionMajor = "3";
-  versionMinor = "1";
-  versionRel = "36";
-
-  inherit components;
-
-  # Figured out by looking at autoPatchelfHook failure output
-  depsByComponent = rec {
-    advisor = [
-      libdrm
-      zlib
-      gtk2
-      gdk-pixbuf
-      at-spi2-atk
-      glib
-      pango
-      gdk-pixbuf
-      cairo
-      fontconfig
-      glib
-      freetype
-      libx11
-      libxxf86vm
-      libxext
-      libxcb
-      libxcomposite
-      libxdamage
-      libxfixes
-      libxrandr
-      nss
-      dbus
-      cups
-      libgbm
-      expat
-      libxkbcommon
-      eudev
-      alsa-lib
-      ncurses5
-      bzip2
-      libuuid
-      gdbm
-      libxcrypt-legacy
-      sqlite
-      nspr
-    ];
-    dpcpp-cpp-compiler = [
-      zlib
-      level-zero
-    ];
-    dpcpp_dbg = [
-      level-zero
-      zlib
-    ];
-    dpcpp-ct = [ zlib ];
-    mpi = [
-      zlib
-      rdma-core
-      libpsm2
-      ucx
-      libuuid
-      numactl
-      level-zero
-      libffi
-    ];
-    pti = [ level-zero ];
-    vtune = [
-      libdrm
-      elfutils
-      zlib
-      libx11
-      libxext
-      libxcb
-      libxcomposite
-      libxdamage
-      libxfixes
-      libxrandr
-      glib
-      nss
-      dbus
-      at-spi2-atk
-      cups
-      gtk3
-      pango
-      cairo
-      libgbm
-      expat
-      libxkbcommon
-      eudev
-      alsa-lib
-      at-spi2-atk
-      ncurses5
-      bzip2
-      libuuid
-      gdbm
-      libxcrypt-legacy
-      sqlite
-      nspr
-    ];
-    mkl = mpi ++ pti;
-  };
-
-  autoPatchelfIgnoreMissingDeps = [
-    # Needs to be dynamically loaded as it depends on the hardware
-    "libcuda.so.1"
-    # All too old, not in nixpkgs anymore
-    "libffi.so.6"
-    "libgdbm.so.4"
-    "libopencl-clang.so.14"
-    "libreadline.so.6"
-  ];
-
-  passthru.updateScript = intel-oneapi.mkUpdateScript {
-    inherit (finalAttrs) pname;
-    file = "base.nix";
-    downloadPage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/base-toolkit-download.html?packages=oneapi-toolkit&oneapi-toolkit-os=linux&oneapi-lin=offline";
-  };
-
-  passthru.stdenv = callPackage ./stdenv.nix { kit = intel-oneapi.base; };
-
-  passthru.tests = callPackage ./tests.nix { kit = intel-oneapi.base; };
-
-  meta = {
-    description = "Intel oneAPI Base Toolkit";
-    homepage = "https://software.intel.com/content/www/us/en/develop/tools/oneapi/base-toolkit.html";
-    license = with lib.licenses; [
-      intel-eula
-      issl
-      asl20
-    ];
-    maintainers = with lib.maintainers; [
-      balsoft
-    ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
diff --git a/pkgs/development/libraries/intel-oneapi/default.nix b/pkgs/development/libraries/intel-oneapi/default.nix
index bb6167d37bc7..789726f32fdb 100644
--- a/pkgs/development/libraries/intel-oneapi/default.nix
+++ b/pkgs/development/libraries/intel-oneapi/default.nix
@@ -183,6 +183,15 @@
       '';
     });
 
-  base = callPackage ./base.nix { };
-  hpc = callPackage ./hpc.nix { };
 }
+// (
+  let
+    toolkit = callPackage ./toolkit.nix { };
+  in
+  {
+    inherit toolkit;
+    # Intel merged the Base Toolkit and HPC Toolkit into intel-oneapi-toolkit with the 2026.0 release.
+    base = lib.warn "'intel-oneapi.base' and 'intel-oneapi.hpc' have been merged upstream into a single package. Please switch to 'intel-oneapi-toolkit'" toolkit;
+    hpc = lib.warn "'intel-oneapi.base' and 'intel-oneapi.hpc' have been merged upstream into a single package. Please switch to 'intel-oneapi-toolkit'" toolkit;
+  }
+)
diff --git a/pkgs/development/libraries/intel-oneapi/hpc.nix b/pkgs/development/libraries/intel-oneapi/hpc.nix
deleted file mode 100644
index 509af247eea8..000000000000
--- a/pkgs/development/libraries/intel-oneapi/hpc.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  fetchurl,
-
-  # The list of components to install;
-  # Either [ "all" ], [ "default" ], or a custom list of components.
-  # If you want to install all default components plus an extra one, pass [ "default" <your extra components here> ]
-  # Note that changing this will also change the `buildInputs` of the derivation.
-  #
-  # If you want other components listed of the toolkit, consider using intel-oneapi.base instead;
-  # This are specifically the components that are not present there.
-  components ? [
-    "intel.oneapi.lin.dpcpp-cpp-compiler"
-    "intel.oneapi.lin.ifort-compiler"
-    "intel.oneapi.lin.mpi.devel"
-    "intel.oneapi.lin.tbb.devel"
-  ],
-
-  intel-oneapi,
-  zlib,
-  rdma-core,
-  libpsm2,
-  ucx,
-  libuuid,
-  numactl,
-  level-zero,
-  libffi,
-}:
-intel-oneapi.mkIntelOneApi (finalAttrs: {
-  pname = "intel-oneapi-hpc-toolkit";
-
-  src = fetchurl {
-    url = "https://registrationcenter-download.intel.com/akdlm/IRC_NAS/f59a79aa-4a6e-46e8-a6c2-be04bb13f274/intel-oneapi-hpc-toolkit-2025.3.1.55_offline.sh";
-    hash = "sha256-NwLR7OWzmKYM05BZ2U7IZI+3IBnb0wiUgF+vHrX0Tro=";
-  };
-
-  versionYear = "2025";
-  versionMajor = "3";
-  versionMinor = "1";
-  versionRel = "55";
-
-  inherit components;
-
-  depsByComponent = {
-    mpi = [
-      zlib
-      rdma-core
-      libpsm2
-      ucx
-      libuuid
-      numactl
-      level-zero
-      libffi
-    ];
-    pti = [ level-zero ];
-    ifort-compiler = [ ];
-  };
-
-  autoPatchelfIgnoreMissingDeps = [
-    # Needs to be dynamically loaded as it depends on the hardware
-    "libcuda.so.1"
-  ];
-
-  passthru.updateScript = intel-oneapi.mkUpdateScript {
-    inherit (finalAttrs) pname;
-    file = "hpc.nix";
-    downloadPage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/hpc-toolkit-download.html?packages=hpc-toolkit&hpc-toolkit-os=linux&hpc-toolkit-lin=offline";
-  };
-
-  meta = {
-    description = "Intel oneAPI HPC Toolkit";
-    homepage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/hpc-toolkit.html";
-    license = with lib.licenses; [
-      intel-eula
-      issl
-      asl20
-    ];
-    maintainers = with lib.maintainers; [
-      balsoft
-    ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
diff --git a/pkgs/development/libraries/intel-oneapi/toolkit.nix b/pkgs/development/libraries/intel-oneapi/toolkit.nix
new file mode 100644
index 000000000000..6f9b8895582f
--- /dev/null
+++ b/pkgs/development/libraries/intel-oneapi/toolkit.nix
@@ -0,0 +1,203 @@
+{
+  lib,
+  callPackage,
+  fetchurl,
+  zlib,
+  rdma-core,
+  libpsm2,
+  ucx,
+  numactl,
+  level-zero,
+  libdrm,
+  elfutils,
+  libxxf86vm,
+  libxrandr,
+  libxfixes,
+  libxext,
+  libxdamage,
+  libxcomposite,
+  libx11,
+  libxcb,
+  glib,
+  nss,
+  nspr,
+  dbus,
+  at-spi2-atk,
+  cups,
+  gtk3,
+  pango,
+  cairo,
+  libgbm,
+  expat,
+  libxkbcommon,
+  eudev,
+  alsa-lib,
+  ncurses5,
+  bzip2,
+  gdbm,
+  libxcrypt-legacy,
+  freetype,
+  gtk2,
+  gdk-pixbuf,
+  fontconfig,
+  libuuid,
+  sqlite,
+  libffi,
+  # The list of components to install;
+  # Either [ "all" ], [ "default" ], or a custom list of components.
+  # If you want to install all default components plus an extra one, pass [ "default" <your extra components here> ]
+  # Note that changing this will also change the `buildInputs` of the derivation.
+  components ? [ "default" ],
+  intel-oneapi,
+}:
+intel-oneapi.mkIntelOneApi (finalAttrs: {
+  pname = "intel-oneapi-toolkit";
+
+  src = fetchurl {
+    url = "https://registrationcenter-download.intel.com/akdlm/IRC_NAS/71180075-e4e3-4c6f-bbbb-19017ed0cf7d/intel-oneapi-toolkit-2026.0.0.198_offline.sh";
+    hash = "sha256-FVpSiWvSQjndxzP0h+zLKvXK2ZV+7R4r/mDOFFNpTls=";
+  };
+
+  versionYear = "2026";
+  versionMajor = "0";
+  versionMinor = "0";
+  versionRel = "198";
+
+  inherit components;
+
+  # Figured out by looking at autoPatchelfHook failure output
+  depsByComponent = rec {
+    advisor = [
+      libdrm
+      zlib
+      gtk2
+      gdk-pixbuf
+      at-spi2-atk
+      glib
+      pango
+      gdk-pixbuf
+      cairo
+      fontconfig
+      glib
+      freetype
+      libx11
+      libxxf86vm
+      libxext
+      libxcb
+      libxcomposite
+      libxdamage
+      libxfixes
+      libxrandr
+      nss
+      dbus
+      cups
+      libgbm
+      expat
+      libxkbcommon
+      eudev
+      alsa-lib
+      ncurses5
+      bzip2
+      libuuid
+      gdbm
+      libxcrypt-legacy
+      sqlite
+      nspr
+    ];
+    dpcpp-cpp-compiler = [
+      zlib
+      level-zero
+    ];
+    dpcpp_dbg = [
+      level-zero
+      zlib
+    ];
+    dpcpp-ct = [ zlib ];
+    mpi = [
+      zlib
+      rdma-core
+      libpsm2
+      ucx
+      libuuid
+      numactl
+      level-zero
+      libffi
+    ];
+    pti = [ level-zero ];
+    vtune = [
+      libdrm
+      elfutils
+      zlib
+      libx11
+      libxext
+      libxcb
+      libxcomposite
+      libxdamage
+      libxfixes
+      libxrandr
+      glib
+      nss
+      dbus
+      at-spi2-atk
+      cups
+      gtk3
+      pango
+      cairo
+      libgbm
+      expat
+      libxkbcommon
+      eudev
+      alsa-lib
+      at-spi2-atk
+      ncurses5
+      bzip2
+      libuuid
+      gdbm
+      libxcrypt-legacy
+      sqlite
+      nspr
+    ];
+    ifort-compiler = [ ];
+    tbb = [ ];
+    mkl = mpi ++ pti;
+  };
+
+  autoPatchelfIgnoreMissingDeps = [
+    # Needs to be dynamically loaded as it depends on the hardware
+    "libcuda.so.1"
+    # All too old, not in nixpkgs anymore
+    "libffi.so.6"
+    "libgdbm.so.4"
+    "libreadline.so.6"
+    # Bundled only as unversioned .so in GTPin; the .so.14 soname isn't present
+    "libopencl-clang.so.14"
+    # 2026 ships libsycl.so.9; some vtune binaries still reference the old .so.8
+    "libsycl.so.8"
+    # GTPin internal, not present in the package
+    "liboutputgenerator.so"
+  ];
+
+  passthru.updateScript = intel-oneapi.mkUpdateScript {
+    inherit (finalAttrs) pname;
+    file = "toolkit.nix";
+    downloadPage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/oneapi-toolkit-download.html";
+  };
+
+  passthru.stdenv = callPackage ./stdenv.nix { kit = finalAttrs.finalPackage; };
+
+  passthru.tests = callPackage ./tests.nix { kit = finalAttrs.finalPackage; };
+
+  meta = {
+    description = "Intel oneAPI Toolkit";
+    homepage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/oneapi-toolkit.html";
+    license = with lib.licenses; [
+      intel-eula
+      issl
+      asl20
+    ];
+    maintainers = with lib.maintainers; [
+      balsoft
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
