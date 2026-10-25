From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] rpm: migrate to by-name
Date: Sun, 25 Oct 2026 02:02:52 +0000
Message-ID: <578599.patch.d1869760a2e0@nixpkgs.nixlore.dev>
In-Reply-To: <578599@nixpkgs.nixlore.dev>
References: <578599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578599/commits/d1869760a2e002660a6fa4595fbceefa9a9eaca0
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpm/package.nix               | 145 ++++++++++++++++++
 pkgs/by-name/rp/rpm/sighandler_t-macos.patch  |  19 +++
 pkgs/tools/package-management/rpm/default.nix | 142 -----------------
 .../rpm/sighandler_t-macos.patch              |  19 ---
 pkgs/top-level/all-packages.nix               |   4 -
 5 files changed, 164 insertions(+), 165 deletions(-)
 create mode 100644 pkgs/by-name/rp/rpm/package.nix
 create mode 100644 pkgs/by-name/rp/rpm/sighandler_t-macos.patch
 delete mode 100644 pkgs/tools/package-management/rpm/default.nix
 delete mode 100644 pkgs/tools/package-management/rpm/sighandler_t-macos.patch

diff --git a/pkgs/by-name/rp/rpm/package.nix b/pkgs/by-name/rp/rpm/package.nix
new file mode 100644
index 000000000000..1b1d3a42599e
--- /dev/null
+++ b/pkgs/by-name/rp/rpm/package.nix
@@ -0,0 +1,145 @@
+{
+  stdenv,
+  lib,
+  pkg-config,
+  cmake,
+  fetchurl,
+  zlib,
+  bzip2,
+  file,
+  elfutils,
+  libarchive,
+  readline,
+  audit,
+  popt,
+  xz,
+  python3,
+  lua5_4,
+  llvmPackages,
+  sqlite,
+  zstd,
+  libcap,
+  darwinMinVersionHook,
+  openssl,
+  #, libselinux
+  rpm-sequoia,
+  gettext,
+  systemd,
+  bubblewrap,
+  autoconf,
+  gnupg,
+
+  # Disable the unshare RPM plugin, which can be useful if
+  # RPM is ran within the Nix sandbox.
+  disableUnshare ? true,
+}:
+
+let
+  lua = lua5_4;
+in
+stdenv.mkDerivation rec {
+  pname = "rpm";
+  version = "4.20.1";
+
+  src = fetchurl {
+    url = "https://ftp.osuosl.org/pub/rpm/releases/rpm-${lib.versions.majorMinor version}.x/rpm-${version}.tar.bz2";
+    hash = "sha256-UmR+EmODZFM6tnHLyOSFyW+fCIidk/4O0QSmYyZhEk8=";
+  };
+
+  postPatch = ''
+    sed -i 's#''${Python3_SITEARCH}#${placeholder "out"}/${python3.sitePackages}#' python/CMakeLists.txt
+    sed -i 's#PATHS ENV MYPATH#PATHS ENV PATH#' CMakeLists.txt
+  ''
+  # clang: error: unknown argument: '-fhardened'
+  + lib.optionalString stdenv.cc.isClang ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "-fhardened" ""
+  '';
+
+  outputs = [
+    "out"
+    "man"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "dev"
+  ];
+  separateDebugInfo = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    autoconf
+    python3
+    gettext
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ];
+  buildInputs = [
+    bzip2
+    zlib
+    zstd
+    file
+    libarchive
+    xz
+    lua
+    sqlite
+    openssl
+    readline
+    rpm-sequoia
+    gnupg
+  ]
+  ++ lib.optional stdenv.cc.isClang llvmPackages.openmp
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libcap
+    audit
+    systemd
+  ];
+
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    ./sighandler_t-macos.patch
+  ];
+
+  cmakeFlags = [
+    "-DWITH_DBUS=OFF"
+    # libselinux is missing propagatedBuildInputs
+    "-DWITH_SELINUX=OFF"
+
+    "-DCMAKE_INSTALL_LOCALSTATEDIR=/var"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "-DMKTREE_BACKEND=rootfs"
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
+    # Test suite rely on either podman or bubblewrap
+    "-DENABLE_TESTSUITE=OFF"
+
+    "-DWITH_CAP=OFF"
+    "-DWITH_AUDIT=OFF"
+    "-DWITH_ACL=OFF"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DWITH_LIBELF=OFF"
+    "-DWITH_LIBDW=OFF"
+  ]
+  ++ lib.optionals disableUnshare [
+    "-DHAVE_UNSHARE=OFF"
+  ];
+
+  # rpm/rpmlib.h includes popt.h, and then the pkg-config file mentions these as linkage requirements
+  propagatedBuildInputs = [
+    popt
+  ]
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform elfutils) elfutils;
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://www.rpm.org/";
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl21Plus
+    ];
+    description = "RPM package manager";
+    maintainers = [ ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/by-name/rp/rpm/sighandler_t-macos.patch b/pkgs/by-name/rp/rpm/sighandler_t-macos.patch
new file mode 100644
index 000000000000..e406c8c23f41
--- /dev/null
+++ b/pkgs/by-name/rp/rpm/sighandler_t-macos.patch
@@ -0,0 +1,19 @@
+Revert "signal() returns sighandler_t, not void *"
+
+sadly, on darwin, sighandler_t is not defined
+
+This reverts commit 7bb4dfd0bcadc7c6177d6fe88a4bcccf7fac98b9
+
+diff --git a/build/rpmfc.c b/build/rpmfc.c
+index 86dd36d14..48643a321 100644
+--- a/build/rpmfc.c
++++ b/build/rpmfc.c
+@@ -295,7 +295,7 @@ static int getOutputFrom(ARGV_t argv,
+ 	return -1;
+     }
+     
+-    sighandler_t oldhandler = signal(SIGPIPE, SIG_IGN);
++    void *oldhandler = signal(SIGPIPE, SIG_IGN);
+ 
+     child = fork();
+     if (child < 0) {
diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
deleted file mode 100644
index 73d4ca724464..000000000000
--- a/pkgs/tools/package-management/rpm/default.nix
+++ /dev/null
@@ -1,142 +0,0 @@
-{
-  stdenv,
-  lib,
-  pkg-config,
-  cmake,
-  fetchurl,
-  zlib,
-  bzip2,
-  file,
-  elfutils,
-  libarchive,
-  readline,
-  audit,
-  popt,
-  xz,
-  python3,
-  lua,
-  llvmPackages,
-  sqlite,
-  zstd,
-  libcap,
-  darwinMinVersionHook,
-  openssl,
-  #, libselinux
-  rpm-sequoia,
-  gettext,
-  systemd,
-  bubblewrap,
-  autoconf,
-  gnupg,
-
-  # Disable the unshare RPM plugin, which can be useful if
-  # RPM is ran within the Nix sandbox.
-  disableUnshare ? true,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "rpm";
-  version = "4.20.1";
-
-  src = fetchurl {
-    url = "https://ftp.osuosl.org/pub/rpm/releases/rpm-${lib.versions.majorMinor version}.x/rpm-${version}.tar.bz2";
-    hash = "sha256-UmR+EmODZFM6tnHLyOSFyW+fCIidk/4O0QSmYyZhEk8=";
-  };
-
-  postPatch = ''
-    sed -i 's#''${Python3_SITEARCH}#${placeholder "out"}/${python3.sitePackages}#' python/CMakeLists.txt
-    sed -i 's#PATHS ENV MYPATH#PATHS ENV PATH#' CMakeLists.txt
-  ''
-  # clang: error: unknown argument: '-fhardened'
-  + lib.optionalString stdenv.cc.isClang ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "-fhardened" ""
-  '';
-
-  outputs = [
-    "out"
-    "man"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "dev"
-  ];
-  separateDebugInfo = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    autoconf
-    python3
-    gettext
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ];
-  buildInputs = [
-    bzip2
-    zlib
-    zstd
-    file
-    libarchive
-    xz
-    lua
-    sqlite
-    openssl
-    readline
-    rpm-sequoia
-    gnupg
-  ]
-  ++ lib.optional stdenv.cc.isClang llvmPackages.openmp
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libcap
-    audit
-    systemd
-  ];
-
-  patches = lib.optionals stdenv.hostPlatform.isDarwin [
-    ./sighandler_t-macos.patch
-  ];
-
-  cmakeFlags = [
-    "-DWITH_DBUS=OFF"
-    # libselinux is missing propagatedBuildInputs
-    "-DWITH_SELINUX=OFF"
-
-    "-DCMAKE_INSTALL_LOCALSTATEDIR=/var"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "-DMKTREE_BACKEND=rootfs"
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
-    # Test suite rely on either podman or bubblewrap
-    "-DENABLE_TESTSUITE=OFF"
-
-    "-DWITH_CAP=OFF"
-    "-DWITH_AUDIT=OFF"
-    "-DWITH_ACL=OFF"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DWITH_LIBELF=OFF"
-    "-DWITH_LIBDW=OFF"
-  ]
-  ++ lib.optionals disableUnshare [
-    "-DHAVE_UNSHARE=OFF"
-  ];
-
-  # rpm/rpmlib.h includes popt.h, and then the pkg-config file mentions these as linkage requirements
-  propagatedBuildInputs = [
-    popt
-  ]
-  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform elfutils) elfutils;
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "https://www.rpm.org/";
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl21Plus
-    ];
-    description = "RPM package manager";
-    maintainers = [ ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-}
diff --git a/pkgs/tools/package-management/rpm/sighandler_t-macos.patch b/pkgs/tools/package-management/rpm/sighandler_t-macos.patch
deleted file mode 100644
index e406c8c23f41..000000000000
--- a/pkgs/tools/package-management/rpm/sighandler_t-macos.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-Revert "signal() returns sighandler_t, not void *"
-
-sadly, on darwin, sighandler_t is not defined
-
-This reverts commit 7bb4dfd0bcadc7c6177d6fe88a4bcccf7fac98b9
-
-diff --git a/build/rpmfc.c b/build/rpmfc.c
-index 86dd36d14..48643a321 100644
---- a/build/rpmfc.c
-+++ b/build/rpmfc.c
-@@ -295,7 +295,7 @@ static int getOutputFrom(ARGV_t argv,
- 	return -1;
-     }
-     
--    sighandler_t oldhandler = signal(SIGPIPE, SIG_IGN);
-+    void *oldhandler = signal(SIGPIPE, SIG_IGN);
- 
-     child = fork();
-     if (child < 0) {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 380a13b24acd..d6e18e3ba3c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2688,10 +2688,6 @@ with pkgs;
 
   rpatool = with python3Packages; toPythonApplication rpatool;
 
-  rpm = callPackage ../tools/package-management/rpm {
-    lua = lua5_4;
-  };
-
   rubocop = rubyPackages.rubocop;
 
   ruby-lsp = rubyPackages.ruby-lsp;
